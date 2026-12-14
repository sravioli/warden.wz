---@module "warden.schema"

local config = require "warden.config"
local issue = require "warden.issue"
local result = require "warden.result"

---@class Warden.Context
---@field issues Warden.Issue[] Validation errors collected during parsing.
---@field warnings Warden.Issue[] Non-fatal validation warnings collected during parsing.
---@field options table Parse options for this run.

---@class Warden.Schema
---@field _kind string Schema kind name.
---@field _validator function Type-specific parser function.
---@field _optional boolean Whether missing values are allowed.
---@field _nullable boolean Whether explicit nil values are allowed.
---@field _has_default boolean Whether this schema owns a default value.
---@field _default any Schema-owned default value or default factory.
---@field _description string? Human-readable schema description.
---@field _checks table[] Built-in constraint checks.
---@field _refinements table[] Custom refinement checks.
---@field _object_rules table[] Object-level validation rules.
---@field _unknown string? Unknown-key handling mode for object schemas.
local M = {}
M.__index = M
local Schema = M

---@param value any
---@param seen table?
---@return any
local function clone(value, seen)
  if type(value) ~= "table" then
    return value
  end

  seen = seen or {}
  if seen[value] then
    return seen[value]
  end

  local copied = {}
  seen[value] = copied

  for key, child in pairs(value) do
    copied[clone(key, seen)] = clone(child, seen)
  end

  return copied
end

