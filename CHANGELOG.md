# Changelog

## [4.0.6](https://github.com/alrayyes/washy-washy-cli/compare/v4.0.5...v4.0.6) (2026-12-15)


### Bug Fixes

* **deps:** bump @washy-washy/pdf from 2.6.7 to 2.6.8 ([73fade3](https://github.com/alrayyes/washy-washy-cli/commit/73fade31ae0e765a8cf4085d6955d6106608a1fb))

## [4.0.5](https://github.com/alrayyes/washy-washy-cli/compare/v4.0.4...v4.0.5) (2026-12-08)


### Bug Fixes

* **deps:** bump @washy-washy/core from 2.0.1 to 2.0.2 ([a80cc50](https://github.com/alrayyes/washy-washy-cli/commit/a80cc504e9054d3cee5190b7aa3f773c9510a845))

## [4.0.4](https://github.com/alrayyes/washy-washy-cli/compare/v4.0.3...v4.0.4) (2026-12-06)


### Bug Fixes

* **deps:** bump @washy-washy/pdf from 2.6.6 to 2.6.7 ([3b6ec49](https://github.com/alrayyes/washy-washy-cli/commit/3b6ec491cec64711741b892a463f79f547bdd7eb))

## [4.0.3](https://github.com/alrayyes/washy-washy-cli/compare/v4.0.2...v4.0.3) (2026-11-27)


### Bug Fixes

* **deps:** move to @washy-washy/core 2 ([#366](https://github.com/alrayyes/washy-washy-cli/issues/366)) ([3df05b8](https://github.com/alrayyes/washy-washy-cli/commit/3df05b8fdc6d645bd2dc583729109a73e22b5aad))

## [4.0.2](https://github.com/alrayyes/washy-washy-cli/compare/v4.0.1...v4.0.2) (2026-11-27)


### Bug Fixes

* **nix:** install the latest release and keep the flake in step ([#338](https://github.com/alrayyes/washy-washy-cli/issues/338)) ([b5a2c3e](https://github.com/alrayyes/washy-washy-cli/commit/b5a2c3e9a9369af593c0707a954c89c991aee7ab))

## [4.0.1](https://github.com/alrayyes/washy-washy-cli/compare/v4.0.0...v4.0.1) (2026-11-24)


### Bug Fixes

* **deps:** bump oven/bun from 1.4.4-alpine to 1.4.5-alpine ([7ead5bc](https://github.com/alrayyes/washy-washy-cli/commit/7ead5bcb5b03264d4c586f2f2a19f32e56c733ba))

## [4.0.0](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.9...v4.0.0) (2026-11-04)


### ⚠ BREAKING CHANGES

* `bun run migrate-config` no longer exists. Anyone still on the old data/machine.json + data/washing-instructions.csv setup needs to hand-write data/washy-washy.json instead (see the README for the format), or migrate before upgrading.
* bump @washy-washy/pdf to 2.0.1 (breaking: render return shape, non-WinAnsi reporting) ([#131](https://github.com/alrayyes/washy-washy-cli/issues/131))
* the instruction CSV gains an `ironing` yes/no column and an `ironing_notes` column, and `iron_setting` no longer accepts `none`. An existing chart fails to parse until the ironing column is split in two. Both committed charts are migrated; the run names the first row that disagrees.

### Features

* add microfibre towels to the chart ([848101a](https://github.com/alrayyes/washy-washy-cli/commit/848101a55828d8a9ed368168d05621f42147edc4))
* add microfibre towels, and set the reference sheet to fit ([a9942ab](https://github.com/alrayyes/washy-washy-cli/commit/a9942ab2561034790e43c63b97607031275ec5af))
* add the combined config loader and a migration command ([#105](https://github.com/alrayyes/washy-washy-cli/issues/105)) ([f72d048](https://github.com/alrayyes/washy-washy-cli/commit/f72d048e526591b6f17e7d1640f219353876733d))
* bump @washy-washy/core to 1.3.0 (per-row reference citations) ([#127](https://github.com/alrayyes/washy-washy-cli/issues/127)) ([112eb74](https://github.com/alrayyes/washy-washy-cli/commit/112eb742a9f1707ac5e43aa730893d8de7faa0d6)), closes [#125](https://github.com/alrayyes/washy-washy-cli/issues/125)
* **ci:** publish the container image, and build it before trusting it ([fa65897](https://github.com/alrayyes/washy-washy-cli/commit/fa658979a7776a2fa8ee1dbce3f3d733b0372adb))
* **ci:** publish the container image, and build it before trusting it ([eb961ff](https://github.com/alrayyes/washy-washy-cli/commit/eb961ff0030dc390f2c6e850edd481d518d8688b))
* **ci:** publish the test and coverage reports to GitHub Pages ([#261](https://github.com/alrayyes/washy-washy-cli/issues/261)) ([59bf11f](https://github.com/alrayyes/washy-washy-cli/commit/59bf11f0d72723d22e98d62c9861ce58b2b2092f))
* **core:** mirror washy-washy-core's combined config module locally ([#104](https://github.com/alrayyes/washy-washy-cli/issues/104)) ([a688ade](https://github.com/alrayyes/washy-washy-cli/commit/a688ade41a3b6733094a6c208d51b83a7b6d33a7))
* cut the CLI over to the combined machine+chart config ([#106](https://github.com/alrayyes/washy-washy-cli/issues/106)) ([c79b802](https://github.com/alrayyes/washy-washy-cli/commit/c79b8023ec921c32e9061ee853d9d29961e2868f))
* describe the appliances and validate the instruction CSV ([22cf6c1](https://github.com/alrayyes/washy-washy-cli/commit/22cf6c109a9aa33b4cf1e4ca7735d0c9f3109fb7))
* describe the CSV in a schema other tools can read ([2a2ce6e](https://github.com/alrayyes/washy-washy-cli/commit/2a2ce6eba4f22c2033297c38ac3734c21e1a96c7))
* make ironing a boolean rather than a sentence to parse ([#28](https://github.com/alrayyes/washy-washy-cli/issues/28)) ([96a5c25](https://github.com/alrayyes/washy-washy-cli/commit/96a5c25666cc054dc9bdf239036e2837276d077d))
* make the appliances data instead of code ([20f0c58](https://github.com/alrayyes/washy-washy-cli/commit/20f0c5803631c66df04e38ccfc40fcce6c986228))
* make the appliances data instead of code ([65f3a00](https://github.com/alrayyes/washy-washy-cli/commit/65f3a00f8070b25a40675668007142cf22443edd))
* merge cards on the settings rather than on every attribute ([a6d2342](https://github.com/alrayyes/washy-washy-cli/commit/a6d234216bfe5d6e9acf930c78e75845078fe6f4))
* package the CLI for AUR, deb, and rpm ([#151](https://github.com/alrayyes/washy-washy-cli/issues/151)) ([2c5bef6](https://github.com/alrayyes/washy-washy-cli/commit/2c5bef61124e3d03ed149359d67b1de29bf9c712))
* package washy-washy-cli for Nix/NixOS via a flake.nix ([#161](https://github.com/alrayyes/washy-washy-cli/issues/161)) ([c86c1fb](https://github.com/alrayyes/washy-washy-cli/commit/c86c1fb3aebd64ca2b4db0d356b2e3f971284b59)), closes [#160](https://github.com/alrayyes/washy-washy-cli/issues/160)
* render the phone and printable PDFs ([c39904b](https://github.com/alrayyes/washy-washy-cli/commit/c39904bc76f87196ad26873aabd8c48423210315))
* run it in a container ([6c475af](https://github.com/alrayyes/washy-washy-cli/commit/6c475af463a4d679bd4b2740829db261f4f16838))
* run it in a container ([cc7010c](https://github.com/alrayyes/washy-washy-cli/commit/cc7010c4a4b3ad245e2ac76a26e6d605a0416ecb))
* set the reference sheet to fit rather than spill ([37fe04e](https://github.com/alrayyes/washy-washy-cli/commit/37fe04e71fb86fe67541d1acadadd87b318b65a4))
* ship a dummy chart and keep your own out of git ([808614a](https://github.com/alrayyes/washy-washy-cli/commit/808614a1c287f84b45d76f950b954cddbe02c2f2))
* ship a dummy chart, a schema for it, and a licence ([04e33be](https://github.com/alrayyes/washy-washy-cli/commit/04e33beaa5a2cecbb11a10e3582d112d9282ea14))
* shoot a screenshot of every sheet, and catch a stale one ([#30](https://github.com/alrayyes/washy-washy-cli/issues/30)) ([15766d7](https://github.com/alrayyes/washy-washy-cli/commit/15766d75d254a05564f49568ad870a4ba0d26c1a))
* swap @washy-washy/core and @washy-washy/pdf for published versions ([#113](https://github.com/alrayyes/washy-washy-cli/issues/113)) ([f7b4f45](https://github.com/alrayyes/washy-washy-cli/commit/f7b4f45887b98b7b1bdee9326b7962cb2e7a85fb)), closes [#94](https://github.com/alrayyes/washy-washy-cli/issues/94)
* validate the machine file against its JSON Schema ([#33](https://github.com/alrayyes/washy-washy-cli/issues/33)) ([f37993f](https://github.com/alrayyes/washy-washy-cli/commit/f37993f6914282f513daac6328dc798bc8f2071e)), closes [#32](https://github.com/alrayyes/washy-washy-cli/issues/32)
* validate-config and new-config commands, config schema autocomplete ([#112](https://github.com/alrayyes/washy-washy-cli/issues/112)) ([5fd7c1d](https://github.com/alrayyes/washy-washy-cli/commit/5fd7c1dc0f5436d271b1cd5ae48dd617dbed6557))
* **web:** a read-only page showing the full loaded config ([#81](https://github.com/alrayyes/washy-washy-cli/issues/81)) ([dc4ae3b](https://github.com/alrayyes/washy-washy-cli/commit/dc4ae3bb3a892dfc7a461fb3eb0aeb95dd124c74))
* **web:** add a site nav for Home and Config ([#85](https://github.com/alrayyes/washy-washy-cli/issues/85)) ([61137a3](https://github.com/alrayyes/washy-washy-cli/commit/61137a37a8e730c4e52336281f4206a8a2d10b5f))
* **web:** make the chart editable on the config page ([#86](https://github.com/alrayyes/washy-washy-cli/issues/86)) ([8b50086](https://github.com/alrayyes/washy-washy-cli/commit/8b500867540e2ae5be9368322d11738e44b902af))
* **web:** make the edit cards look like the read-only sheet's cards ([#93](https://github.com/alrayyes/washy-washy-cli/issues/93)) ([5ceed9b](https://github.com/alrayyes/washy-washy-cli/commit/5ceed9b1908d274c39bc7894300de98cb3e5d529))
* **web:** persist filter and navigation state ([#61](https://github.com/alrayyes/washy-washy-cli/issues/61)) ([3860268](https://github.com/alrayyes/washy-washy-cli/commit/3860268329b00221fa3f0df1cc6459af68df4c40))
* **web:** render the six sheets in-browser with filters ([#59](https://github.com/alrayyes/washy-washy-cli/issues/59)) ([2d6ffe6](https://github.com/alrayyes/washy-washy-cli/commit/2d6ffe69c78f6330f8cf925aa7a2fadc9b42138a))
* **web:** scaffold apps/web on Astro with Cloudflare Pages deploy ([#49](https://github.com/alrayyes/washy-washy-cli/issues/49)) ([e9882ab](https://github.com/alrayyes/washy-washy-cli/commit/e9882ab929bc5efc60bedbb00c79fb26165ff4cb))
* **web:** shareable URL for the current filter state ([#82](https://github.com/alrayyes/washy-washy-cli/issues/82)) ([2f1cec0](https://github.com/alrayyes/washy-washy-cli/commit/2f1cec0a7ab1723174a7342aeb52a7c257b38f12))
* **web:** upload and download a custom chart as JSON ([#62](https://github.com/alrayyes/washy-washy-cli/issues/62)) ([8c2a379](https://github.com/alrayyes/washy-washy-cli/commit/8c2a3799b1fbcac9fae713e2a247d5b1f3217472))
* **web:** use typed inputs on the editable chart, not text everywhere ([#89](https://github.com/alrayyes/washy-washy-cli/issues/89)) ([020fc6b](https://github.com/alrayyes/washy-washy-cli/commit/020fc6bd8b7ceba338162d7a94c27acc3c87beb1))
* work out which piles can share a drum ([d8ad9be](https://github.com/alrayyes/washy-washy-cli/commit/d8ad9be0a334b5d31838cb55792b025534f0347a))
* write a per-pile card PDF using @washy-washy/pdf's renderCard ([#137](https://github.com/alrayyes/washy-washy-cli/issues/137)) ([4b5290a](https://github.com/alrayyes/washy-washy-cli/commit/4b5290a4e281f80baf2242f64203ce1e7e3ef6ca))


### Bug Fixes

* .gitignore never updated for the combined config ([#119](https://github.com/alrayyes/washy-washy-cli/issues/119)) ([2a597f3](https://github.com/alrayyes/washy-washy-cli/commit/2a597f3ebbf02115f8ad80dbed5d7d740de3ad36)), closes [#118](https://github.com/alrayyes/washy-washy-cli/issues/118)
* **aur:** point x86_64 source at the real washy-washy-cli-linux-x64 asset ([#171](https://github.com/alrayyes/washy-washy-cli/issues/171)) ([7db262e](https://github.com/alrayyes/washy-washy-cli/commit/7db262e90352304fb736ec4dbbfbca91d6d6bede))
* bump @washy-washy/core to 1.3.1 (duration field validation) ([#135](https://github.com/alrayyes/washy-washy-cli/issues/135)) ([0b1f067](https://github.com/alrayyes/washy-washy-cli/commit/0b1f067e02845ddc1e18709623ffd5921752f9f8))
* bump @washy-washy/pdf to 1.0.2 (two correctness fixes) ([#115](https://github.com/alrayyes/washy-washy-cli/issues/115)) ([f458914](https://github.com/alrayyes/washy-washy-cli/commit/f4589148a35197c1cc0999fe214ed432ad7f42e3)), closes [#114](https://github.com/alrayyes/washy-washy-cli/issues/114)
* bump @washy-washy/pdf to 1.0.3 (mix matrix contrast) ([#122](https://github.com/alrayyes/washy-washy-cli/issues/122)) ([e64e12a](https://github.com/alrayyes/washy-washy-cli/commit/e64e12a8ce5a8c6f34f1146b2244865d4e2e1ef9)), closes [#120](https://github.com/alrayyes/washy-washy-cli/issues/120)
* bump @washy-washy/pdf to 2.0.1 (breaking: render return shape, non-WinAnsi reporting) ([#131](https://github.com/alrayyes/washy-washy-cli/issues/131)) ([d086379](https://github.com/alrayyes/washy-washy-cli/commit/d086379f2d38442b32f42ac3dbe91656a433fd64)), closes [#128](https://github.com/alrayyes/washy-washy-cli/issues/128)
* bump @washy-washy/pdf to 2.3.5 (near-blank continuation pages) ([#136](https://github.com/alrayyes/washy-washy-cli/issues/136)) ([f72a0e0](https://github.com/alrayyes/washy-washy-cli/commit/f72a0e070f67017599755d095564aed27be1f028))
* **ci:** clear the bun audit advisories blocking every PR ([#258](https://github.com/alrayyes/washy-washy-cli/issues/258)) ([3a76312](https://github.com/alrayyes/washy-washy-cli/commit/3a763126556ea934e04be417bf84aff89473d505))
* **ci:** install Vale without needing node ([8a1cc18](https://github.com/alrayyes/washy-washy-cli/commit/8a1cc188ef745e570a08643d513925daa715c641))
* **ci:** let commitlint read the repository it was given ([6f9d42e](https://github.com/alrayyes/washy-washy-cli/commit/6f9d42efec8480af484e8658985a9bebe5f40f7c))
* **ci:** let vale sync reach GitHub, and pin what it fetches ([e09f678](https://github.com/alrayyes/washy-washy-cli/commit/e09f6781c43a1e504decf92e6a31ba8cd02eed91))
* **ci:** let vale sync reach GitHub, and pin what it fetches ([4f57746](https://github.com/alrayyes/washy-washy-cli/commit/4f577461811b09b48b6bb800ae81766888fe1ffb))
* **ci:** make Dependabot and the release job work against a protected main ([0096775](https://github.com/alrayyes/washy-washy-cli/commit/0096775a5c86dfdee739ca6c45e919a06f136a0c))
* **ci:** release with a token the ruleset lets through ([54a1794](https://github.com/alrayyes/washy-washy-cli/commit/54a1794ed71906f28fb3e964b39b02d052476d62))
* **ci:** repair broken dependabot auto-merge permissions and token ([#196](https://github.com/alrayyes/washy-washy-cli/issues/196)) ([acd65f8](https://github.com/alrayyes/washy-washy-cli/commit/acd65f805e66d9a1fd1db0d7c58de537680fa24b))
* **ci:** run semantic-release on Node, and stop failing without a token ([7830eaa](https://github.com/alrayyes/washy-washy-cli/commit/7830eaa4b805ff470e5b64b9989ba38044e6589d))
* **ci:** run semantic-release on Node, and stop failing without a token ([0dfb127](https://github.com/alrayyes/washy-washy-cli/commit/0dfb127bc8fc5cd3dafdb5e6308c59bb739d1274))
* **ci:** run Vale on a glibc image ([f92e7ce](https://github.com/alrayyes/washy-washy-cli/commit/f92e7ceb900cbcc9e78fd51db914d5ee343f8578))
* **ci:** run Vale on a glibc image ([f72271b](https://github.com/alrayyes/washy-washy-cli/commit/f72271bf16d7176ca2723e37837e8899cab7f001))
* **cli:** --help exits 0, not 1 ([#175](https://github.com/alrayyes/washy-washy-cli/issues/175)) ([93392f7](https://github.com/alrayyes/washy-washy-cli/commit/93392f7ff7def4f7e7d2414b28575f834dbe25cc))
* **cli:** list -o and -h in the --help text ([#299](https://github.com/alrayyes/washy-washy-cli/issues/299)) ([672a110](https://github.com/alrayyes/washy-washy-cli/commit/672a110330ac8c37e06ff3cb3959853ae5bd4bf0))
* **cli:** name washy-washy-cli in the --help usage line ([#296](https://github.com/alrayyes/washy-washy-cli/issues/296)) ([ce58887](https://github.com/alrayyes/washy-washy-cli/commit/ce588874d8ab093162b82d27102eefcf066ea2c2)), closes [#295](https://github.com/alrayyes/washy-washy-cli/issues/295)
* **deps:** bump @react-pdf/renderer from 4.6.0 to 4.6.1 ([a1f208d](https://github.com/alrayyes/washy-washy-cli/commit/a1f208d6429991ba2713b5c1c136fa57d050157a))
* **deps:** bump @washy-washy/core from 1.3.1 to 1.4.1 ([cf911b6](https://github.com/alrayyes/washy-washy-cli/commit/cf911b6df6027222ab4c3daa283528bd3a110020))
* **deps:** bump @washy-washy/core from 1.4.1 to 1.5.0 ([c459740](https://github.com/alrayyes/washy-washy-cli/commit/c4597402fb13cbb0798259c91294a28ec31d0ed6))
* **deps:** bump @washy-washy/core from 1.5.0 to 1.5.6 ([5756d9a](https://github.com/alrayyes/washy-washy-cli/commit/5756d9a74da48986b42e0ca2bbd3126f012ed5cd))
* **deps:** bump @washy-washy/core from 1.5.6 to 1.6.1 ([4ad15b6](https://github.com/alrayyes/washy-washy-cli/commit/4ad15b6ad31f7e4290ae1ff6ab4eb7119ff7ef32))
* **deps:** bump @washy-washy/core from 1.6.1 to 1.6.3 ([4936a3d](https://github.com/alrayyes/washy-washy-cli/commit/4936a3dc43ea6f8dd3568bb8720b9e434c46c984))
* **deps:** bump @washy-washy/core from 1.6.3 to 1.6.4 ([bfadbeb](https://github.com/alrayyes/washy-washy-cli/commit/bfadbeb20293d53c67dcb701b1f74287c2dd2b88))
* **deps:** bump @washy-washy/pdf from 2.3.5 to 2.3.7 ([#166](https://github.com/alrayyes/washy-washy-cli/issues/166)) ([51fd5a5](https://github.com/alrayyes/washy-washy-cli/commit/51fd5a51ff9f8b1d3e406d4390b801003f61303a))
* **deps:** bump @washy-washy/pdf from 2.3.7 to 2.3.8 ([8200b07](https://github.com/alrayyes/washy-washy-cli/commit/8200b070c79e4cab0cc263986d3f7bc6467c40b1))
* **deps:** bump @washy-washy/pdf from 2.3.8 to 2.4.2 ([00bafc7](https://github.com/alrayyes/washy-washy-cli/commit/00bafc7993ad3c805f49f401a1415fa152b382a8))
* **deps:** bump @washy-washy/pdf from 2.4.3 to 2.5.2 ([8922b89](https://github.com/alrayyes/washy-washy-cli/commit/8922b89bbd9bbde5a0c26c9545f693e86f10c07c))
* **deps:** bump @washy-washy/pdf from 2.5.2 to 2.6.2 ([9d0a3d4](https://github.com/alrayyes/washy-washy-cli/commit/9d0a3d447c8249bf70421eb834b7e5b61e1a91ce))
* **deps:** bump @washy-washy/pdf from 2.6.2 to 2.6.4 ([65de872](https://github.com/alrayyes/washy-washy-cli/commit/65de87278b416fd248af0edf824e326c9cac740f))
* **deps:** bump @washy-washy/pdf to 2.4.3, drop the pdfkit patch ([#234](https://github.com/alrayyes/washy-washy-cli/issues/234)) ([eb67b33](https://github.com/alrayyes/washy-washy-cli/commit/eb67b333a3326d13e93f25d23006bbf10cf6ddfa))
* **deps:** bump oven/bun from 1.3.14-alpine to 1.4.0-alpine ([dce5bec](https://github.com/alrayyes/washy-washy-cli/commit/dce5beca775ae68211a66340dfdc4b79371f3173))
* **deps:** bump oven/bun from 1.4.0-alpine to 1.4.2-alpine ([4361f79](https://github.com/alrayyes/washy-washy-cli/commit/4361f79f458dfae8e06ecdb0672ca9723c7c1bdb))
* **deps:** bump oven/bun from 1.4.2-alpine to 1.4.3-alpine ([742063f](https://github.com/alrayyes/washy-washy-cli/commit/742063faec385879b7b7e592fe06a85e2350103d))
* **deps:** bump oven/bun from 1.4.3-alpine to 1.4.4-alpine ([396b5b1](https://github.com/alrayyes/washy-washy-cli/commit/396b5b1d233844cc4a6b540b1edf25966280ef18))
* **deps:** patch pdfkit's standard-fonts loader for bun build --compile ([#232](https://github.com/alrayyes/washy-washy-cli/issues/232)) ([61aa1d8](https://github.com/alrayyes/washy-washy-cli/commit/61aa1d82a684ab5b09ce0b41359553dc6b1a301f))
* **flake:** bump to v3.1.1 and its real asset hashes ([#174](https://github.com/alrayyes/washy-washy-cli/issues/174)) ([1bf598d](https://github.com/alrayyes/washy-washy-cli/commit/1bf598d0ef4a553a18489e002951e742b0edc9b8))
* **flake:** bump to v3.1.2 and its real asset hashes ([#177](https://github.com/alrayyes/washy-washy-cli/issues/177)) ([df3547b](https://github.com/alrayyes/washy-washy-cli/commit/df3547b1911b4057c0d4cb917201fa9514ccf7d4))
* **hooks:** lint only staged Markdown in pre-commit ([#264](https://github.com/alrayyes/washy-washy-cli/issues/264)) ([b01f687](https://github.com/alrayyes/washy-washy-cli/commit/b01f687aa546d9bde736b3f0af599cf7df40527d)), closes [#263](https://github.com/alrayyes/washy-washy-cli/issues/263)
* **release:** bootstrap release-please from the migration commit ([#154](https://github.com/alrayyes/washy-washy-cli/issues/154)) ([ee607a6](https://github.com/alrayyes/washy-washy-cli/commit/ee607a6dc2f4d5f8bab33f3d17c0e6043d98ab12))
* **release:** push the changelog with the hooks turned off ([#16](https://github.com/alrayyes/washy-washy-cli/issues/16)) ([25d91df](https://github.com/alrayyes/washy-washy-cli/commit/25d91df79103d16f062616c94f5d6e6141c57492)), closes [#15](https://github.com/alrayyes/washy-washy-cli/issues/15)
* **release:** version-qualify the AUR man page source filename ([#185](https://github.com/alrayyes/washy-washy-cli/issues/185)) ([6924b5d](https://github.com/alrayyes/washy-washy-cli/commit/6924b5d0342105f99758cae2ecf153dce2eac861))
* **release:** write notes that list what landed ([#9](https://github.com/alrayyes/washy-washy-cli/issues/9)) ([ba7184d](https://github.com/alrayyes/washy-washy-cli/commit/ba7184d693a8310826bc161e1d9d74c3a09ea293))
* stop the no-iron card repeating itself down the page ([#27](https://github.com/alrayyes/washy-washy-cli/issues/27)) ([da99fef](https://github.com/alrayyes/washy-washy-cli/commit/da99fefe13a107ca301994af04eb87a4afdb42f9))


### Performance Improvements

* **web:** code-split the PDF renderer out of the main chunk ([#65](https://github.com/alrayyes/washy-washy-cli/issues/65)) ([f3e2bde](https://github.com/alrayyes/washy-washy-cli/commit/f3e2bde75edf9c56a8d5707b826ffdaec2f3db9c))


### Miscellaneous Chores

* drop leftover CSV migration tooling and docs ([#141](https://github.com/alrayyes/washy-washy-cli/issues/141)) ([df27a32](https://github.com/alrayyes/washy-washy-cli/commit/df27a3286313df170912eabddc39b7da3f528db5)), closes [#140](https://github.com/alrayyes/washy-washy-cli/issues/140)

## [3.2.9](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.8...v3.2.9) (2026-11-04)


### Bug Fixes

* **deps:** bump @washy-washy/core from 1.6.3 to 1.6.4 ([bfadbeb](https://github.com/alrayyes/washy-washy-cli/commit/bfadbeb20293d53c67dcb701b1f74287c2dd2b88))

## [3.2.8](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.7...v3.2.8) (2026-10-27)


### Bug Fixes

* **deps:** bump oven/bun from 1.4.3-alpine to 1.4.4-alpine ([396b5b1](https://github.com/alrayyes/washy-washy-cli/commit/396b5b1d233844cc4a6b540b1edf25966280ef18))

## [3.2.7](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.6...v3.2.7) (2026-10-24)


### Bug Fixes

* **cli:** list -o and -h in the --help text ([#299](https://github.com/alrayyes/washy-washy-cli/issues/299)) ([672a110](https://github.com/alrayyes/washy-washy-cli/commit/672a110330ac8c37e06ff3cb3959853ae5bd4bf0))

## [3.2.6](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.5...v3.2.6) (2026-10-24)


### Bug Fixes

* **cli:** name washy-washy-cli in the --help usage line ([#296](https://github.com/alrayyes/washy-washy-cli/issues/296)) ([ce58887](https://github.com/alrayyes/washy-washy-cli/commit/ce588874d8ab093162b82d27102eefcf066ea2c2)), closes [#295](https://github.com/alrayyes/washy-washy-cli/issues/295)

## [3.2.5](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.4...v3.2.5) (2026-10-20)


### Bug Fixes

* **deps:** bump @washy-washy/pdf from 2.6.2 to 2.6.4 ([65de872](https://github.com/alrayyes/washy-washy-cli/commit/65de87278b416fd248af0edf824e326c9cac740f))

## [3.2.4](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.3...v3.2.4) (2026-10-20)


### Bug Fixes

* **deps:** bump @washy-washy/core from 1.6.1 to 1.6.3 ([4936a3d](https://github.com/alrayyes/washy-washy-cli/commit/4936a3dc43ea6f8dd3568bb8720b9e434c46c984))

## [3.2.3](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.2...v3.2.3) (2026-10-14)


### Bug Fixes

* **deps:** bump @washy-washy/pdf from 2.5.2 to 2.6.2 ([9d0a3d4](https://github.com/alrayyes/washy-washy-cli/commit/9d0a3d447c8249bf70421eb834b7e5b61e1a91ce))

## [3.2.2](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.1...v3.2.2) (2026-10-14)


### Bug Fixes

* **deps:** bump @washy-washy/core from 1.5.6 to 1.6.1 ([4ad15b6](https://github.com/alrayyes/washy-washy-cli/commit/4ad15b6ad31f7e4290ae1ff6ab4eb7119ff7ef32))
* **deps:** bump oven/bun from 1.4.2-alpine to 1.4.3-alpine ([742063f](https://github.com/alrayyes/washy-washy-cli/commit/742063faec385879b7b7e592fe06a85e2350103d))

## [3.2.1](https://github.com/alrayyes/washy-washy-cli/compare/v3.2.0...v3.2.1) (2026-10-10)


### Bug Fixes

* **hooks:** lint only staged Markdown in pre-commit ([#264](https://github.com/alrayyes/washy-washy-cli/issues/264)) ([b01f687](https://github.com/alrayyes/washy-washy-cli/commit/b01f687aa546d9bde736b3f0af599cf7df40527d)), closes [#263](https://github.com/alrayyes/washy-washy-cli/issues/263)

## [3.2.0](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.17...v3.2.0) (2026-10-09)


### Features

* **ci:** publish the test and coverage reports to GitHub Pages ([#261](https://github.com/alrayyes/washy-washy-cli/issues/261)) ([59bf11f](https://github.com/alrayyes/washy-washy-cli/commit/59bf11f0d72723d22e98d62c9861ce58b2b2092f))

## [3.1.17](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.16...v3.1.17) (2026-10-06)


### Bug Fixes

* **ci:** clear the bun audit advisories blocking every PR ([#258](https://github.com/alrayyes/washy-washy-cli/issues/258)) ([3a76312](https://github.com/alrayyes/washy-washy-cli/commit/3a763126556ea934e04be417bf84aff89473d505))

## [3.1.16](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.15...v3.1.16) (2026-10-02)


### Bug Fixes

* **ci:** re-run release-auto-merge when release-please adds its label ([#249](https://github.com/alrayyes/washy-washy-cli/issues/249)) ([c73927a](https://github.com/alrayyes/washy-washy-cli/commit/c73927ad95fd7813ad705e3744ca06ba34d1a375)), closes [#248](https://github.com/alrayyes/washy-washy-cli/issues/248)

## [3.1.15](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.14...v3.1.15) (2026-09-29)


### Bug Fixes

* **deps:** bump @washy-washy/pdf from 2.4.3 to 2.5.2 ([8922b89](https://github.com/alrayyes/washy-washy-cli/commit/8922b89bbd9bbde5a0c26c9545f693e86f10c07c))

## [3.1.14](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.13...v3.1.14) (2026-09-16)


### Bug Fixes

* **deps:** bump @washy-washy/pdf to 2.4.3, drop the pdfkit patch ([#234](https://github.com/alrayyes/washy-washy-cli/issues/234)) ([eb67b33](https://github.com/alrayyes/washy-washy-cli/commit/eb67b333a3326d13e93f25d23006bbf10cf6ddfa))

## [3.1.13](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.12...v3.1.13) (2026-09-16)


### Bug Fixes

* **deps:** patch pdfkit's standard-fonts loader for bun build --compile ([#232](https://github.com/alrayyes/washy-washy-cli/issues/232)) ([61aa1d8](https://github.com/alrayyes/washy-washy-cli/commit/61aa1d82a684ab5b09ce0b41359553dc6b1a301f))

## [3.1.12](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.11...v3.1.12) (2026-09-15)


### Bug Fixes

* **deps:** bump @washy-washy/pdf from 2.3.8 to 2.4.2 ([00bafc7](https://github.com/alrayyes/washy-washy-cli/commit/00bafc7993ad3c805f49f401a1415fa152b382a8))

## [3.1.11](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.10...v3.1.11) (2026-09-15)


### Bug Fixes

* **deps:** bump @washy-washy/core from 1.5.0 to 1.5.6 ([5756d9a](https://github.com/alrayyes/washy-washy-cli/commit/5756d9a74da48986b42e0ca2bbd3126f012ed5cd))

## [3.1.10](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.9...v3.1.10) (2026-09-09)


### Bug Fixes

* **deps:** bump js-yaml to 4.3.2 for GHSA-2883-xcg3-v3hh ([#216](https://github.com/alrayyes/washy-washy-cli/issues/216)) ([0c5569f](https://github.com/alrayyes/washy-washy-cli/commit/0c5569fc576566ce0135725e3c1b90ee9a13d2fe))

## [3.1.9](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.8...v3.1.9) (2026-09-08)


### Bug Fixes

* **deps:** bump @washy-washy/core from 1.4.1 to 1.5.0 ([c459740](https://github.com/alrayyes/washy-washy-cli/commit/c4597402fb13cbb0798259c91294a28ec31d0ed6))

## [3.1.8](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.7...v3.1.8) (2026-09-08)


### Bug Fixes

* **deps:** bump @washy-washy/pdf from 2.3.7 to 2.3.8 ([8200b07](https://github.com/alrayyes/washy-washy-cli/commit/8200b070c79e4cab0cc263986d3f7bc6467c40b1))

## [3.1.7](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.6...v3.1.7) (2026-09-08)


### Bug Fixes

* **deps:** bump oven/bun from 1.4.0-alpine to 1.4.2-alpine ([4361f79](https://github.com/alrayyes/washy-washy-cli/commit/4361f79f458dfae8e06ecdb0672ca9723c7c1bdb))

## [3.1.6](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.5...v3.1.6) (2026-09-04)


### Bug Fixes

* **ci:** repair broken dependabot auto-merge permissions and token ([#196](https://github.com/alrayyes/washy-washy-cli/issues/196)) ([acd65f8](https://github.com/alrayyes/washy-washy-cli/commit/acd65f805e66d9a1fd1db0d7c58de537680fa24b))

## [3.1.5](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.4...v3.1.5) (2026-09-02)


### Bug Fixes

* **aur:** compute per-architecture checksums by hand, not updpkgsums ([#190](https://github.com/alrayyes/washy-washy-cli/issues/190)) ([1eb8266](https://github.com/alrayyes/washy-washy-cli/commit/1eb8266f8608a7f547d7a9cb53508627ea951951)), closes [#189](https://github.com/alrayyes/washy-washy-cli/issues/189)
* **release:** use RELEASE_TOKEN to auto-merge release-please's PR ([#191](https://github.com/alrayyes/washy-washy-cli/issues/191)) ([c244193](https://github.com/alrayyes/washy-washy-cli/commit/c24419331ac8787ef09672f087f22b92904d9cf4)), closes [#188](https://github.com/alrayyes/washy-washy-cli/issues/188)

## [3.1.4](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.3...v3.1.4) (2026-09-02)


### Bug Fixes

* **release:** version-qualify the AUR man page source filename ([#185](https://github.com/alrayyes/washy-washy-cli/issues/185)) ([6924b5d](https://github.com/alrayyes/washy-washy-cli/commit/6924b5d0342105f99758cae2ecf153dce2eac861))

## [3.1.3](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.2...v3.1.3) (2026-09-01)


### Bug Fixes

* **flake:** bump to v3.1.2 and its real asset hashes ([#177](https://github.com/alrayyes/washy-washy-cli/issues/177)) ([df3547b](https://github.com/alrayyes/washy-washy-cli/commit/df3547b1911b4057c0d4cb917201fa9514ccf7d4))

## [3.1.2](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.1...v3.1.2) (2026-09-01)


### Bug Fixes

* **cli:** --help exits 0, not 1 ([#175](https://github.com/alrayyes/washy-washy-cli/issues/175)) ([93392f7](https://github.com/alrayyes/washy-washy-cli/commit/93392f7ff7def4f7e7d2414b28575f834dbe25cc))
* **flake:** bump to v3.1.1 and its real asset hashes ([#174](https://github.com/alrayyes/washy-washy-cli/issues/174)) ([1bf598d](https://github.com/alrayyes/washy-washy-cli/commit/1bf598d0ef4a553a18489e002951e742b0edc9b8))
* **release:** use RELEASE_TOKEN for release-please-action ([#173](https://github.com/alrayyes/washy-washy-cli/issues/173)) ([57ca86a](https://github.com/alrayyes/washy-washy-cli/commit/57ca86a376101e12bf516a203a637b273a784823))

## [3.1.1](https://github.com/alrayyes/washy-washy-cli/compare/v3.1.0...v3.1.1) (2026-09-01)


### Bug Fixes

* **aur:** point x86_64 source at the real washy-washy-cli-linux-x64 asset ([#171](https://github.com/alrayyes/washy-washy-cli/issues/171)) ([7db262e](https://github.com/alrayyes/washy-washy-cli/commit/7db262e90352304fb736ec4dbbfbca91d6d6bede))
* **deps:** bump @washy-washy/pdf from 2.3.5 to 2.3.7 ([#166](https://github.com/alrayyes/washy-washy-cli/issues/166)) ([51fd5a5](https://github.com/alrayyes/washy-washy-cli/commit/51fd5a51ff9f8b1d3e406d4390b801003f61303a))
* **docs:** regenerate stale example PDFs and screenshots ([#172](https://github.com/alrayyes/washy-washy-cli/issues/172)) ([84079c9](https://github.com/alrayyes/washy-washy-cli/commit/84079c9a94a093d1c8166d30988442f67b6f436e))

## [3.1.0](https://github.com/alrayyes/washy-washy-cli/compare/v3.0.0...v3.1.0) (2026-09-01)


### Features

* package washy-washy-cli for Nix/NixOS via a flake.nix ([#161](https://github.com/alrayyes/washy-washy-cli/issues/161)) ([c86c1fb](https://github.com/alrayyes/washy-washy-cli/commit/c86c1fb3aebd64ca2b4db0d356b2e3f971284b59)), closes [#160](https://github.com/alrayyes/washy-washy-cli/issues/160)


### Bug Fixes

* **release:** install gh in the packaging container ([#163](https://github.com/alrayyes/washy-washy-cli/issues/163)) ([0fa286e](https://github.com/alrayyes/washy-washy-cli/commit/0fa286e6f82738321be431f1432c8022dd93840f)), closes [#162](https://github.com/alrayyes/washy-washy-cli/issues/162)
* **release:** use bash for the packaging step, add a re-run trigger ([#156](https://github.com/alrayyes/washy-washy-cli/issues/156)) ([e1a17bf](https://github.com/alrayyes/washy-washy-cli/commit/e1a17bf9e65370c8d820d337e97eeab634184882))
* **release:** wire NFPM_GOARCH to the bun target name, not the nfpm arch ([#159](https://github.com/alrayyes/washy-washy-cli/issues/159)) ([b3eb860](https://github.com/alrayyes/washy-washy-cli/commit/b3eb860dc557e78a36a9fb071adc47f262876eb1)), closes [#158](https://github.com/alrayyes/washy-washy-cli/issues/158)

## [3.0.0](https://github.com/alrayyes/washy-washy-cli/compare/v2.16.0...v3.0.0) (2026-08-31)


### ⚠ BREAKING CHANGES

* `bun run migrate-config` no longer exists. Anyone still on the old data/machine.json + data/washing-instructions.csv setup needs to hand-write data/washy-washy.json instead (see the README for the format), or migrate before upgrading.
* bump @washy-washy/pdf to 2.0.1 (breaking: render return shape, non-WinAnsi reporting) ([#131](https://github.com/alrayyes/washy-washy-cli/issues/131))

### Features

* bump @washy-washy/core to 1.3.0 (per-row reference citations) ([#127](https://github.com/alrayyes/washy-washy-cli/issues/127)) ([112eb74](https://github.com/alrayyes/washy-washy-cli/commit/112eb742a9f1707ac5e43aa730893d8de7faa0d6)), closes [#125](https://github.com/alrayyes/washy-washy-cli/issues/125)
* package the CLI for AUR, deb, and rpm ([#151](https://github.com/alrayyes/washy-washy-cli/issues/151)) ([2c5bef6](https://github.com/alrayyes/washy-washy-cli/commit/2c5bef61124e3d03ed149359d67b1de29bf9c712))
* swap @washy-washy/core and @washy-washy/pdf for published versions ([#113](https://github.com/alrayyes/washy-washy-cli/issues/113)) ([f7b4f45](https://github.com/alrayyes/washy-washy-cli/commit/f7b4f45887b98b7b1bdee9326b7962cb2e7a85fb)), closes [#94](https://github.com/alrayyes/washy-washy-cli/issues/94)
* write a per-pile card PDF using @washy-washy/pdf's renderCard ([#137](https://github.com/alrayyes/washy-washy-cli/issues/137)) ([4b5290a](https://github.com/alrayyes/washy-washy-cli/commit/4b5290a4e281f80baf2242f64203ce1e7e3ef6ca))


### Bug Fixes

* .gitignore never updated for the combined config ([#119](https://github.com/alrayyes/washy-washy-cli/issues/119)) ([2a597f3](https://github.com/alrayyes/washy-washy-cli/commit/2a597f3ebbf02115f8ad80dbed5d7d740de3ad36)), closes [#118](https://github.com/alrayyes/washy-washy-cli/issues/118)
* bump @washy-washy/core to 1.3.1 (duration field validation) ([#135](https://github.com/alrayyes/washy-washy-cli/issues/135)) ([0b1f067](https://github.com/alrayyes/washy-washy-cli/commit/0b1f067e02845ddc1e18709623ffd5921752f9f8))
* bump @washy-washy/pdf to 1.0.2 (two correctness fixes) ([#115](https://github.com/alrayyes/washy-washy-cli/issues/115)) ([f458914](https://github.com/alrayyes/washy-washy-cli/commit/f4589148a35197c1cc0999fe214ed432ad7f42e3)), closes [#114](https://github.com/alrayyes/washy-washy-cli/issues/114)
* bump @washy-washy/pdf to 1.0.3 (mix matrix contrast) ([#122](https://github.com/alrayyes/washy-washy-cli/issues/122)) ([e64e12a](https://github.com/alrayyes/washy-washy-cli/commit/e64e12a8ce5a8c6f34f1146b2244865d4e2e1ef9)), closes [#120](https://github.com/alrayyes/washy-washy-cli/issues/120)
* bump @washy-washy/pdf to 2.0.1 (breaking: render return shape, non-WinAnsi reporting) ([#131](https://github.com/alrayyes/washy-washy-cli/issues/131)) ([d086379](https://github.com/alrayyes/washy-washy-cli/commit/d086379f2d38442b32f42ac3dbe91656a433fd64)), closes [#128](https://github.com/alrayyes/washy-washy-cli/issues/128)
* bump @washy-washy/pdf to 2.3.5 (near-blank continuation pages) ([#136](https://github.com/alrayyes/washy-washy-cli/issues/136)) ([f72a0e0](https://github.com/alrayyes/washy-washy-cli/commit/f72a0e070f67017599755d095564aed27be1f028))
* **deps:** bump oven/bun from 1.3.14-alpine to 1.4.0-alpine ([dce5bec](https://github.com/alrayyes/washy-washy-cli/commit/dce5beca775ae68211a66340dfdc4b79371f3173))
* migrate-config/new-config now write biome-formatted JSON ([#117](https://github.com/alrayyes/washy-washy-cli/issues/117)) ([b765bc9](https://github.com/alrayyes/washy-washy-cli/commit/b765bc92fe9fe73ea327a3e0be6b4fc1713df036)), closes [#116](https://github.com/alrayyes/washy-washy-cli/issues/116)
* **release:** bootstrap release-please from the migration commit ([#154](https://github.com/alrayyes/washy-washy-cli/issues/154)) ([ee607a6](https://github.com/alrayyes/washy-washy-cli/commit/ee607a6dc2f4d5f8bab33f3d17c0e6043d98ab12))


### Miscellaneous Chores

* drop leftover CSV migration tooling and docs ([#141](https://github.com/alrayyes/washy-washy-cli/issues/141)) ([df27a32](https://github.com/alrayyes/washy-washy-cli/commit/df27a3286313df170912eabddc39b7da3f528db5)), closes [#140](https://github.com/alrayyes/washy-washy-cli/issues/140)

## [2.16.0](https://github.com/alrayyes/washy-washy-cli/compare/v2.15.0...v2.16.0) (2026-08-22)

### Features

* validate-config and new-config commands, config schema autocomplete ([#112](https://github.com/alrayyes/washy-washy-cli/issues/112)) ([5fd7c1d](https://github.com/alrayyes/washy-washy-cli/commit/5fd7c1dc0f5436d271b1cd5ae48dd617dbed6557)), closes [#23](https://github.com/alrayyes/washy-washy-cli/issues/23)

## [2.15.0](https://github.com/alrayyes/washy-washy-cli/compare/v2.14.0...v2.15.0) (2026-08-22)

### Features

* cut the CLI over to the combined machine+chart config ([#106](https://github.com/alrayyes/washy-washy-cli/issues/106)) ([c79b802](https://github.com/alrayyes/washy-washy-cli/commit/c79b8023ec921c32e9061ee853d9d29961e2868f)), closes [#102](https://github.com/alrayyes/washy-washy-cli/issues/102)

## [2.14.0](https://github.com/alrayyes/washy-washy-cli/compare/v2.13.0...v2.14.0) (2026-08-22)

### Features

* add the combined config loader and a migration command ([#105](https://github.com/alrayyes/washy-washy-cli/issues/105)) ([f72d048](https://github.com/alrayyes/washy-washy-cli/commit/f72d048e526591b6f17e7d1640f219353876733d))

## [2.13.0](https://github.com/alrayyes/washy-washy-cli/compare/v2.12.0...v2.13.0) (2026-08-22)

### Features

* **core:** mirror washy-washy-core's combined config module locally ([#104](https://github.com/alrayyes/washy-washy-cli/issues/104)) ([a688ade](https://github.com/alrayyes/washy-washy-cli/commit/a688ade41a3b6733094a6c208d51b83a7b6d33a7)), closes [washy-washy-core#14](https://github.com/alrayyes/washy-washy-core/issues/14) [94/#102](https://github.com/94/washy-washy-cli/issues/102) [#103](https://github.com/alrayyes/washy-washy-cli/issues/103)

## [2.12.0](https://github.com/alrayyes/washy-washy/compare/v2.11.0...v2.12.0) (2026-08-21)

### Features

* **web:** make the edit cards look like the read-only sheet's cards ([#93](https://github.com/alrayyes/washy-washy/issues/93)) ([5ceed9b](https://github.com/alrayyes/washy-washy/commit/5ceed9b1908d274c39bc7894300de98cb3e5d529)), closes [86/#89](https://github.com/86/washy-washy/issues/89)

## [2.11.0](https://github.com/alrayyes/washy-washy/compare/v2.10.0...v2.11.0) (2026-08-21)

### Features

* **web:** use typed inputs on the editable chart, not text everywhere ([#89](https://github.com/alrayyes/washy-washy/issues/89)) ([020fc6b](https://github.com/alrayyes/washy-washy/commit/020fc6bd8b7ceba338162d7a94c27acc3c87beb1))

## [2.10.0](https://github.com/alrayyes/washy-washy/compare/v2.9.0...v2.10.0) (2026-08-21)

### Features

* **web:** make the chart editable on the config page ([#86](https://github.com/alrayyes/washy-washy/issues/86)) ([8b50086](https://github.com/alrayyes/washy-washy/commit/8b500867540e2ae5be9368322d11738e44b902af)), closes [#83](https://github.com/alrayyes/washy-washy/issues/83) [#72](https://github.com/alrayyes/washy-washy/issues/72)

## [2.9.0](https://github.com/alrayyes/washy-washy/compare/v2.8.0...v2.9.0) (2026-08-21)

### Features

* **web:** add a site nav for Home and Config ([#85](https://github.com/alrayyes/washy-washy/issues/85)) ([61137a3](https://github.com/alrayyes/washy-washy/commit/61137a37a8e730c4e52336281f4206a8a2d10b5f))

## [2.8.0](https://github.com/alrayyes/washy-washy/compare/v2.7.0...v2.8.0) (2026-08-21)

### Features

* **web:** shareable URL for the current filter state ([#82](https://github.com/alrayyes/washy-washy/issues/82)) ([2f1cec0](https://github.com/alrayyes/washy-washy/commit/2f1cec0a7ab1723174a7342aeb52a7c257b38f12))

## [2.7.0](https://github.com/alrayyes/washy-washy/compare/v2.6.0...v2.7.0) (2026-08-21)

### Features

* **web:** a read-only page showing the full loaded config ([#81](https://github.com/alrayyes/washy-washy/issues/81)) ([dc4ae3b](https://github.com/alrayyes/washy-washy/commit/dc4ae3bb3a892dfc7a461fb3eb0aeb95dd124c74))

## [2.6.0](https://github.com/alrayyes/washy-washy/compare/v2.5.0...v2.6.0) (2026-08-21)

### Features

* **web:** upload and download a custom chart as JSON ([#62](https://github.com/alrayyes/washy-washy/issues/62)) ([8c2a379](https://github.com/alrayyes/washy-washy/commit/8c2a3799b1fbcac9fae713e2a247d5b1f3217472)), closes [#59](https://github.com/alrayyes/washy-washy/issues/59) [#61](https://github.com/alrayyes/washy-washy/issues/61) [#45](https://github.com/alrayyes/washy-washy/issues/45) [#43](https://github.com/alrayyes/washy-washy/issues/43) [#61](https://github.com/alrayyes/washy-washy/issues/61)

## [2.5.0](https://github.com/alrayyes/washy-washy/compare/v2.4.1...v2.5.0) (2026-08-21)

### Features

* **web:** persist filter and navigation state ([#61](https://github.com/alrayyes/washy-washy/issues/61)) ([3860268](https://github.com/alrayyes/washy-washy/commit/3860268329b00221fa3f0df1cc6459af68df4c40)), closes [#59](https://github.com/alrayyes/washy-washy/issues/59) [#44](https://github.com/alrayyes/washy-washy/issues/44) [#43](https://github.com/alrayyes/washy-washy/issues/43)

## [2.4.1](https://github.com/alrayyes/washy-washy/compare/v2.4.0...v2.4.1) (2026-08-21)

### Performance Improvements

* **web:** code-split the PDF renderer out of the main chunk ([#65](https://github.com/alrayyes/washy-washy/issues/65)) ([f3e2bde](https://github.com/alrayyes/washy-washy/commit/f3e2bde75edf9c56a8d5707b826ffdaec2f3db9c)), closes [#60](https://github.com/alrayyes/washy-washy/issues/60)

## [2.4.0](https://github.com/alrayyes/washy-washy/compare/v2.3.0...v2.4.0) (2026-08-21)

### Features

* **web:** render the six sheets in-browser with filters ([#59](https://github.com/alrayyes/washy-washy/issues/59)) ([2d6ffe6](https://github.com/alrayyes/washy-washy/commit/2d6ffe69c78f6330f8cf925aa7a2fadc9b42138a))

## [2.3.0](https://github.com/alrayyes/washy-washy/compare/v2.2.2...v2.3.0) (2026-08-18)

### Features

* **web:** scaffold apps/web on Astro with Cloudflare Pages deploy ([#49](https://github.com/alrayyes/washy-washy/issues/49)) ([e9882ab](https://github.com/alrayyes/washy-washy/commit/e9882ab929bc5efc60bedbb00c79fb26165ff4cb))

## [2.2.2](https://github.com/alrayyes/washy-washy/compare/v2.2.1...v2.2.2) (2026-08-18)

### Bug Fixes

* **deps:** bump @react-pdf/renderer from 4.6.0 to 4.6.1 ([a1f208d](https://github.com/alrayyes/washy-washy/commit/a1f208d6429991ba2713b5c1c136fa57d050157a))

## [2.2.1](https://github.com/alrayyes/washing-instructions/compare/v2.2.0...v2.2.1) (2026-08-17)

### Bug Fixes

* **deps:** commit-message prefix for the shipped ecosystem(s) ([#35](https://github.com/alrayyes/washing-instructions/issues/35)) ([4a1d3d9](https://github.com/alrayyes/washing-instructions/commit/4a1d3d9c973ef7ec4de902a6aeee8e90240ffa25))

## [2.2.0](https://github.com/alrayyes/washing-instructions/compare/v2.1.0...v2.2.0) (2026-08-16)

### Features

* validate the machine file against its JSON Schema ([#33](https://github.com/alrayyes/washing-instructions/issues/33)) ([f37993f](https://github.com/alrayyes/washing-instructions/commit/f37993f6914282f513daac6328dc798bc8f2071e)), closes [#32](https://github.com/alrayyes/washing-instructions/issues/32)

## [2.1.0](https://github.com/alrayyes/washing-instructions/compare/v2.0.0...v2.1.0) (2026-08-14)

### Features

* shoot a screenshot of every sheet, and catch a stale one ([#30](https://github.com/alrayyes/washing-instructions/issues/30)) ([15766d7](https://github.com/alrayyes/washing-instructions/commit/15766d75d254a05564f49568ad870a4ba0d26c1a)), closes [#29](https://github.com/alrayyes/washing-instructions/issues/29)

## [2.0.0](https://github.com/alrayyes/washing-instructions/compare/v1.2.1...v2.0.0) (2026-08-14)

### ⚠ BREAKING CHANGES

* the instruction CSV gains an `ironing` yes/no column and an
`ironing_notes` column, and `iron_setting` no longer accepts `none`. An existing
chart fails to parse until the ironing column is split in two. Both committed
charts are migrated; the run names the first row that disagrees.

### Features

* make ironing a boolean rather than a sentence to parse ([#28](https://github.com/alrayyes/washing-instructions/issues/28)) ([96a5c25](https://github.com/alrayyes/washing-instructions/commit/96a5c25666cc054dc9bdf239036e2837276d077d))

## [1.2.1](https://github.com/alrayyes/washing-instructions/compare/v1.2.0...v1.2.1) (2026-08-14)

### Bug Fixes

* stop the no-iron card repeating itself down the page ([#27](https://github.com/alrayyes/washing-instructions/issues/27)) ([da99fef](https://github.com/alrayyes/washing-instructions/commit/da99fefe13a107ca301994af04eb87a4afdb42f9))

## [1.2.0](https://github.com/alrayyes/washing-instructions/compare/v1.1.1...v1.2.0) (2026-08-13)

### Features

* add microfibre towels to the chart ([848101a](https://github.com/alrayyes/washing-instructions/commit/848101a55828d8a9ed368168d05621f42147edc4))
* set the reference sheet to fit rather than spill ([37fe04e](https://github.com/alrayyes/washing-instructions/commit/37fe04e71fb86fe67541d1acadadd87b318b65a4))

### Bug Fixes

* **release:** actually set LEFTHOOK=0 on the push ([#17](https://github.com/alrayyes/washing-instructions/issues/17)) ([851aa28](https://github.com/alrayyes/washing-instructions/commit/851aa28b10540055ba51bf30bf212183d7162b7d)), closes [#16](https://github.com/alrayyes/washing-instructions/issues/16)
* **release:** push the changelog with the hooks turned off ([#16](https://github.com/alrayyes/washing-instructions/issues/16)) ([25d91df](https://github.com/alrayyes/washing-instructions/commit/25d91df79103d16f062616c94f5d6e6141c57492)), closes [#12](https://github.com/alrayyes/washing-instructions/issues/12) [#14](https://github.com/alrayyes/washing-instructions/issues/14) [#15](https://github.com/alrayyes/washing-instructions/issues/15)

## [1.1.1](https://github.com/alrayyes/washing-instructions/compare/v1.1.0...v1.1.1) (2026-08-12)

### Bug Fixes

* **release:** write notes that list what landed ([#9](https://github.com/alrayyes/washing-instructions/issues/9)) ([ba7184d](https://github.com/alrayyes/washing-instructions/commit/ba7184d693a8310826bc161e1d9d74c3a09ea293))

## [1.1.0](https://github.com/alrayyes/washing-instructions/compare/v1.0.0...v1.1.0) (2026-08-11)

### Features

* **ci:** publish the container image, and build it before trusting it ([eb961ff](https://github.com/alrayyes/washing-instructions/commit/eb961ff0030dc390f2c6e850edd481d518d8688b))

### Bug Fixes

* **ci:** run the image as the user that owns the mount ([b976e19](https://github.com/alrayyes/washing-instructions/commit/b976e19cb6839b46a868623bc422dd61226e8615))

## 1.0.0 (2026-08-11)

### Features

* describe the appliances and validate the instruction CSV ([22cf6c1](https://github.com/alrayyes/washing-instructions/commit/22cf6c109a9aa33b4cf1e4ca7735d0c9f3109fb7))
* describe the CSV in a schema other tools can read ([2a2ce6e](https://github.com/alrayyes/washing-instructions/commit/2a2ce6eba4f22c2033297c38ac3734c21e1a96c7))
* make the appliances data instead of code ([65f3a00](https://github.com/alrayyes/washing-instructions/commit/65f3a00f8070b25a40675668007142cf22443edd))
* merge cards on the settings rather than on every attribute ([a6d2342](https://github.com/alrayyes/washing-instructions/commit/a6d234216bfe5d6e9acf930c78e75845078fe6f4))
* render the phone and printable PDFs ([c39904b](https://github.com/alrayyes/washing-instructions/commit/c39904bc76f87196ad26873aabd8c48423210315))
* run it in a container ([cc7010c](https://github.com/alrayyes/washing-instructions/commit/cc7010c4a4b3ad245e2ac76a26e6d605a0416ecb)), closes [#10](https://github.com/alrayyes/washing-instructions/issues/10)
* ship a dummy chart and keep your own out of git ([808614a](https://github.com/alrayyes/washing-instructions/commit/808614a1c287f84b45d76f950b954cddbe02c2f2))
* work out which piles can share a drum ([d8ad9be](https://github.com/alrayyes/washing-instructions/commit/d8ad9be0a334b5d31838cb55792b025534f0347a))

### Bug Fixes

* **ci:** install Vale without needing node ([8a1cc18](https://github.com/alrayyes/washing-instructions/commit/8a1cc188ef745e570a08643d513925daa715c641))
* **ci:** let commitlint read the repository it was given ([6f9d42e](https://github.com/alrayyes/washing-instructions/commit/6f9d42efec8480af484e8658985a9bebe5f40f7c))
* **ci:** let vale sync reach GitHub, and pin what it fetches ([4f57746](https://github.com/alrayyes/washing-instructions/commit/4f577461811b09b48b6bb800ae81766888fe1ffb))
* **ci:** make Dependabot's bumps land as Conventional Commits ([c231754](https://github.com/alrayyes/washing-instructions/commit/c2317542a9b7fe0f9eb52704ce6c574f25d6d94d))
* **ci:** release with a token the ruleset lets through ([54a1794](https://github.com/alrayyes/washing-instructions/commit/54a1794ed71906f28fb3e964b39b02d052476d62))
* **ci:** run LTeX on the Java it ships with ([d444d79](https://github.com/alrayyes/washing-instructions/commit/d444d797d10e92586b727d9bbc360b3838f46c58))
* **ci:** run semantic-release on Node, and stop failing without a token ([0dfb127](https://github.com/alrayyes/washing-instructions/commit/0dfb127bc8fc5cd3dafdb5e6308c59bb739d1274))
* **ci:** run Vale on a glibc image ([f72271b](https://github.com/alrayyes/washing-instructions/commit/f72271bf16d7176ca2723e37837e8899cab7f001))
