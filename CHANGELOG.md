# Changelog
All notable changes to this project will be documented in this file. See [conventional commits](https://www.conventionalcommits.org/) for commit guidelines.

- - -
## [1.1.1](https://github.com/sravioli/warden.wz/compare/485b300f86252ca1800c132a525fd15785df146c..1.1.1) - 2026-12-14
#### Bug Fixes
- (**assert**) report the caller's line in strict mode and through that() - ([9a0c53c](https://github.com/sravioli/warden.wz/commit/9a0c53c080dc80ff21ad02a281badcfb88f08e94)) - sravioli
- (**schema**) let a default not conflict with the key the user chose - ([cf8939b](https://github.com/sravioli/warden.wz/commit/cf8939b1a3f7b4c97dbb7f9e15a3299bb4472d3d)) - sravioli
- (**schema**) remove a failing list item in drop_invalid - ([485b300](https://github.com/sravioli/warden.wz/commit/485b300f86252ca1800c132a525fd15785df146c)) - sravioli
#### Continuous Integration
- pin release actions to commit SHAs - ([a4476c6](https://github.com/sravioli/warden.wz/commit/a4476c61e148b7e43482556af340c15c5e4cf2a8)) - sravioli

- - -

## [1.1.0](https://github.com/sravioli/warden.wz/compare/d998b537d4919bca46171dba7b3a78bfad10f5fd..1.1.0) - 2026-11-30
#### Features
- (**schema**) add a drop_invalid option to safe_parse - ([07115f3](https://github.com/sravioli/warden.wz/commit/07115f3311d29a95ec27bad29140f1385e6acbfd)) - sravioli
#### Bug Fixes
- (**compile**) check length when both min and max are set - ([167ccd2](https://github.com/sravioli/warden.wz/commit/167ccd2108292bd35afb02cb4ca9de94f0442790)) - sravioli
#### Documentation
- (**contributing**) document the signed-commit requirement - ([ae088c0](https://github.com/sravioli/warden.wz/commit/ae088c0b63f6e3f1d38daad70279c6dfe7abf039)) - sravioli
- (**contributing**) unify guides and templates - ([d998b53](https://github.com/sravioli/warden.wz/commit/d998b537d4919bca46171dba7b3a78bfad10f5fd)) - sravioli
- (**readme**) align the safe_parse options table - ([919e7b3](https://github.com/sravioli/warden.wz/commit/919e7b3ddad659370d93a25ffc7598344d196f6d)) - sravioli
- (**readme**) unify badge style and add release badge - ([cc58318](https://github.com/sravioli/warden.wz/commit/cc583187d78cebb7f4eb4fbb1bada5b069026376)) - sravioli
- add minit.lua for reproducing bugs - ([a1b6f5f](https://github.com/sravioli/warden.wz/commit/a1b6f5fedf81527f19a92fd1ed67f9c3cae0c158)) - sravioli
- document working-tree local checkout setup - ([8da724d](https://github.com/sravioli/warden.wz/commit/8da724daceb6c92a85c1d9c988865a77828b6dae)) - sravioli
#### Tests
- cover the assert options, compile, logger, types and result paths - ([daa2f23](https://github.com/sravioli/warden.wz/commit/daa2f23f274e67a04fd17af9cea68e5dfb68989a)) - sravioli
#### Continuous Integration
- install selene from its release binary - ([6a1def1](https://github.com/sravioli/warden.wz/commit/6a1def14ef79a6f616bded99c9662dd7bc875c14)) - sravioli
- pass the release tag to the shell through env - ([0f386c7](https://github.com/sravioli/warden.wz/commit/0f386c77d7895983fc10c408be810b63b28eb995)) - sravioli
- release from the pushed tag and use cocogitto-action v4 - ([1851a2c](https://github.com/sravioli/warden.wz/commit/1851a2c5ce5f89148d0e16b069b2794520dc347f)) - sravioli
- count only the plugin's own files in coverage - ([545412c](https://github.com/sravioli/warden.wz/commit/545412ccc18bcfb7acd6c4f0cf81414c5d6a645a)) - sravioli
- build the API reference from a majority of three LuaLS runs - ([d5f8b97](https://github.com/sravioli/warden.wz/commit/d5f8b971b3a35d8c3bdf6584975d34ad6041e179)) - sravioli
- update the actions to the versions Dependabot proposed - ([170f832](https://github.com/sravioli/warden.wz/commit/170f83244a0449b454a2ceb00633258724ba8ca5)) - sravioli
- pin StyLua to 2.6.0 - ([a1071af](https://github.com/sravioli/warden.wz/commit/a1071afc37b7f4fbeea419be37de42afd7a79b97)) - sravioli
- fix the flaky API check and the EditorConfig rate limit - ([a90041f](https://github.com/sravioli/warden.wz/commit/a90041f0a98b6d1914567c04dab6e2c873068fd8)) - sravioli
- bump the actions group with 7 updates (#2) - ([7b162bf](https://github.com/sravioli/warden.wz/commit/7b162bf1984c3751c8e220cbeb6de0238d8e2a7a)) - [@sravioli](https://github.com/sravioli)
- bump the actions group with 7 updates - ([aa21060](https://github.com/sravioli/warden.wz/commit/aa2106088abf22a532cdafb0b920fd465ee43bb6)) - dependabot[bot]
#### Refactoring
- (**assert**) make cache_type_checks a no-op - ([976d44c](https://github.com/sravioli/warden.wz/commit/976d44cfb2470fda399a6229b02a099b3613f75e)) - sravioli
#### Style
- (**assert**) drop the unused self from _get_type - ([cfbb477](https://github.com/sravioli/warden.wz/commit/cfbb477780d1dc148e08e2c58e37279ca5676672)) - sravioli

- - -

## [1.0.1](https://github.com/sravioli/warden.wz/compare/051e2679ff0a4613924a0e935e29dcd0e8e6aa7c..1.0.1) - 2026-11-15
#### Performance Improvements
- (**bootstrap**) reuse shared plugin snapshot - ([e08a8e3](https://github.com/sravioli/warden.wz/commit/e08a8e38b8157df09581afd089d9b3dde43692c2)) - sravioli
#### Documentation
- (**readme**) update plugin READMEs - ([051e267](https://github.com/sravioli/warden.wz/commit/051e2679ff0a4613924a0e935e29dcd0e8e6aa7c)) - sravioli

- - -

## [1.0.0](https://github.com/sravioli/warden.wz/compare/a84ad41c73218b0cca69fb3a89669bf70dd1ebbd..1.0.0) - 2026-10-16
#### Features
- (**diagnostics**) enrich issue metadata - ([18e5b3b](https://github.com/sravioli/warden.wz/commit/18e5b3bdc0e5944662ac887fa8c05150c052469d)) - sravioli
- (**result**) add detailed logging option - ([9653f02](https://github.com/sravioli/warden.wz/commit/9653f02454bc9c16da306cc127688597ab9a016c)) - sravioli
- (**result**) format union branch details - ([67fdb7a](https://github.com/sravioli/warden.wz/commit/67fdb7add2dab8793e61f5ea7f6d4229534316da)) - sravioli
- (**schema**) enforce strict arrays and add tuples - ([58e7a1a](https://github.com/sravioli/warden.wz/commit/58e7a1ae6b237fc75bc37604dd3d58b96e59f522)) - sravioli
- (**schema**) add object relationship rules - ([64e56b7](https://github.com/sravioli/warden.wz/commit/64e56b7ab78f1dd3a3e8cb0a143d014ed518cdce)) - sravioli
- (**schema**) add map and record schemas - ([adbb577](https://github.com/sravioli/warden.wz/commit/adbb577313289b30b07e42872f67bd37fedaf9b3)) - sravioli
- (**schema**) add validation engine - ([b35301a](https://github.com/sravioli/warden.wz/commit/b35301ab65b130687d745936ff5d4be31a7a2c19)) - sravioli
#### Bug Fixes
- (**schema**) improve validation diagnostics - ([2738a23](https://github.com/sravioli/warden.wz/commit/2738a23932ebbbdfa535b93c0c2df36df7ce1dea)) - sravioli
- (**validation**) correct schema edge cases - ([788b19a](https://github.com/sravioli/warden.wz/commit/788b19a48663eee477760049fda82e6c8ace78bb)) - sravioli
#### Documentation
- (**contributing**) add warden guidelines - ([8a24a48](https://github.com/sravioli/warden.wz/commit/8a24a4877e4cd9bb73e848d6f34fbd168b7a9ed3)) - sravioli
- (**github**) polish issue templates - ([08183d3](https://github.com/sravioli/warden.wz/commit/08183d357fd921408ef31b3be49c5332c4a71b49)) - sravioli
- (**github**) add pull request template example - ([a31c6cd](https://github.com/sravioli/warden.wz/commit/a31c6cd191ae28b521d85cce71b7f56a500b67a4)) - sravioli
- (**github**) clarify pull request template selection - ([04a374d](https://github.com/sravioli/warden.wz/commit/04a374d3d1af864541caf457ecd76ccf99693696)) - sravioli
- (**github**) add default pull request guidance - ([395ba50](https://github.com/sravioli/warden.wz/commit/395ba50e5dd592ece2e5d1eefa5725037403d337)) - sravioli
- (**github**) add pull request templates - ([d44337a](https://github.com/sravioli/warden.wz/commit/d44337acba9a4489d18c9804cc84dc5276507834)) - sravioli
- (**github**) update issue templates for warden - ([074f44d](https://github.com/sravioli/warden.wz/commit/074f44d59a64bb44353c1a3008475464c22b763d)) - sravioli
- (**lua**) polish comment wording - ([dc7f5a6](https://github.com/sravioli/warden.wz/commit/dc7f5a6e8e44801e5215b9cfa38efb305dcf253d)) - sravioli
- (**readme**) clarify validation usage - ([0b64709](https://github.com/sravioli/warden.wz/commit/0b647096ace1f1ca21fb691aaf4b801b8e0dfb90)) - sravioli
- (**readme**) align documentation with implementation - ([6a63ec4](https://github.com/sravioli/warden.wz/commit/6a63ec49b40fe9f4ed7f72df415d0c339e2de925)) - sravioli
- (**readme**) document detailed result logging - ([b04ca83](https://github.com/sravioli/warden.wz/commit/b04ca832e6d83f7145044250a991117981e0800f)) - sravioli
- (**readme**) clarify union issue formatting - ([1dc87cd](https://github.com/sravioli/warden.wz/commit/1dc87cd46abd2de5012c28ae1ff3cced718b6a32)) - sravioli
- (**readme**) document advanced schema validation - ([184b635](https://github.com/sravioli/warden.wz/commit/184b635a78d8019d3f039c15b25656a76f9130b3)) - sravioli
- (**readme**) document validation API - ([efde583](https://github.com/sravioli/warden.wz/commit/efde58308a1e9a4b22dbe22f52f6de299f14011d)) - sravioli
- add code of conduct and funding - ([716159b](https://github.com/sravioli/warden.wz/commit/716159b23b9a5b20ad4fe8e58dad23ddf1d6f57f)) - sravioli
#### Tests
- (**schema**) cover advanced validation edge cases - ([0fa0b95](https://github.com/sravioli/warden.wz/commit/0fa0b952c75b6ae0afabe4db8bafb1c4959a4234)) - sravioli
#### Continuous Integration
- add lint, release and test jobs - ([b8e790a](https://github.com/sravioli/warden.wz/commit/b8e790a6ca9da5eeeac899bf1f46a5dd08de761c)) - sravioli

- - -

Changelog generated by [cocogitto](https://github.com/cocogitto/cocogitto).