---@param ctx Warden.Context
---@param severity "error"|"warning"
---@param spec table
local function add_issue(ctx, severity, spec)
  spec.severity = severity
  local item = issue.new(spec)

  if severity == "warning" then
    ctx.warnings[#ctx.warnings + 1] = item
  else
    ctx.issues[#ctx.issues + 1] = item
  end
end

local function describe_new(items, start, description)
  if not description then
    return
  end

  for i = start + 1, #items do
    if not items[i].description then
      items[i].description = description
    end
  end
end

local unknown_modes = {
  keep = true,
  warn = true,
  error = true,
  strip = true,
}

local function validate_unknown_mode(mode)
  if not unknown_modes[mode] then
    error("Unknown Warden unknown-key mode: " .. tostring(mode), 3)
  end
end

---@param default any
---@return any
local function resolve_default(default)
  if type(default) == "function" then
    return default()
  end

  return clone(default)
end

---@param value any
---@return any
local function measurable(value)
  if type(value) == "string" then
    return #value
  end

  if type(value) == "table" then
    local count = 0
    for _ in pairs(value) do
      count = count + 1
    end
    return count
  end

  return value
end

local function key_list(keys)
  if type(keys) ~= "table" then
    return { keys }
  end

  local list = {}
  for i = 1, #keys do
    list[i] = keys[i]
  end

  return list
end

local function join_keys(keys)
  local parts = {}

  for i = 1, #keys do
    parts[i] = tostring(keys[i])
  end

  return table.concat(parts, ", ")
end

local function present_keys(value, keys)
  local present = {}

  for i = 1, #keys do
    local key = keys[i]
    if value[key] ~= nil then
      present[#present + 1] = key
    end
  end

  return present
end

---@param kind string
---@param validator function
---@return Warden.Schema
function M.new(kind, validator)
  return setmetatable({
    _kind = kind,
    _validator = validator,
    _optional = false,
    _nullable = false,
    _has_default = false,
    _default = nil,
    _description = nil,
    _checks = {},
    _refinements = {},
    _object_rules = {},
  }, Schema)
end

---@return Warden.Schema self
function M:optional()
  self._optional = true
  return self
end

---@return Warden.Schema self
function M:required()
  self._optional = false
  return self
end

---@return Warden.Schema self
function M:nullable()
  self._nullable = true
  return self
end

---@param value any
---@return Warden.Schema self
function M:default(value)
  self._default = value
  self._has_default = true
  return self
end

---@param text string
---@return Warden.Schema self
function M:describe(text)
  self._description = text
  return self
end

---@param mode "keep"|"warn"|"error"|"strip"
---@return Warden.Schema self
function M:unknown(mode)
  validate_unknown_mode(mode)
  self._unknown = mode
  return self
end

---@param fn function
---@param message_or_opts? string|table
---@return Warden.Schema self
function M:refine(fn, message_or_opts)
  local refinement = { fn = fn }

  if type(message_or_opts) == "table" then
    refinement.message = message_or_opts.message
    refinement.code = message_or_opts.code
  else
    refinement.message = message_or_opts
  end

  self._refinements[#self._refinements + 1] = refinement
  return self
end

---@param keys any[]
---@param message? string
---@return Warden.Schema self
function M:at_least_one(keys, message)
  self._object_rules[#self._object_rules + 1] = {
    kind = "at_least_one",
    keys = key_list(keys),
    message = message,
  }
  return self
end

---@param keys any[]
---@param message? string
---@return Warden.Schema self
function M:required_one_of(keys, message)
  return self:at_least_one(keys, message)
end

---@param keys any[]
---@param message? string
---@return Warden.Schema self
function M:mutually_exclusive(keys, message)
  self._object_rules[#self._object_rules + 1] = {
    kind = "mutually_exclusive",
    keys = key_list(keys),
    message = message,
  }
  return self
end

---@param keys any[]
---@param message? string
---@return Warden.Schema self
function M:exactly_one_of(keys, message)
  self._object_rules[#self._object_rules + 1] = {
    kind = "exactly_one_of",
    keys = key_list(keys),
    message = message,
  }
  return self
end

---@param field any
---@param expected any
---@param rules table
---@return Warden.Schema self
function M:when(field, expected, rules)
  self._object_rules[#self._object_rules + 1] = {
    kind = "when",
    field = field,
    expected = expected,
    required = key_list(rules.required or {}),
    forbidden = key_list(rules.forbidden or {}),
  }
  return self
end

---@param code string
---@param fn function
---@param message string
---@param expected any
---@return Warden.Schema self
function M:_check(code, fn, message, expected)
  self._checks[#self._checks + 1] = {
    code = code,
    fn = fn,
    message = message,
    expected = expected,
  }

  return self
end

---@param min number
---@return Warden.Schema self
function M:min(min)
  return self:_check("too_small", function(value)
    return measurable(value) >= min
  end, string.format("Expected value >= %s", tostring(min)), ">=" .. tostring(min))
end

---@param max number
---@return Warden.Schema self
function M:max(max)
  return self:_check("too_big", function(value)
    return measurable(value) <= max
  end, string.format("Expected value <= %s", tostring(max)), "<=" .. tostring(max))
end

---@param min number
---@param max number
---@return Warden.Schema self
function M:range(min, max)
  return self:_check(
    "out_of_range",
    function(value)
      return value >= min and value <= max
    end,
    string.format("Expected value between %s and %s", tostring(min), tostring(max)),
    {
      min = min,
      max = max,
    }
  )
end

---@param pattern string
---@return Warden.Schema self
function M:matches(pattern)
  return self:_check("invalid_pattern", function(value)
    return string.match(value, pattern) ~= nil
  end, string.format("Expected string to match pattern %s", pattern), pattern)
end

---@return Warden.Schema self
function M:not_empty()
  return self:_check("empty", function(value)
    return measurable(value) > 0
  end, "Expected value to be non-empty", "non-empty")
end

---@param ctx Warden.Context
---@param path any[]
---@param parsed any
---@param start_issues number
local function run_checks(self, ctx, path, parsed, start_issues)
  if #ctx.issues > start_issues then
    return
  end

  for i = 1, #self._checks do
    local check = self._checks[i]
    local ok, passed = pcall(check.fn, parsed)

    if not ok or not passed then
      add_issue(ctx, "error", {
        code = check.code,
        path = path,
        message = check.message,
        expected = check.expected,
        received = parsed,
      })
    end
  end

  if #ctx.issues > start_issues then
    return
  end

  for i = 1, #self._refinements do
    local refinement = self._refinements[i]
    local ok, passed_or_message = pcall(refinement.fn, parsed)

    if not ok or not passed_or_message or type(passed_or_message) == "string" then
      add_issue(ctx, "error", {
        code = refinement.code or "custom",
        path = path,
        message = type(passed_or_message) == "string" and passed_or_message
          or refinement.message
          or "Value failed custom validation",
        expected = "custom refinement",
        received = parsed,
      })
    end
  end
end

---Key rules see the parsed value, defaults included, except where a default
---the user cannot remove would make the rule unsatisfiable:
---`mutually_exclusive` and `exactly_one_of` (unless no listed key was given)
---count only keys present in the input.
local function run_object_rules(self, ctx, path, parsed, start_issues, input)
  if #ctx.issues > start_issues or #self._object_rules == 0 or type(parsed) ~= "table" then
    return
  end
  if type(input) ~= "table" then
    input = parsed
  end

  for i = 1, #self._object_rules do
    local rule = self._object_rules[i]

    if rule.kind == "at_least_one" then
      local present = present_keys(parsed, rule.keys)
      if #present == 0 then
        add_issue(ctx, "error", {
          code = "at_least_one",
          path = path,
          message = rule.message or "Expected at least one of: " .. join_keys(rule.keys),
          expected = rule.keys,
          received = present,
        })
      end
    elseif rule.kind == "mutually_exclusive" then
      local present = present_keys(input, rule.keys)
      if #present > 1 then
        add_issue(ctx, "error", {
          code = "mutually_exclusive",
          path = path,
          message = rule.message or "Expected at most one of: " .. join_keys(rule.keys),
          expected = rule.keys,
          received = present,
        })
      end
    elseif rule.kind == "exactly_one_of" then
      local present = present_keys(input, rule.keys)
      if #present == 0 then
        present = present_keys(parsed, rule.keys)
      end
      if #present ~= 1 then
        add_issue(ctx, "error", {
          code = "exactly_one_of",
          path = path,
          message = rule.message or "Expected exactly one of: " .. join_keys(rule.keys),
          expected = rule.keys,
          received = present,
        })
      end
    elseif rule.kind == "when" and parsed[rule.field] == rule.expected then
      for j = 1, #rule.required do
        local key = rule.required[j]
        if parsed[key] == nil then
          add_issue(ctx, "error", {
            code = "conditional_required",
            path = issue.child_path(path, key),
            message = string.format(
              "Required when %s is %s",
              tostring(rule.field),
              tostring(rule.expected)
            ),
            expected = "present",
            received = nil,
          })
        end
      end

      for j = 1, #rule.forbidden do
        local key = rule.forbidden[j]
        if parsed[key] ~= nil then
          add_issue(ctx, "error", {
            code = "conditional_forbidden",
            path = issue.child_path(path, key),
            message = string.format(
              "Forbidden when %s is %s",
              tostring(rule.field),
              tostring(rule.expected)
            ),
            expected = "absent",
            received = parsed[key],
          })
        end
      end
    end
  end
end

---@param value any
---@param ctx Warden.Context
---@param path any[]
---@param present boolean
---@return any normalized
---@return boolean include
function M:_parse(value, ctx, path, present)
  if not present or value == nil then
    if self._has_default then
      value = resolve_default(self._default)
    elseif self._optional then
      return nil, false
    elseif self._nullable and value == nil and present then
      return nil, true
    else
      add_issue(ctx, "error", {
        code = "required",
        path = path,
        message = "Required value is missing",
        expected = self._kind,
        received = nil,
        description = self._description,
      })

      return nil, false
    end
  end

  local start_issues = #ctx.issues
  local start_warnings = #ctx.warnings
  local parsed = self._validator(self, value, ctx, path)
  run_checks(self, ctx, path, parsed, start_issues)
  run_object_rules(self, ctx, path, parsed, start_issues, value)
  describe_new(ctx.issues, start_issues, self._description)
  describe_new(ctx.warnings, start_warnings, self._description)

  return parsed, #ctx.issues == start_issues
end

---Return `t` without the value at `path`. Only the tables along the path are
---copied, so every other table keeps its identity and the input is untouched.
---An item of a sequence is removed with `table.remove`, so the list stays
---contiguous and later items move down one index.
---@param t any
---@param path any[]
---@param i? integer
---@return any copy
---@return boolean removed
local function without(t, path, i)
  i = i or 1
  if type(t) ~= "table" or i > #path then
    return t, false
  end
  local key = path[i]
  local child, removed = t[key], i == #path and t[key] ~= nil
  if not removed and i < #path then
    child, removed = without(t[key], path, i + 1)
  elseif removed then
    child = nil
  end
  if not removed then
    return t, false
  end
  local copy = {}
  for k, v in pairs(t) do
    copy[k] = v
  end
  if i == #path and type(key) == "number" and key % 1 == 0 and key >= 1 and key <= #copy then
    table.remove(copy, key)
  else
    copy[key] = child
  end
  return copy, true
end

local function parse_once(self, value, options)
  local ctx = {
    issues = {},
    warnings = {},
    options = options or {},
  }

  local parsed = self:_parse(value, ctx, {}, true)
  return result.new(#ctx.issues == 0, parsed, ctx.issues, ctx.warnings)
end

---Validate `value` without throwing.
---
---With `options.drop_invalid`, every value that fails is removed and the rest
---parsed again, so one typo does not discard all options. `result.dropped`
---lists the removed issues and `result.input` is the input without them.
---A failing list item is removed and the later items move down one index.
---@param value any
---@param options? table
---@return Warden.Result
function M:safe_parse(value, options)
  if options and options.unknown ~= nil then
    validate_unknown_mode(options.unknown)
  end

  local parsed = parse_once(self, value, options)
  if not (options and options.drop_invalid) then
    return parsed
  end

  local dropped, input = {}, value
  for _ = 1, 32 do
    if parsed.ok then
      break
    end
    local removed, first = false, #dropped + 1
    -- Last issue first: removing a list item moves the later items down, and
    -- issues for one list come in ascending index order.
    for i = #parsed.issues, 1, -1 do
      local item = parsed.issues[i]
      local next_input, did = without(input, item.path)
      if did then
        input, removed = next_input, true
        table.insert(dropped, first, item)
      end
    end
    if not removed then
      break
    end
    parsed = parse_once(self, input, options)
  end
  parsed.dropped, parsed.input = dropped, input
  return parsed
end

---@param value any
---@param options? table
---@return Warden.Result
function M:validate(value, options)
  return self:safe_parse(value, options)
end

---@param value any
---@param options? table
---@return any
function M:parse(value, options)
  local parsed = self:safe_parse(value, options)
  parsed:throw()
  return parsed.value
end

M._add_issue = add_issue
M._clone = clone
M._config = config

return M
