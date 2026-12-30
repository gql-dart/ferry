# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## 2026-12-30

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.17.0`](#ferry---v0170)

Packages with other changes:

 - [`ferry_cache` - `v0.10.2`](#ferry_cache---v0102)
 - [`ferry_exec` - `v0.8.0`](#ferry_exec---v080)
 - [`ferry_flutter` - `v0.10.0`](#ferry_flutter---v0100)
 - [`ferry_generator` - `v0.14.0`](#ferry_generator---v0140)
 - [`ferry_test_graphql2` - `v0.4.1`](#ferry_test_graphql2---v041)

---

#### `ferry` - `v0.17.0`

 - Graduate package to a stable release. See pre-releases prior to this version for changelog entries.
 - **FIX**(ferry): IsolateClient commands that throw on the isolate complete with the error; they never completed before (#693).
 - **FIX**(ferry): IsolateClient cancels the request on the isolate when the listener cancels before the first response (#694).
 - **FIX**(ferry): IsolateClient.create throws when initClient throws or the isolate exits; it never completed before (#692).
 - **FIX**(ferry): IsolateClient.watchQuery and watchFragment respect the optimistic parameter (#691).
 - **BREAKING** **FIX**(ferry): IsolateClient streams start when listened to, as in Client. A request whose stream is never listened to no longer runs (#690).

#### `ferry_cache` - `v0.10.2`

 - Graduate package to a stable release. See pre-releases prior to this version for changelog entries.

#### `ferry_exec` - `v0.8.0`

 - Graduate package to a stable release. See pre-releases prior to this version for changelog entries.

#### `ferry_flutter` - `v0.10.0`

 - Graduate package to a stable release. See pre-releases prior to this version for changelog entries.
 - Requires `ferry` ^0.17.0 and `ferry_exec` ^0.8.0. Both have breaking changes, see their changelogs.

#### `ferry_generator` - `v0.14.0`

 - Graduate package to a stable release. See pre-releases prior to this version for changelog entries.

#### `ferry_test_graphql2` - `v0.4.1`

 - Graduate package to a stable release. See pre-releases prior to this version for changelog entries.


## 2026-12-27

### Changes

---

Packages with breaking changes:

 - [`ferry_generator2` - `v0.1.0`](#ferry_generator2---v010)

Packages with other changes:

 - There are no other changes in this release.

---

#### `ferry_generator2` - `v0.1.0`

 - **BREAKING** **FIX**(generator2): fix selection merging, variables and name clashes (#687).


## 2026-10-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_hive_ce_store` - `v0.1.0`](#ferry_hive_ce_store---v010)

---

#### `ferry_hive_ce_store` - `v0.1.0`

 - **PERF**(ferry_hive_ce_store): hand box events only to watchers of their key (#679).
 - **FIX**(ferry_hive_ce_store): emit null when a watched key is deleted (#680).


## 2026-10-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_cache` - `v0.10.2-dev.0`](#ferry_cache---v0102-dev0)

---

#### `ferry_cache` - `v0.10.2-dev.0`

 - Republishes 0.10.1-dev.0+1, which sorts below 0.10.1, as a later version. Depends on ferry_exec ^0.8.0-dev.0 and requires Dart 3.6.


## 2026-10-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_flutter` - `v0.9.1-dev.5`](#ferry_flutter---v091-dev5)
 - [`ferry_generator` - `v0.14.0-dev.4`](#ferry_generator---v0140-dev4)
 - [`ferry_generator2` - `v0.1.0-dev.8`](#ferry_generator2---v010-dev8)

---

#### `ferry_flutter` - `v0.9.1-dev.5`

 - **FIX**(generators): support analyzer 14 and build 5 (#681).

#### `ferry_generator` - `v0.14.0-dev.4`

 - **FIX**(generators): support analyzer 14 and build 5 (#681).

#### `ferry_generator2` - `v0.1.0-dev.8`

 - **FIX**(generators): support analyzer 14 and build 5 (#681).


## 2026-07-05

### Changes

---

Packages with breaking changes:

 - [`ferry_generator2` - `v0.1.0-dev.7`](#ferry_generator2---v010-dev7)

Packages with other changes:

 - There are no other changes in this release.

---

#### `ferry_generator2` - `v0.1.0-dev.7`

 - **BREAKING** **FIX**(generator2): improve nullable copyWith ergonomics (#676).


## 2026-07-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator2` - `v0.1.0-dev.6`](#ferry_generator2---v010-dev6)

---

#### `ferry_generator2` - `v0.1.0-dev.6`

 - **FIX**(generator2): validate variables in custom scalar literals (#675).


## 2026-04-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator2` - `v0.1.0-dev.5`](#ferry_generator2---v010-dev5)

---

#### `ferry_generator2` - `v0.1.0-dev.5`

 - **FIX**(generator2): skip root __typename on subscriptions (#669).


## 2026-03-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator2` - `v0.1.0-dev.4`](#ferry_generator2---v010-dev4)

---

#### `ferry_generator2` - `v0.1.0-dev.4`

 - **FIX**(generator2): escape enum value member collisions (#668).


## 2026-03-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator2` - `v0.1.0-dev.3`](#ferry_generator2---v010-dev3)

---

#### `ferry_generator2` - `v0.1.0-dev.3`

 - **FIX**(generator2): dedupe transitive shared fragment imports (#667).


## 2026-03-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator2` - `v0.1.0-dev.2`](#ferry_generator2---v010-dev2)

---

#### `ferry_generator2` - `v0.1.0-dev.2`

 - **FIX**(generator2): default __typename for concrete data classes (#666).


## 2026-03-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator2` - `v0.1.0-dev.1`](#ferry_generator2---v010-dev1)

---

#### `ferry_generator2` - `v0.1.0-dev.1`

 - **FIX**(ferry_generator2): satisfy pub publish validation (#665).
 - **DOCS**(ferry_generator2): add package license (#664).


## 2025-09-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.14.0-dev.2`](#ferry_generator---v0140-dev2)

---

#### `ferry_generator` - `v0.14.0-dev.2`

 - **FIX**(generator): support analyzer v7 APIs (#650).


## 2025-08-24

### Changes

---

Packages with breaking changes:

 - [`ferry_generator` - `v0.14.0-dev.1`](#ferry_generator---v0140-dev1)

Packages with other changes:

 - There are no other changes in this release.

---

#### `ferry_generator` - `v0.14.0-dev.1`

 - **FIX**(ferry_generator): pre-create allocators to ensure consistent imports (#644).
 - **FEAT**(ferry_generator): add option to disable formatting (#640).
 - **BREAKING** **FEAT**(ferry_generator): upgrade to build 3.0.0 and gql_code_builder 0.15.0 (#646).


## 2025-05-03

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.16.2-dev.4`](#ferry---v0162-dev4)
 - [`ferry_exec` - `v0.8.0-dev.0`](#ferry_exec---v080-dev0)
 - [`ferry_generator` - `v0.14.0-dev.0`](#ferry_generator---v0140-dev0)
 - [`ferry_test_graphql2` - `v0.4.1-dev.2`](#ferry_test_graphql2---v041-dev2)

Packages with other changes:

 - [`ferry_flutter` - `v0.9.1-dev.4`](#ferry_flutter---v091-dev4)
 - [`ferry_cache` - `v0.10.1-dev.0+1`](#ferry_cache---v0101-dev01)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.1-dev.4`
 - `ferry_cache` - `v0.10.1-dev.0+1`

---

#### `ferry` - `v0.16.2-dev.4`

 - **BREAKING** **FEAT**(ferry_generator): upgrade to latest gql_code_builder (#637).

#### `ferry_exec` - `v0.8.0-dev.0`

 - **BREAKING** **FEAT**(ferry_generator): upgrade to latest gql_code_builder (#637).

#### `ferry_generator` - `v0.14.0-dev.0`

 - **BREAKING** **FEAT**(ferry_generator): upgrade to latest gql_code_builder (#637).
 - **BREAKING** **FEAT**(ferry_generator): upgrade gql_code_builder to 0.14.0.

#### `ferry_test_graphql2` - `v0.4.1-dev.2`

 - **BREAKING** **FEAT**(ferry_generator): upgrade to latest gql_code_builder (#637).
 - **BREAKING** **FEAT**(ferry_test_external_schema): update for new gql_code_builder version.
 - **BREAKING** **FEAT**(ferry_generator): upgrade gql_code_builder to 0.14.0.


## 2025-05-03

### Changes

---

Packages with breaking changes:

 - [`ferry_test_graphql2` - `v0.4.1-dev.1`](#ferry_test_graphql2---v041-dev1)

Packages with other changes:

 - There are no other changes in this release.

---

#### `ferry_test_graphql2` - `v0.4.1-dev.1`

 - **BREAKING** **FEAT**(ferry_test_external_schema): update for new gql_code_builder version.
 - **BREAKING** **FEAT**(ferry_generator): upgrade gql_code_builder to 0.14.0.

#### `ferry_generator` - `v0.13.0`

 - **BREAKING** **FEAT**(ferry_generator): upgrade gql_code_builder to 0.14.0.


## 2025-03-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.12.1-dev.2`](#ferry_generator---v0121-dev2)

---

#### `ferry_generator` - `v0.12.1-dev.2`

 - **FEAT**(ferry_generator): support analyzer ^7.0.0 (#635).


## 2025-03-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.12.1-dev.1`](#ferry_generator---v0121-dev1)

---

#### `ferry_generator` - `v0.12.1-dev.1`

 - **FEAT**(ferry_generator): allow analyzer 7.3.0 (#634).


## 2025-03-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.16.2-dev.3`](#ferry---v0162-dev3)
 - [`ferry_generator` - `v0.12.1-dev.0`](#ferry_generator---v0121-dev0)
 - [`ferry_test_graphql2` - `v0.4.1-dev.0`](#ferry_test_graphql2---v041-dev0)
 - [`ferry_flutter` - `v0.9.1-dev.3`](#ferry_flutter---v091-dev3)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.1-dev.3`

---

#### `ferry` - `v0.16.2-dev.3`

 - **FEAT**(ferry_generator): move to dart_style 3.0.0 (#632).

#### `ferry_generator` - `v0.12.1-dev.0`

 - **FEAT**(ferry_generator): move to dart_style 3.0.0 (#632).

#### `ferry_test_graphql2` - `v0.4.1-dev.0`

 - **FEAT**(ferry_generator): move to dart_style 3.0.0 (#632).


## 2025-02-14

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.16.2-dev.2`](#ferry---v0162-dev2)

Packages with other changes:

 - [`ferry_flutter` - `v0.9.1-dev.2`](#ferry_flutter---v091-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.1-dev.2`

---

#### `ferry` - `v0.16.2-dev.2`

 - **BREAKING** **FEAT**(ferry): propagate .done from websockets to returned stream. This this disables refetching/paging for subscriptions and thus a breaking change. See #629.


## 2025-02-09

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.16.2-dev.1`](#ferry---v0162-dev1)
 - [`ferry_flutter` - `v0.9.1-dev.1`](#ferry_flutter---v091-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.1-dev.1`

---

#### `ferry` - `v0.16.2-dev.1`

 - **FEAT**(ferry): expose store flush() in isolate client (#628).


## 2025-02-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_hive_ce_store` - `v0.0.2-dev.0`](#ferry_hive_ce_store---v002-dev0)

---

#### `ferry_hive_ce_store` - `v0.0.2-dev.0`

 - **FEAT**(ferry_hive_ce_store): flush.
 - **FEAT**(ferry_hive_ce_store): lints.
 - **FEAT**(ferry_hive_ce_store): inital commit.


## 2025-02-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.16.2-dev.0`](#ferry---v0162-dev0)
 - [`ferry_flutter` - `v0.9.1-dev.0+1`](#ferry_flutter---v091-dev01)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.1-dev.0+1`

---

#### `ferry` - `v0.16.2-dev.0`

 - **FEAT**(ferry): add evict operation to ferry isolate client.


## 2025-02-07

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.16.1`](#ferry---v0161)
 - [`ferry_cache` - `v0.10.1`](#ferry_cache---v0101)
 - [`ferry_flutter` - `v0.9.1`](#ferry_flutter---v091)
 - [`ferry_store` - `v0.6.1`](#ferry_store---v061)

Packages with other changes:

 - [`ferry_hive_store` - `v0.6.0+1`](#ferry_hive_store---v0601)

Packages graduated to a stable release (see pre-releases prior to the stable version for changelog entries):

 - `ferry` - `v0.16.1`
 - `ferry_cache` - `v0.10.1`
 - `ferry_flutter` - `v0.9.1`
 - `ferry_hive_store` - `v0.6.0+1`
 - `ferry_store` - `v0.6.1`

---

#### `ferry` - `v0.16.1`

#### `ferry_cache` - `v0.10.1`

#### `ferry_flutter` - `v0.9.1`

#### `ferry_store` - `v0.6.1`

#### `ferry_hive_store` - `v0.6.0+1`


## 2025-02-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_store` - `v0.6.1-dev.0`](#ferry_store---v061-dev0)
 - [`ferry_cache` - `v0.10.1-dev.1`](#ferry_cache---v0101-dev1)
 - [`ferry_hive_store` - `v0.6.0-dev.0+1`](#ferry_hive_store---v060-dev01)
 - [`ferry` - `v0.16.1-dev.2`](#ferry---v0161-dev2)
 - [`ferry_flutter` - `v0.9.1-dev.2`](#ferry_flutter---v091-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.10.1-dev.1`
 - `ferry_hive_store` - `v0.6.0-dev.0+1`
 - `ferry` - `v0.16.1-dev.2`
 - `ferry_flutter` - `v0.9.1-dev.2`

---

#### `ferry_store` - `v0.6.1-dev.0`

 - **FEAT**(ferry_store): add flush method to allow persistent stores to write pending data to disk.


## 2025-01-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.16.1-dev.1`](#ferry---v0161-dev1)
 - [`ferry_flutter` - `v0.9.1-dev.1`](#ferry_flutter---v091-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.1-dev.1`

---

#### `ferry` - `v0.16.1-dev.1`

 - **FEAT**(ferry): add evict operation to ferry isolate client.


## 2025-01-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_cache` - `v0.10.1-dev.0`](#ferry_cache---v0101-dev0)
 - [`ferry` - `v0.16.1-dev.0+3`](#ferry---v0161-dev03)
 - [`ferry_flutter` - `v0.9.1-dev.0+2`](#ferry_flutter---v091-dev02)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.16.1-dev.0+3`
 - `ferry_flutter` - `v0.9.1-dev.0+2`

---

#### `ferry_cache` - `v0.10.1-dev.0`

 - **FEAT**(ferr_cache): add evict operation.


## 2025-01-06

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.16.1+2`](#ferry---v01612)
 - [`ferry_flutter` - `v0.9.1+1`](#ferry_flutter---v0911)

Packages with other changes:

 - [`ferry_exec` - `v0.7.0`](#ferry_exec---v070)
 - [`ferry_generator` - `v0.12.0+2`](#ferry_generator---v01202)
 - [`ferry_test_graphql2` - `v0.4.0`](#ferry_test_graphql2---v040)
 - [`ferry_cache` - `v0.10.0+1`](#ferry_cache---v01001)

Packages graduated to a stable release (see pre-releases prior to the stable version for changelog entries):

 - `ferry` - `v0.16.1+2`
 - `ferry_exec` - `v0.7.0`
 - `ferry_flutter` - `v0.9.1+1`
 - `ferry_generator` - `v0.12.0+2`
 - `ferry_test_graphql2` - `v0.4.0`

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.10.0+1`

---

#### `ferry` - `v0.16.1+2`

#### `ferry_flutter` - `v0.9.1+1`

#### `ferry_exec` - `v0.7.0`

#### `ferry_generator` - `v0.12.0+2`

#### `ferry_test_graphql2` - `v0.4.0`


## 2025-01-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_cache` - `v0.10.0`](#ferry_cache---v0100)
 - [`ferry` - `v0.16.1-dev.1`](#ferry---v0161-dev1)
 - [`ferry_flutter` - `v0.9.1-dev.1`](#ferry_flutter---v091-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.16.1-dev.1`
 - `ferry_flutter` - `v0.9.1-dev.1`

---

#### `ferry_cache` - `v0.10.0`


## 2025-01-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_cache` - `v0.9.0+2`](#ferry_cache---v0902)
 - [`ferry` - `v0.16.1-dev.1`](#ferry---v0161-dev1)
 - [`ferry_flutter` - `v0.9.1-dev.1`](#ferry_flutter---v091-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.16.1-dev.1`
 - `ferry_flutter` - `v0.9.1-dev.1`

---

#### `ferry_cache` - `v0.9.0+2`

 - Update a dependency to the latest release.


## 2025-01-06

### Changes

---

Packages with breaking changes:

 - [`ferry_cache` - `v0.10.0-dev.0`](#ferry_cache---v0100-dev0)
 - [`ferry_exec` - `v0.7.0-dev.0`](#ferry_exec---v070-dev0)
 - [`ferry_test_graphql2` - `v0.4.0-dev.0`](#ferry_test_graphql2---v040-dev0)

Packages with other changes:

 - [`ferry` - `v0.16.1-dev.0+2`](#ferry---v0161-dev02)
 - [`ferry_flutter` - `v0.9.1-dev.0+1`](#ferry_flutter---v091-dev01)
 - [`ferry_generator` - `v0.12.0-dev.0+2`](#ferry_generator---v0120-dev02)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.16.1-dev.0+2`
 - `ferry_flutter` - `v0.9.1-dev.0+1`
 - `ferry_generator` - `v0.12.0-dev.0+2`

---

#### `ferry_cache` - `v0.10.0-dev.0`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).
 - **BREAKING** **CHORE**(deps): upgrade rxdart to v0.28.0 (#612).

#### `ferry_exec` - `v0.7.0-dev.0`

 - **DOCS**(ferry_exec): fix typo.
 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_test_graphql2` - `v0.4.0-dev.0`

 - **FEAT**(ferry_generator): Passing through builder options to schema builder (#585).
 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).
 - **BREAKING** **CHORE**(deps): upgrade rxdart to v0.28.0 (#612).


## 2025-01-06

### Changes

---

Packages with breaking changes:

 - [`ferry_exec` - `v0.6.1`](#ferry_exec---v061)
 - [`ferry_flutter` - `v0.9.1`](#ferry_flutter---v091)

Packages with other changes:

 - [`ferry_cache` - `v0.9.0`](#ferry_cache---v090)
 - [`ferry_generator` - `v0.12.0+1`](#ferry_generator---v01201)
 - [`ferry_hive_store` - `v0.6.0`](#ferry_hive_store---v060)
 - [`ferry_store` - `v0.6.0`](#ferry_store---v060)
 - [`ferry_test_graphql2` - `v0.3.0`](#ferry_test_graphql2---v030)
 - [`normalize` - `v0.10.0`](#normalize---v0100)
 - [`ferry` - `v0.16.1+1`](#ferry---v01611)

Packages graduated to a stable release (see pre-releases prior to the stable version for changelog entries):

 - `ferry_cache` - `v0.9.0`
 - `ferry_exec` - `v0.6.1`
 - `ferry_flutter` - `v0.9.1`
 - `ferry_generator` - `v0.12.0+1`
 - `ferry_hive_store` - `v0.6.0`
 - `ferry_store` - `v0.6.0`
 - `ferry_test_graphql2` - `v0.3.0`
 - `normalize` - `v0.10.0`

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.16.1+1`

---

#### `ferry_exec` - `v0.6.1`

#### `ferry_flutter` - `v0.9.1`

#### `ferry_cache` - `v0.9.0`

#### `ferry_generator` - `v0.12.0+1`

#### `ferry_hive_store` - `v0.6.0`

#### `ferry_store` - `v0.6.0`

#### `ferry_test_graphql2` - `v0.3.0`

#### `normalize` - `v0.10.0`


## 2025-01-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.16.1`](#ferry---v0161)
 - [`ferry_flutter` - `v0.9.1-dev.2`](#ferry_flutter---v091-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.1-dev.2`

---

#### `ferry` - `v0.16.1`

 - Bump "ferry" to `0.16.1`.


## 2024-10-23

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.16.0-dev.5`](#ferry---v0160-dev5)
 - [`ferry_generator` - `v0.12.0-dev.0+1`](#ferry_generator---v0120-dev01)
 - [`normalize` - `v0.10.0-dev.1`](#normalize---v0100-dev1)
 - [`ferry_flutter` - `v0.9.1-dev.1`](#ferry_flutter---v091-dev1)
 - [`ferry_cache` - `v0.9.0-dev.4`](#ferry_cache---v090-dev4)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.1-dev.1`
 - `ferry_cache` - `v0.9.0-dev.4`

---

#### `ferry` - `v0.16.0-dev.5`

 - **REFACTOR**(ferry): Use const to list.

#### `ferry_generator` - `v0.12.0-dev.0+1`

 - **REFACTOR**(ferry_generator): Add const constructor to AddTypenameField.

#### `normalize` - `v0.10.0-dev.1`

 - **REFACTOR**(normalize): Add const constructor to visitors.


## 2024-09-26

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.16.0-dev.4`](#ferry---v0160-dev4)
 - [`ferry_cache` - `v0.9.0-dev.3`](#ferry_cache---v090-dev3)
 - [`ferry_hive_store` - `v0.6.0-dev.1`](#ferry_hive_store---v060-dev1)
 - [`ferry_store` - `v0.6.0-dev.1`](#ferry_store---v060-dev1)
 - [`ferry_test_graphql2` - `v0.3.0-dev.4`](#ferry_test_graphql2---v030-dev4)
 - [`normalize` - `v0.10.0-dev.0`](#normalize---v0100-dev0)

Packages with other changes:

 - [`ferry_flutter` - `v0.9.1-dev.0+1`](#ferry_flutter---v091-dev01)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.1-dev.0+1`

---

#### `ferry` - `v0.16.0-dev.4`

 - **BREAKING** **CHORE**(deps): upgrade rxdart to v0.28.0 (#612).

#### `ferry_cache` - `v0.9.0-dev.3`

 - **BREAKING** **CHORE**(deps): upgrade rxdart to v0.28.0 (#612).

#### `ferry_hive_store` - `v0.6.0-dev.1`

 - **BREAKING** **CHORE**(deps): upgrade rxdart to v0.28.0 (#612).

#### `ferry_store` - `v0.6.0-dev.1`

 - **BREAKING** **CHORE**(deps): upgrade rxdart to v0.28.0 (#612).

#### `ferry_test_graphql2` - `v0.3.0-dev.4`

 - **BREAKING** **CHORE**(deps): upgrade rxdart to v0.28.0 (#612).

#### `normalize` - `v0.10.0-dev.0`

 - **BREAKING** **CHORE**(deps): upgrade rxdart to v0.28.0 (#612).


## 2024-08-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.12.0`](#ferry_generator---v0120)

---

#### `ferry_generator` - `v0.12.0`

 - **FEAT**(ferry_generator): external schema import (#606).


## 2024-05-20

### Changes

---

Packages with breaking changes:

 - [`ferry_flutter` - `v0.9.1`](#ferry_flutter---v091)

Packages with other changes:

 - There are no other changes in this release.

---

#### `ferry_flutter` - `v0.9.1`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).


## 2024-05-20

### Changes

---

Packages with breaking changes:

 - [`ferry_flutter` - `v0.9.1`](#ferry_flutter---v091)

Packages with other changes:

 - There are no other changes in this release.

---

#### `ferry_flutter` - `v0.9.1`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).


## 2024-05-20

### Changes

---

Packages with breaking changes:

 - [`ferry_flutter` - `v0.9.0-dev.6`](#ferry_flutter---v090-dev6)

Packages with other changes:

 - [`ferry_generator` - `v0.12.0-dev.1`](#ferry_generator---v0120-dev1)

---

#### `ferry_flutter` - `v0.9.0-dev.6`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_generator` - `v0.12.0-dev.1`

 - **DOCS**(ferry_generator): add docs for new dependency.


## 2024-05-20

### Changes

---

Packages with breaking changes:

 - [`ferry_flutter` - `v0.9.0-dev.5`](#ferry_flutter---v090-dev5)
 - [`ferry_generator` - `v0.12.0-dev.0`](#ferry_generator---v0120-dev0)

Packages with other changes:

 - There are no other changes in this release.

---

#### `ferry_flutter` - `v0.9.0-dev.5`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_generator` - `v0.12.0-dev.0`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).
 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator.


## 2024-05-20

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.11.0`](#ferry_generator---v0110)

---

#### `ferry_generator` - `v0.11.0`

 - n


## 2024-05-20

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.16.0-dev.3`](#ferry---v0160-dev3)
 - [`ferry_cache` - `v0.9.0-dev.2`](#ferry_cache---v090-dev2)
 - [`ferry_exec` - `v0.6.1-dev.1`](#ferry_exec---v061-dev1)
 - [`ferry_flutter` - `v0.9.0-dev.4`](#ferry_flutter---v090-dev4)
 - [`ferry_generator` - `v0.10.0-dev.3`](#ferry_generator---v0100-dev3)
 - [`ferry_hive_store` - `v0.6.0-dev.0`](#ferry_hive_store---v060-dev0)
 - [`ferry_store` - `v0.6.0-dev.0`](#ferry_store---v060-dev0)
 - [`ferry_test_graphql2` - `v0.3.0-dev.3`](#ferry_test_graphql2---v030-dev3)

Packages with other changes:

 - There are no other changes in this release.

---

#### `ferry` - `v0.16.0-dev.3`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_cache` - `v0.9.0-dev.2`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_exec` - `v0.6.1-dev.1`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_flutter` - `v0.9.0-dev.4`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_generator` - `v0.10.0-dev.3`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_hive_store` - `v0.6.0-dev.0`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_store` - `v0.6.0-dev.0`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).

#### `ferry_test_graphql2` - `v0.3.0-dev.3`

 - **BREAKING** **FEAT**(ferry_generator): update to gql_code_builders 0.12.0. this extracted the common serializers to a separate package. clients need to add gql_code_builder_serializers to their dependencies if they use ferry_generator. (#601).


## 2024-04-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.16.0-dev.2`](#ferry---v0160-dev2)
 - [`ferry_flutter` - `v0.9.0-dev.3`](#ferry_flutter---v090-dev3)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.3`

---

#### `ferry` - `v0.16.0-dev.2`

 - **FEAT**(ferry): make commandSendPort public so it can be shared between isolates (#587).


## 2024-03-11

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.10.0-dev.2`](#ferry_generator---v0100-dev2)
 - [`ferry_test_graphql2` - `v0.3.0-dev.2`](#ferry_test_graphql2---v030-dev2)

---

#### `ferry_generator` - `v0.10.0-dev.2`

 - **FEAT**(ferry_generator): Passing through builder options to schema builder (#585).

#### `ferry_test_graphql2` - `v0.3.0-dev.2`

 - **FEAT**(ferry_generator): Passing through builder options to schema builder (#585).


## 2024-02-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_exec` - `v0.6.1-dev.0+1`](#ferry_exec---v061-dev01)
 - [`ferry_cache` - `v0.9.0-dev.1`](#ferry_cache---v090-dev1)
 - [`ferry_generator` - `v0.10.0-dev.1`](#ferry_generator---v0100-dev1)
 - [`ferry_test_graphql2` - `v0.3.0-dev.1`](#ferry_test_graphql2---v030-dev1)
 - [`ferry` - `v0.16.0-dev.1`](#ferry---v0160-dev1)
 - [`ferry_flutter` - `v0.9.0-dev.2`](#ferry_flutter---v090-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.9.0-dev.1`
 - `ferry_generator` - `v0.10.0-dev.1`
 - `ferry_test_graphql2` - `v0.3.0-dev.1`
 - `ferry` - `v0.16.0-dev.1`
 - `ferry_flutter` - `v0.9.0-dev.2`

---

#### `ferry_exec` - `v0.6.1-dev.0+1`

 - **DOCS**(ferry_exec): fix typo.


## 2024-02-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_exec` - `v0.6.1`](#ferry_exec---v061)
 - [`ferry_flutter` - `v0.9.0-dev.2`](#ferry_flutter---v090-dev2)
 - [`ferry` - `v0.16.0-dev.1`](#ferry---v0160-dev1)
 - [`ferry_cache` - `v0.9.0-dev.1`](#ferry_cache---v090-dev1)
 - [`ferry_generator` - `v0.10.0-dev.1`](#ferry_generator---v0100-dev1)
 - [`ferry_test_graphql2` - `v0.3.0-dev.1`](#ferry_test_graphql2---v030-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.2`
 - `ferry` - `v0.16.0-dev.1`
 - `ferry_cache` - `v0.9.0-dev.1`
 - `ferry_generator` - `v0.10.0-dev.1`
 - `ferry_test_graphql2` - `v0.3.0-dev.1`

---

#### `ferry_exec` - `v0.6.1`

 - n


## 2024-02-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_exec` - `v0.6.0-dev.0+1`](#ferry_exec---v060-dev01)
 - [`ferry_cache` - `v0.9.0-dev.0+2`](#ferry_cache---v090-dev02)
 - [`ferry_generator` - `v0.10.0-dev.0+1`](#ferry_generator---v0100-dev01)
 - [`ferry_test_graphql2` - `v0.3.0-dev.0+1`](#ferry_test_graphql2---v030-dev01)
 - [`ferry` - `v0.16.0-dev.0+2`](#ferry---v0160-dev02)
 - [`ferry_flutter` - `v0.9.0-dev.1`](#ferry_flutter---v090-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.9.0-dev.0+2`
 - `ferry_generator` - `v0.10.0-dev.0+1`
 - `ferry_test_graphql2` - `v0.3.0-dev.0+1`
 - `ferry` - `v0.16.0-dev.0+2`
 - `ferry_flutter` - `v0.9.0-dev.1`

---

#### `ferry_exec` - `v0.6.0-dev.0+1`

 - **FIX**(ferry_exec): pass context for JsonOperationRequests (#580).


## 2024-02-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_flutter` - `v0.9.0-dev.0+1`](#ferry_flutter---v090-dev01)

---

#### `ferry_flutter` - `v0.9.0-dev.0+1`

 - **DOCS**: add topics (#548).


## 2024-02-03

### Changes

---

Packages with breaking changes:

 - [`ferry_hive_store` - `v0.5.2`](#ferry_hive_store---v052)
 - [`ferry_store` - `v0.5.3+1`](#ferry_store---v0531)
 - [`normalize` - `v0.9.1`](#normalize---v091)

Packages with other changes:

 - [`ferry_flutter` - `v0.9.0`](#ferry_flutter---v090)
 - [`ferry_cache` - `v0.9.0+1`](#ferry_cache---v0901)
 - [`ferry` - `v0.16.0+1`](#ferry---v01601)

Packages graduated to a stable release (see pre-releases prior to the stable version for changelog entries):

 - `ferry_flutter` - `v0.9.0`
 - `ferry_hive_store` - `v0.5.2`
 - `ferry_store` - `v0.5.3+1`
 - `normalize` - `v0.9.1`

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.9.0+1`
 - `ferry` - `v0.16.0+1`

---

#### `ferry_hive_store` - `v0.5.2`

#### `ferry_store` - `v0.5.3+1`

#### `normalize` - `v0.9.1`

#### `ferry_flutter` - `v0.9.0`


## 2024-02-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_cache` - `v0.9.0`](#ferry_cache---v090)
 - [`ferry` - `v0.16.0+1`](#ferry---v01601)
 - [`ferry_flutter` - `v0.9.0-dev.9`](#ferry_flutter---v090-dev9)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.16.0+1`
 - `ferry_flutter` - `v0.9.0-dev.9`

---

#### `ferry_cache` - `v0.9.0`


## 2024-02-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_test_graphql2` - `v0.3.0`](#ferry_test_graphql2---v030)

---

#### `ferry_test_graphql2` - `v0.3.0`

 - update generated code


## 2024-02-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.16.0`](#ferry---v0160)
 - [`ferry_flutter` - `v0.9.0-dev.9`](#ferry_flutter---v090-dev9)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.9`

---

#### `ferry` - `v0.16.0`


## 2024-02-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.10.0`](#ferry_generator---v0100)

---

#### `ferry_generator` - `v0.10.0`


## 2024-02-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_exec` - `v0.6.0`](#ferry_exec---v060)
 - [`ferry_flutter` - `v0.9.0-dev.9`](#ferry_flutter---v090-dev9)
 - [`ferry_cache` - `v0.8.0-dev.3`](#ferry_cache---v080-dev3)
 - [`ferry` - `v0.15.0-dev.9`](#ferry---v0150-dev9)
 - [`ferry_test_graphql2` - `v0.2.4-dev.6`](#ferry_test_graphql2---v024-dev6)
 - [`ferry_generator` - `v0.9.1-dev.3`](#ferry_generator---v091-dev3)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.9`
 - `ferry_cache` - `v0.8.0-dev.3`
 - `ferry` - `v0.15.0-dev.9`
 - `ferry_test_graphql2` - `v0.2.4-dev.6`
 - `ferry_generator` - `v0.9.1-dev.3`

---

#### `ferry_exec` - `v0.6.0`

 - - **FEAT**: pass context to gql links.


## 2024-02-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.15.0-dev.8`](#ferry---v0150-dev8)
 - [`ferry_exec` - `v0.5.0-dev.1`](#ferry_exec---v050-dev1)
 - [`ferry_generator` - `v0.9.1-dev.2`](#ferry_generator---v091-dev2)
 - [`ferry_test_graphql2` - `v0.2.4-dev.5`](#ferry_test_graphql2---v024-dev5)
 - [`ferry_flutter` - `v0.9.0-dev.8`](#ferry_flutter---v090-dev8)
 - [`ferry_cache` - `v0.8.0-dev.2`](#ferry_cache---v080-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.8`
 - `ferry_cache` - `v0.8.0-dev.2`

---

#### `ferry` - `v0.15.0-dev.8`

 - **FEAT**: pass context to gql links.

#### `ferry_exec` - `v0.5.0-dev.1`

 - **FEAT**: pass context to gql links.

#### `ferry_generator` - `v0.9.1-dev.2`

 - **FEAT**: pass context to gql links.

#### `ferry_test_graphql2` - `v0.2.4-dev.5`

 - **FEAT**: update generated code.


## 2024-01-16

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.9.1-dev.1`](#ferry_generator---v091-dev1)
 - [`ferry_test_graphql2` - `v0.2.4-dev.4`](#ferry_test_graphql2---v024-dev4)

---

#### `ferry_generator` - `v0.9.1-dev.1`

 - **FEAT**(vars-builder-generator): Adding documentation for new codegen options.

#### `ferry_test_graphql2` - `v0.2.4-dev.4`

 - **FEAT**(vars-builder-generator): Adding gql_code_builder vars builder dep.


## 2024-01-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`normalize` - `v0.9.1-dev.0`](#normalize---v091-dev0)
 - [`ferry_cache` - `v0.8.0-dev.2`](#ferry_cache---v080-dev2)
 - [`ferry` - `v0.15.0-dev.8`](#ferry---v0150-dev8)
 - [`ferry_flutter` - `v0.9.0-dev.8`](#ferry_flutter---v090-dev8)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.8.0-dev.2`
 - `ferry` - `v0.15.0-dev.8`
 - `ferry_flutter` - `v0.9.0-dev.8`

---

#### `normalize` - `v0.9.1-dev.0`

 - Bump "normalize" to `0.9.1-dev.0`.


## 2024-01-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.9.1-dev.0`](#ferry_generator---v091-dev0)

---

#### `ferry_generator` - `v0.9.1-dev.0`

 - Bump "ferry_generator" to `0.9.1-dev.0`.


## 2024-01-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`normalize` - `v0.9.1`](#normalize---v091)
 - [`ferry_cache` - `v0.8.0-dev.2`](#ferry_cache---v080-dev2)
 - [`ferry` - `v0.15.0-dev.8`](#ferry---v0150-dev8)
 - [`ferry_flutter` - `v0.9.0-dev.8`](#ferry_flutter---v090-dev8)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.8.0-dev.2`
 - `ferry` - `v0.15.0-dev.8`
 - `ferry_flutter` - `v0.9.0-dev.8`

---

#### `normalize` - `v0.9.1`


## 2024-01-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.9.1`](#ferry_generator---v091)

---

#### `ferry_generator` - `v0.9.1`

 - Bump "ferry_generator" to `0.9.1`.


## 2024-01-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.9.0-dev.2`](#ferry_generator---v090-dev2)

---

#### `ferry_generator` - `v0.9.0-dev.2`

 - **FEAT**(ferry_generator): allow analyzer 6.0.


## 2023-11-19

### Changes

---

Packages with breaking changes:

 - [`ferry_generator` - `v0.9.0-dev.1`](#ferry_generator---v090-dev1)
 - [`ferry_test_graphql2` - `v0.2.4-dev.3`](#ferry_test_graphql2---v024-dev3)

Packages with other changes:

 - [`ferry` - `v0.15.0-dev.7`](#ferry---v0150-dev7)
 - [`ferry_flutter` - `v0.9.0-dev.7`](#ferry_flutter---v090-dev7)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.7`

---

#### `ferry_generator` - `v0.9.0-dev.1`

 - **BREAKING** **FEAT**(ferry_generator): make dataToJson() method type safe by using the generic data type instead of dynamic.

#### `ferry_test_graphql2` - `v0.2.4-dev.3`

 - **BREAKING** **FEAT**(ferry_generator): make dataToJson() method type safe by using the generic data type instead of dynamic.

#### `ferry` - `v0.15.0-dev.7`

 - **DOCS**: add topics (#548).


## 2023-11-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.15.0-dev.6`](#ferry---v0150-dev6)
 - [`ferry_flutter` - `v0.9.0-dev.6`](#ferry_flutter---v090-dev6)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.6`

---

#### `ferry` - `v0.15.0-dev.6`

 - **FIX**(ferry): Fix problem with operationRequest generated on initial request being included in response each time. (#545).
 - **DOCS**: add topics (#548).


## 2023-11-12

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.15.0-dev.5`](#ferry---v0150-dev5)

Packages with other changes:

 - [`ferry_flutter` - `v0.9.0-dev.5`](#ferry_flutter---v090-dev5)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.5`

---

#### `ferry` - `v0.15.0-dev.5`

 - **FIX**(ferry): Fix problem with operationRequest generated on initial request being included in response each time. (#545).
 - **DOCS**: add topics (#548).
 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).


## 2023-11-12

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.15.0-dev.4`](#ferry---v0150-dev4)

Packages with other changes:

 - [`ferry_hive_store` - `v0.5.2-dev.1`](#ferry_hive_store---v052-dev1)
 - [`ferry_flutter` - `v0.9.0-dev.4`](#ferry_flutter---v090-dev4)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.4`

---

#### `ferry` - `v0.15.0-dev.4`

 - **FIX**(ferry): Fix problem with operationRequest generated on initial request being included in response each time. (#545).
 - **DOCS**: add topics (#548).
 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_hive_store` - `v0.5.2-dev.1`

 - **DOCS**: add topics (#548).


## 2023-11-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.9.0`](#ferry_generator---v090)

---

#### `ferry_generator` - `v0.9.0`


## 2023-11-12

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.15.0-dev.3`](#ferry---v0150-dev3)

Packages with other changes:

 - [`ferry_generator` - `v0.8.2-dev.3`](#ferry_generator---v082-dev3)
 - [`ferry_flutter` - `v0.9.0-dev.3`](#ferry_flutter---v090-dev3)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.3`

---

#### `ferry` - `v0.15.0-dev.3`

 - **FIX**(ferry): Fix problem with operationRequest generated on initial request being included in response each time. (#545).
 - **DOCS**: add topics (#548).
 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_generator` - `v0.8.2-dev.3`

 - **FEAT**(ferry_generator): support adding  in the config of build.yaml in your graphql_builder in order to wrap nullable fields into a Value type in order to distinguish between absent and null values in inputs (#549).
 - **DOCS**(ferry_generator): fix CHANGELOG (#550).
 - **DOCS**: add topics (#548).


## 2023-11-12

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.15.0-dev.2`](#ferry---v0150-dev2)
 - [`ferry_generator` - `v0.8.2-dev.2`](#ferry_generator---v082-dev2)

Packages with other changes:

 - [`ferry_hive_store` - `v0.5.1-dev.2`](#ferry_hive_store---v051-dev2)
 - [`ferry_test_graphql2` - `v0.2.4-dev.2`](#ferry_test_graphql2---v024-dev2)
 - [`ferry_flutter` - `v0.9.0-dev.2`](#ferry_flutter---v090-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.9.0-dev.2`

---

#### `ferry` - `v0.15.0-dev.2`

 - **FIX**(ferry): Fix problem with operationRequest generated on initial request being included in response each time. (#545).
 - **DOCS**: add topics (#548).
 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_generator` - `v0.8.2-dev.2`

 - **FEAT**(ferry_generator): support adding  in the config of build.yaml in your graphql_builder in order to wrap nullable fields into a Value type in order to distinguish between absent and null values in inputs (#549).
 - **DOCS**(ferry_generator): fix CHANGELOG (#550).
 - **DOCS**: add topics (#548).
 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_hive_store` - `v0.5.1-dev.2`

 - **DOCS**: add topics (#548).

#### `ferry_test_graphql2` - `v0.2.4-dev.2`

 - **FEAT**(ferry_generator): support adding  in the config of build.yaml in your graphql_builder in order to wrap nullable fields into a Value type in order to distinguish between absent and null values in inputs (#549).


## 2023-11-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_cache` - `v0.8.0-dev.1`](#ferry_cache---v080-dev1)
 - [`ferry_generator` - `v0.8.2-dev.1`](#ferry_generator---v082-dev1)
 - [`ferry_hive_store` - `v0.5.1-dev.1`](#ferry_hive_store---v051-dev1)
 - [`ferry_test_graphql2` - `v0.2.4-dev.1`](#ferry_test_graphql2---v024-dev1)
 - [`ferry` - `v0.15.0-dev.1`](#ferry---v0150-dev1)
 - [`ferry_flutter` - `v0.9.0-dev.1`](#ferry_flutter---v090-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.15.0-dev.1`
 - `ferry_flutter` - `v0.9.0-dev.1`

---

#### `ferry_cache` - `v0.8.0-dev.1`

 - **FEAT**(ferry_generator): support adding  in the config of build.yaml in your graphql_builder in order to wrap nullable fields into a Value type in order to distinguish between absent and null values in inputs (#549).

#### `ferry_generator` - `v0.8.2-dev.1`

 - **FEAT**(ferry_generator): support adding  in the config of build.yaml in your graphql_builder in order to wrap nullable fields into a Value type in order to distinguish between absent and null values in inputs (#549).

#### `ferry_hive_store` - `v0.5.1-dev.1`

 - **DOCS**: add topics (#548).

#### `ferry_test_graphql2` - `v0.2.4-dev.1`

 - **FEAT**(ferry_generator): support adding  in the config of build.yaml in your graphql_builder in order to wrap nullable fields into a Value type in order to distinguish between absent and null values in inputs (#549).


## 2023-11-11

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.15.0-dev.0+2`](#ferry---v0150-dev02)
 - [`ferry_cache` - `v0.8.0-dev.0+1`](#ferry_cache---v080-dev01)
 - [`ferry_exec` - `v0.5.0-dev.0+1`](#ferry_exec---v050-dev01)
 - [`ferry_flutter` - `v0.9.0-dev.0+1`](#ferry_flutter---v090-dev01)
 - [`ferry_generator` - `v0.8.2-dev.0+1`](#ferry_generator---v082-dev01)
 - [`ferry_hive_store` - `v0.5.1-dev.0+1`](#ferry_hive_store---v051-dev01)
 - [`ferry_store` - `v0.5.3-dev.0+1`](#ferry_store---v053-dev01)
 - [`normalize` - `v0.9.0-dev.0+1`](#normalize---v090-dev01)
 - [`ferry_test_graphql2` - `v0.2.4-dev.0+1`](#ferry_test_graphql2---v024-dev01)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_test_graphql2` - `v0.2.4-dev.0+1`

---

#### `ferry` - `v0.15.0-dev.0+2`

 - **DOCS**: add topics (#548).

#### `ferry_cache` - `v0.8.0-dev.0+1`

 - **DOCS**: add topics (#548).

#### `ferry_exec` - `v0.5.0-dev.0+1`

 - **DOCS**: add topics (#548).

#### `ferry_flutter` - `v0.9.0-dev.0+1`

 - **DOCS**: add topics (#548).

#### `ferry_generator` - `v0.8.2-dev.0+1`

 - **DOCS**: add topics (#548).

#### `ferry_hive_store` - `v0.5.1-dev.0+1`

 - **DOCS**: add topics (#548).

#### `ferry_store` - `v0.5.3-dev.0+1`

 - **DOCS**: add topics (#548).

#### `normalize` - `v0.9.0-dev.0+1`

 - **DOCS**: add topics (#548).


## 2023-11-11

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.15.0+1`](#ferry---v01501)
 - [`ferry_cache` - `v0.8.0`](#ferry_cache---v080)
 - [`ferry_flutter` - `v0.9.0`](#ferry_flutter---v090)

Packages graduated to a stable release (see pre-releases prior to the stable version for changelog entries):

 - `ferry` - `v0.15.0+1`
 - `ferry_cache` - `v0.8.0`
 - `ferry_flutter` - `v0.9.0`

---

#### `ferry` - `v0.15.0+1`

#### `ferry_cache` - `v0.8.0`

#### `ferry_flutter` - `v0.9.0`


## 2023-11-11

### Changes

---

Packages with breaking changes:

 - [`ferry_cache` - `v0.8.0-dev.0`](#ferry_cache---v080-dev0)
 - [`ferry_flutter` - `v0.9.0-dev.0`](#ferry_flutter---v090-dev0)

Packages with other changes:

 - [`ferry` - `v0.15.0-dev.0+1`](#ferry---v0150-dev01)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.15.0-dev.0+1`

---

#### `ferry_cache` - `v0.8.0-dev.0`

 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FEAT**(ferry_generator): add option to reuse data classes for fragments with a single inline fragment  spread as selection (#530).
 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_flutter` - `v0.9.0-dev.0`

 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).


## 2023-11-11

### Changes

---

Packages with breaking changes:

 - [`ferry_cache` - `v0.7.1`](#ferry_cache---v071)
 - [`ferry_flutter` - `v0.8.1`](#ferry_flutter---v081)
 - [`ferry_generator` - `v0.8.2`](#ferry_generator---v082)
 - [`ferry_test_graphql2` - `v0.2.4`](#ferry_test_graphql2---v024)

Packages with other changes:

 - [`ferry` - `v0.15.0`](#ferry---v0150)
 - [`ferry_exec` - `v0.5.0`](#ferry_exec---v050)
 - [`normalize` - `v0.9.0`](#normalize---v090)

Packages graduated to a stable release (see pre-releases prior to the stable version for changelog entries):

 - `ferry` - `v0.15.0`
 - `ferry_cache` - `v0.7.1`
 - `ferry_exec` - `v0.5.0`
 - `ferry_flutter` - `v0.8.1`
 - `ferry_generator` - `v0.8.2`
 - `ferry_test_graphql2` - `v0.2.4`
 - `normalize` - `v0.9.0`

---

#### `ferry_cache` - `v0.7.1`

#### `ferry_flutter` - `v0.8.1`

#### `ferry_generator` - `v0.8.2`

#### `ferry_test_graphql2` - `v0.2.4`

#### `ferry` - `v0.15.0`

#### `ferry_exec` - `v0.5.0`

#### `normalize` - `v0.9.0`


## 2023-11-11

### Changes

---

Packages with breaking changes:

 - [`ferry_cache` - `v0.7.1-dev.6`](#ferry_cache---v071-dev6)

Packages with other changes:

 - [`ferry` - `v0.15.0-dev.6`](#ferry---v0150-dev6)
 - [`ferry_flutter` - `v0.8.1-dev.6`](#ferry_flutter---v081-dev6)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.8.1-dev.6`

---

#### `ferry_cache` - `v0.7.1-dev.6`

 - **FEAT**(ferry_generator): add option to reuse data classes for fragments with a single inline fragment  spread as selection (#530).
 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry` - `v0.15.0-dev.6`

 - **FIX**(ferry): Fix problem with operationRequest generated on initial request being included in response each time. (#545).


## 2023-11-11

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.15.0-dev.5`](#ferry---v0150-dev5)
 - [`ferry_cache` - `v0.7.1-dev.5`](#ferry_cache---v071-dev5)
 - [`ferry_exec` - `v0.5.0-dev.0`](#ferry_exec---v050-dev0)
 - [`ferry_flutter` - `v0.8.1-dev.5`](#ferry_flutter---v081-dev5)
 - [`ferry_generator` - `v0.8.2-dev.2`](#ferry_generator---v082-dev2)
 - [`ferry_test_graphql2` - `v0.2.4-dev.1`](#ferry_test_graphql2---v024-dev1)

Packages with other changes:

 - There are no other changes in this release.

---

#### `ferry` - `v0.15.0-dev.5`

 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_cache` - `v0.7.1-dev.5`

 - **FEAT**(ferry_generator): add option to reuse data classes for fragments with a single inline fragment  spread as selection (#530).
 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_exec` - `v0.5.0-dev.0`

 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_flutter` - `v0.8.1-dev.5`

 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_generator` - `v0.8.2-dev.2`

 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).

#### `ferry_test_graphql2` - `v0.2.4-dev.1`

 - **BREAKING** **FEAT**(ferry_exec): remove usage of dynamic in cache and AddTypeNameTypedLink by adding new methods to operationrequest  (#547).


## 2023-11-10

### Changes

---

Packages with breaking changes:


 - [`ferry_exec` - `v0.4.0`](#ferry_exec---v040)

Packages with other changes:

 - [`ferry` - `v0.15.0-dev.4`](#ferry---v0150-dev4)
 - [`ferry_test_graphql2` - `v0.2.4-dev.1`](#ferry_test_graphql2---v024-dev1)
 - [`ferry_flutter` - `v0.8.1-dev.4`](#ferry_flutter---v081-dev4)
 - [`ferry_cache` - `v0.7.1-dev.4`](#ferry_cache---v071-dev4)
 - [`ferry_generator` - `v0.8.2-dev.2`](#ferry_generator---v082-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.15.0-dev.4`
 - `ferry_test_graphql2` - `v0.2.4-dev.1`
 - `ferry_flutter` - `v0.8.1-dev.4`
 - `ferry_cache` - `v0.7.1-dev.4`
 - `ferry_generator` - `v0.8.2-dev.2`

---

#### `ferry_exec` - `v0.4.0`

 - **BREAKING** **FEAT**(ferry_exec): add `varToJson()` method to OperationRequest and FragmentRequest in order to make the cache work without casts to dynamic.
 - `ferry_flutter` - `v0.8.1-dev.4`

---

#### `ferry_cache` - `v0.7.1-dev.4`

 - **FEAT**(ferry_generator): add option to reuse data classes for fragments with a single inline fragment  spread as selection (#530).


## 2023-08-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_cache` - `v0.7.1-dev.3`](#ferry_cache---v071-dev3)
 - [`ferry_generator` - `v0.8.2-dev.1`](#ferry_generator---v082-dev1)
 - [`ferry_test_graphql2` - `v0.2.4-dev.0`](#ferry_test_graphql2---v024-dev0)
 - [`ferry` - `v0.15.0-dev.3`](#ferry---v0150-dev3)
 - [`ferry_flutter` - `v0.8.1-dev.3`](#ferry_flutter---v081-dev3)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.15.0-dev.3`
 - `ferry_flutter` - `v0.8.1-dev.3`

---

#### `ferry_cache` - `v0.7.1-dev.3`

 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FEAT**(ferry_generator): add option to reuse data classes for fragments with a single inline fragment  spread as selection (#530).

#### `ferry_generator` - `v0.8.2-dev.1`

 - **FEAT**(ferry_generator): add option to reuse data classes for fragments with a single inline fragment  spread as selection (#530).

#### `ferry_test_graphql2` - `v0.2.4-dev.0`

 - **FEAT**(ferry_generator): add option to reuse data classes for fragments with a single inline fragment  spread as selection (#530).


## 2023-05-20

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_cache` - `v0.7.1-dev.2`](#ferry_cache---v071-dev2)
 - [`ferry_generator` - `v0.8.2-dev.0`](#ferry_generator---v082-dev0)
 - [`ferry` - `v0.15.0-dev.2`](#ferry---v0150-dev2)
 - [`ferry_flutter` - `v0.8.1-dev.2`](#ferry_flutter---v081-dev2)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.15.0-dev.2`
 - `ferry_flutter` - `v0.8.1-dev.2`

---

#### `ferry_cache` - `v0.7.1-dev.2`

 - **REFACTOR**: apply lints fixes (#479).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.

#### `ferry_generator` - `v0.8.2-dev.0`

 - **FEAT**(ferry_generator): experimental support for multiple schemas (#518).


## 2023-05-19

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.15.0-dev.1`](#ferry---v0150-dev1)
 - [`normalize` - `v0.9.0-dev.2`](#normalize---v090-dev2)

Packages with other changes:

 - [`ferry_flutter` - `v0.8.1-dev.1`](#ferry_flutter---v081-dev1)
 - [`ferry_cache` - `v0.7.1-dev.1`](#ferry_cache---v071-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.8.1-dev.1`
 - `ferry_cache` - `v0.7.1-dev.1`

---

#### `ferry` - `v0.15.0-dev.1`

 - **DOCS**: cleanup buggy autogenerated CHANGELOG from melos (#523).
 - **BREAKING** **REFACTOR**(normalize): Add const constructors to `FieldPolicy` and `TypePolicy` (#526).

#### `normalize` - `v0.9.0-dev.2`

 - **BREAKING** **REFACTOR**(normalize): Add const constructors to `FieldPolicy` and `TypePolicy` (#526).


## 2023-05-19

### Changes

---

Packages with breaking changes:

 - [`normalize` - `v0.9.0-dev.1`](#normalize---v090-dev1)

Packages with other changes:

 - [`ferry_cache` - `v0.7.1-dev.1`](#ferry_cache---v071-dev1)
 - [`ferry` - `v0.15.0-dev.1`](#ferry---v0150-dev1)
 - [`ferry_flutter` - `v0.8.1-dev.1`](#ferry_flutter---v081-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.7.1-dev.1`
 - `ferry` - `v0.15.0-dev.1`
 - `ferry_flutter` - `v0.8.1-dev.1`

---

#### `normalize` - `v0.9.0-dev.1`

 - **DOCS**: cleanup buggy autogenerated CHANGELOG from melos (#523).
 - **BREAKING** **REFACTOR**(normalize): Add const constructors to `FieldPolicy` and `TypePolicy` (#526).


## 2023-05-19

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.15.0-dev.0`](#ferry---v0150-dev0)
 - [`normalize` - `v0.9.0-dev.0`](#normalize---v090-dev0)

Packages with other changes:

 - [`ferry_flutter` - `v0.8.1-dev.0+1`](#ferry_flutter---v081-dev01)
 - [`ferry_cache` - `v0.7.1-dev.0+3`](#ferry_cache---v071-dev03)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.8.1-dev.0+1`
 - `ferry_cache` - `v0.7.1-dev.0+3`

---

#### `ferry` - `v0.15.0-dev.0`

 - **BREAKING** **REFACTOR**(normalize): Add const constructors to `FieldPolicy` and `TypePolicy` (#526).

#### `normalize` - `v0.9.0-dev.0`

 - **BREAKING** **REFACTOR**(normalize): Add const constructors to `FieldPolicy` and `TypePolicy` (#526).


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_generator` - `v0.8.1`](#ferry_generator---v081)

---

#### `ferry_generator` - `v0.8.1`

 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_cache` - `v0.7.1+2`](#ferry_cache---v0712)
 - [`ferry` - `v0.14.2+2`](#ferry---v01422)
 - [`ferry_flutter` - `v0.8.1+1`](#ferry_flutter---v0811)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.14.2+2`
 - `ferry_flutter` - `v0.8.1+1`

---

#### `ferry_cache` - `v0.7.1+2`

 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.14.2+1`](#ferry---v01421)
 - [`ferry_cache` - `v0.7.1`](#ferry_cache---v071)
 - [`ferry_flutter` - `v0.8.1`](#ferry_flutter---v081)
 - [`ferry_hive_store` - `v0.5.1`](#ferry_hive_store---v051)
 - [`ferry_store` - `v0.5.3`](#ferry_store---v053)
 - [`ferry_test_graphql2` - `v0.2.3`](#ferry_test_graphql2---v023)
 - [`normalize` - `v0.8.2+1`](#normalize---v0821)

Packages with other changes:

 - [`ferry_generator` - `v0.8.0`](#ferry_generator---v080)

Packages graduated to a stable release (see pre-releases prior to the stable version for changelog entries):

 - `ferry` - `v0.14.2+1`
 - `ferry_cache` - `v0.7.1`
 - `ferry_flutter` - `v0.8.1`
 - `ferry_generator` - `v0.8.0`
 - `ferry_hive_store` - `v0.5.1`
 - `ferry_store` - `v0.5.3`
 - `ferry_test_graphql2` - `v0.2.3`
 - `normalize` - `v0.8.2+1`

---

#### `ferry` - `v0.14.2+1`

#### `ferry_cache` - `v0.7.1`

#### `ferry_flutter` - `v0.8.1`

#### `ferry_hive_store` - `v0.5.1`

#### `ferry_store` - `v0.5.3`

#### `ferry_test_graphql2` - `v0.2.3`

#### `normalize` - `v0.8.2+1`

#### `ferry_generator` - `v0.8.0`


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.14.2-dev.0+1`](#ferry---v0142-dev01)
 - [`normalize` - `v0.8.2-dev.0+1`](#normalize---v082-dev01)
 - [`ferry_flutter` - `v0.8.1-dev.1`](#ferry_flutter---v081-dev1)
 - [`ferry_cache` - `v0.7.1-dev.8`](#ferry_cache---v071-dev8)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.8.1-dev.1`
 - `ferry_cache` - `v0.7.1-dev.8`

---

#### `ferry` - `v0.14.2-dev.0+1`

 - **DOCS**: cleanup buggy autogenerated CHANGELOG from melos (#523).

#### `normalize` - `v0.8.2-dev.0+1`

 - **DOCS**: cleanup buggy autogenerated CHANGELOG from melos (#523).


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`normalize` - `v0.8.2`](#normalize---v082)
 - [`ferry` - `v0.14.2+1`](#ferry---v01421)
 - [`ferry_cache` - `v0.7.1-dev.8`](#ferry_cache---v071-dev8)
 - [`ferry_flutter` - `v0.8.1-dev.1`](#ferry_flutter---v081-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry` - `v0.14.2+1`
 - `ferry_cache` - `v0.7.1-dev.8`
 - `ferry_flutter` - `v0.8.1-dev.1`

---

#### `normalize` - `v0.8.2`

 - Bump "normalize" to `0.8.2`.


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.14.2`](#ferry---v0142)
 - [`ferry_flutter` - `v0.8.1-dev.1`](#ferry_flutter---v081-dev1)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.8.1-dev.1`

---

#### `ferry` - `v0.14.2`


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_exec` - `v0.3.1`](#ferry_exec---v031)
 - [`ferry_cache` - `v0.7.1-dev.8`](#ferry_cache---v071-dev8)
 - [`ferry_flutter` - `v0.8.1-dev.1`](#ferry_flutter---v081-dev1)
 - [`ferry` - `v0.15.0-dev.1`](#ferry---v0150-dev1)
 - [`ferry_test_graphql2` - `v0.2.3-dev.1`](#ferry_test_graphql2---v023-dev1)
 - [`ferry_generator` - `v0.8.0-dev.6`](#ferry_generator---v080-dev6)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.7.1-dev.8`
 - `ferry_flutter` - `v0.8.1-dev.1`
 - `ferry` - `v0.15.0-dev.1`
 - `ferry_test_graphql2` - `v0.2.3-dev.1`
 - `ferry_generator` - `v0.8.0-dev.6`

---

#### `ferry_exec` - `v0.3.1`

 - Bump "ferry_exec" to `0.3.1`.


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.15.0-dev.0`](#ferry---v0150-dev0)
 - [`ferry_cache` - `v0.7.1-dev.7`](#ferry_cache---v071-dev7)
 - [`ferry_exec` - `v0.3.0-dev.6`](#ferry_exec---v030-dev6)
 - [`ferry_generator` - `v0.8.0-dev.5`](#ferry_generator---v080-dev5)
 - [`normalize` - `v0.9.0-dev.0`](#normalize---v090-dev0)

Packages with other changes:

 - [`ferry_hive_store` - `v0.5.1-dev.6`](#ferry_hive_store---v051-dev6)
 - [`ferry_store` - `v0.5.3-dev.0`](#ferry_store---v053-dev0)
 - [`ferry_test_graphql2` - `v0.2.3-dev.0`](#ferry_test_graphql2---v023-dev0)
 - [`ferry_flutter` - `v0.8.1-dev.0+1`](#ferry_flutter---v081-dev01)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.8.1-dev.0+1`

---

#### `ferry` - `v0.15.0-dev.0`

 - **REFACTOR**(ferry): FetchPolicyTypedLink.request() to avoid pending timers in tests (#427).
 - **REFACTOR**(ferry): use scheduleMicrostask instead of Future.delayed in order to no have pending timers in widget tests.
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**(ferry): Re-use the same stream for multiple requests when possible (#487).
 - **FIX**(ferry): add stacktrace to error handler in GqlTypedLink (#467).
 - **FIX**(ferry): send error to main isolate when data message could not be serialized (#455).
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry): remove broken isolateSpawn functionality, FlutterIsolate does not support passing functions (#413).
 - **FIX**: pin normalize 0.6.0.
 - **FIX**(ferry): call cache handlers for every response from DataSource.Link.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add watchQuery, watchFragment, clearOptimisticPatches to IsolateClient  (#460).
 - **FEAT**(ferry): improve isolate error handling (#448).
 - **FEAT**(ferry): verify that updateResult function can be sent to the other isolate in debug mode using asserts and provide a better error message if updatgeResult cannot be serialized (#425).
 - **FEAT**(ferry): refactor isolateCommands, add addRequestToRequestController method (#422).
 - **FEAT**(ferry): add removeOptimisticResponse to isolate client (#412).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(ferry): add basic documentation for field policy (#494).
 - **DOCS**(ferry): fix typo in CHANGELOG (#384).
 - **DOCS**: remove stale code (#271).
 - **BREAKING** **FIX**(ferry): remove optimistic patch when listener unsubscribes before link responds with data instead of leaking optimistic patch forever (#466).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_cache` - `v0.7.1-dev.7`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_cache): use jsonMapEquals instead of DeepCollectionEquality.equals() to avoid it's O(n^2) complexity, remove duplicated .distinct() call (#477).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry_cache): fix cache emits update too often (#411).
 - **FIX**(ferry_cache): fix regression in watch() methods by making changeStream emit when new item is added to the cache (#403).
 - **FIX**(cache): Fix memory leak. (#385).
 - **FIX**: add possibleTypes to every function that can use it of normalize (#380).
 - **FIX**: pin normalize 0.6.0.
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**(ferry_cache): add `clearOptimisticPatches()` (#459).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).

#### `ferry_exec` - `v0.3.0-dev.6`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_generator` - `v0.8.0-dev.5`

 - **FIX**: Use Posix separators for output paths (#369).
 - **FIX**: revert broken transitive dependency.
 - **FIX**: upgrade analyzer dependency.
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `normalize` - `v0.9.0-dev.0`

 - **REFACTOR**: apply lints fixes (#479).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**: Preserve backwards compatibility with dataIdFromObject (#368).
 - **FIX**: Streamline typename handling (#359).
 - **FIX**: Broken fragment spreads.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **FEAT**(normalize): respect skip/include directives when checking for partial data (#433).

#### `ferry_hive_store` - `v0.5.1-dev.6`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**: add Reviews subscription to test graphql.

#### `ferry_store` - `v0.5.3-dev.0`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).

#### `ferry_test_graphql2` - `v0.2.3-dev.0`

 - **REFACTOR**: fix dependencies.
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_flutter` - `v0.8.1`](#ferry_flutter---v081)

---

#### `ferry_flutter` - `v0.8.1`


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry` - `v0.14.1`](#ferry---v0141)
 - [`ferry_flutter` - `v0.8.0-dev.14`](#ferry_flutter---v080-dev14)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_flutter` - `v0.8.0-dev.14`

---

#### `ferry` - `v0.14.1`


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_store` - `v0.5.2`](#ferry_store---v052)
 - [`ferry_cache` - `v0.7.1-dev.7`](#ferry_cache---v071-dev7)
 - [`ferry_hive_store` - `v0.5.1-dev.6`](#ferry_hive_store---v051-dev6)
 - [`ferry` - `v0.14.0-dev.10`](#ferry---v0140-dev10)
 - [`ferry_flutter` - `v0.8.0-dev.14`](#ferry_flutter---v080-dev14)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.7.1-dev.7`
 - `ferry_hive_store` - `v0.5.1-dev.6`
 - `ferry` - `v0.14.0-dev.10`
 - `ferry_flutter` - `v0.8.0-dev.14`

---

#### `ferry_store` - `v0.5.2`

 - Bump "ferry_store" to `0.5.2`.


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`ferry_test_graphql2` - `v0.2.2`](#ferry_test_graphql2---v022)

---

#### `ferry_test_graphql2` - `v0.2.2`

 - Bump "ferry_test_graphql2" to `0.2.2`.


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`normalize` - `v0.8.1`](#normalize---v081)
 - [`ferry_cache` - `v0.7.1-dev.7`](#ferry_cache---v071-dev7)
 - [`ferry` - `v0.14.0-dev.10`](#ferry---v0140-dev10)
 - [`ferry_flutter` - `v0.8.0-dev.14`](#ferry_flutter---v080-dev14)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `ferry_cache` - `v0.7.1-dev.7`
 - `ferry` - `v0.14.0-dev.10`
 - `ferry_flutter` - `v0.8.0-dev.14`

---

#### `normalize` - `v0.8.1`

 - Bump "normalize" to `0.8.1`.


## 2023-05-02

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.14.0-dev.9`](#ferry---v0140-dev9)
 - [`ferry_cache` - `v0.7.1-dev.6`](#ferry_cache---v071-dev6)
 - [`ferry_exec` - `v0.3.0-dev.5`](#ferry_exec---v030-dev5)
 - [`ferry_flutter` - `v0.8.0-dev.13`](#ferry_flutter---v080-dev13)
 - [`ferry_generator` - `v0.8.0-dev.4`](#ferry_generator---v080-dev4)
 - [`normalize` - `v0.8.0-dev.6`](#normalize---v080-dev6)

Packages with other changes:

 - [`ferry_hive_store` - `v0.5.1-dev.5`](#ferry_hive_store---v051-dev5)
 - [`ferry_store` - `v0.5.1-dev.5`](#ferry_store---v051-dev5)
 - [`ferry_test_graphql2` - `v0.2.1-dev.4`](#ferry_test_graphql2---v021-dev4)

---

#### `ferry` - `v0.14.0-dev.9`

 - **REFACTOR**(ferry): FetchPolicyTypedLink.request() to avoid pending timers in tests (#427).
 - **REFACTOR**(ferry): use scheduleMicrostask instead of Future.delayed in order to no have pending timers in widget tests.
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**(ferry): Re-use the same stream for multiple requests when possible (#487).
 - **FIX**(ferry): add stacktrace to error handler in GqlTypedLink (#467).
 - **FIX**(ferry): send error to main isolate when data message could not be serialized (#455).
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry): remove broken isolateSpawn functionality, FlutterIsolate does not support passing functions (#413).
 - **FIX**: pin normalize 0.6.0.
 - **FIX**(ferry): call cache handlers for every response from DataSource.Link.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add watchQuery, watchFragment, clearOptimisticPatches to IsolateClient  (#460).
 - **FEAT**(ferry): improve isolate error handling (#448).
 - **FEAT**(ferry): verify that updateResult function can be sent to the other isolate in debug mode using asserts and provide a better error message if updatgeResult cannot be serialized (#425).
 - **FEAT**(ferry): refactor isolateCommands, add addRequestToRequestController method (#422).
 - **FEAT**(ferry): add removeOptimisticResponse to isolate client (#412).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(ferry): add basic documentation for field policy (#494).
 - **DOCS**(ferry): fix typo in CHANGELOG (#384).
 - **DOCS**: remove stale code (#271).
 - **BREAKING** **FIX**(ferry): remove optimistic patch when listener unsubscribes before link responds with data instead of leaking optimistic patch forever (#466).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_cache` - `v0.7.1-dev.6`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_cache): use jsonMapEquals instead of DeepCollectionEquality.equals() to avoid it's O(n^2) complexity, remove duplicated .distinct() call (#477).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry_cache): fix cache emits update too often (#411).
 - **FIX**(ferry_cache): fix regression in watch() methods by making changeStream emit when new item is added to the cache (#403).
 - **FIX**(cache): Fix memory leak. (#385).
 - **FIX**: add possibleTypes to every function that can use it of normalize (#380).
 - **FIX**: pin normalize 0.6.0.
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**(ferry_cache): add `clearOptimisticPatches()` (#459).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).

#### `ferry_exec` - `v0.3.0-dev.5`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_flutter` - `v0.8.0-dev.13`

 - **FIX**(ferry): add stacktrace to error handler in GqlTypedLink (#467).
 - **FIX**(ferry_flutter): bump version.
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_generator` - `v0.8.0-dev.4`

 - **FIX**: Use Posix separators for output paths (#369).
 - **FIX**: revert broken transitive dependency.
 - **FIX**: upgrade analyzer dependency.
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `normalize` - `v0.8.0-dev.6`

 - **REFACTOR**: apply lints fixes (#479).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**: Preserve backwards compatibility with dataIdFromObject (#368).
 - **FIX**: Streamline typename handling (#359).
 - **FIX**: Broken fragment spreads.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **FEAT**(normalize): respect skip/include directives when checking for partial data (#433).

#### `ferry_hive_store` - `v0.5.1-dev.5`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**: add Reviews subscription to test graphql.

#### `ferry_store` - `v0.5.1-dev.5`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).

#### `ferry_test_graphql2` - `v0.2.1-dev.4`

 - **REFACTOR**: fix dependencies.
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FEAT**: support stable 1.0.0 versions of depenencies gql, gql_exec, gql_link (#521).
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).


## 2023-04-30

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.14.0-dev.8`](#ferry---v0140-dev8)
 - [`ferry_cache` - `v0.7.1-dev.5`](#ferry_cache---v071-dev5)
 - [`ferry_exec` - `v0.3.0-dev.4`](#ferry_exec---v030-dev4)
 - [`ferry_flutter` - `v0.8.0-dev.12`](#ferry_flutter---v080-dev12)
 - [`ferry_generator` - `v0.8.0-dev.3`](#ferry_generator---v080-dev3)
 - [`normalize` - `v0.8.0-dev.5`](#normalize---v080-dev5)

Packages with other changes:

 - [`ferry_hive_store` - `v0.5.1-dev.4`](#ferry_hive_store---v051-dev4)
 - [`ferry_store` - `v0.5.1-dev.4`](#ferry_store---v051-dev4)
 - [`ferry_test_graphql2` - `v0.2.1-dev.3`](#ferry_test_graphql2---v021-dev3)

---

#### `ferry` - `v0.14.0-dev.8`

 - **REFACTOR**(ferry): FetchPolicyTypedLink.request() to avoid pending timers in tests (#427).
 - **REFACTOR**(ferry): use scheduleMicrostask instead of Future.delayed in order to no have pending timers in widget tests.
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**(ferry): Re-use the same stream for multiple requests when possible (#487).
 - **FIX**(ferry): add stacktrace to error handler in GqlTypedLink (#467).
 - **FIX**(ferry): send error to main isolate when data message could not be serialized (#455).
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry): remove broken isolateSpawn functionality, FlutterIsolate does not support passing functions (#413).
 - **FIX**: pin normalize 0.6.0.
 - **FIX**(ferry): call cache handlers for every response from DataSource.Link.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add watchQuery, watchFragment, clearOptimisticPatches to IsolateClient  (#460).
 - **FEAT**(ferry): improve isolate error handling (#448).
 - **FEAT**(ferry): verify that updateResult function can be sent to the other isolate in debug mode using asserts and provide a better error message if updatgeResult cannot be serialized (#425).
 - **FEAT**(ferry): refactor isolateCommands, add addRequestToRequestController method (#422).
 - **FEAT**(ferry): add removeOptimisticResponse to isolate client (#412).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(website): improve custom scalars documention (#517).
 - **DOCS**(ferry): add basic documentation for field policy (#494).
 - **DOCS**(ferry): fix typo in CHANGELOG (#384).
 - **DOCS**: remove stale code (#271).
 - **BREAKING** **FIX**(ferry): remove optimistic patch when listener unsubscribes before link responds with data instead of leaking optimistic patch forever (#466).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_cache` - `v0.7.1-dev.5`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_cache): use jsonMapEquals instead of DeepCollectionEquality.equals() to avoid it's O(n^2) complexity, remove duplicated .distinct() call (#477).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry_cache): fix cache emits update too often (#411).
 - **FIX**(ferry_cache): fix regression in watch() methods by making changeStream emit when new item is added to the cache (#403).
 - **FIX**(cache): Fix memory leak. (#385).
 - **FIX**: add possibleTypes to every function that can use it of normalize (#380).
 - **FIX**: pin normalize 0.6.0.
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**(ferry_cache): add `clearOptimisticPatches()` (#459).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **DOCS**(website): improve custom scalars documention (#517).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).

#### `ferry_exec` - `v0.3.0-dev.4`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(website): improve custom scalars documention (#517).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_flutter` - `v0.8.0-dev.12`

 - **FIX**(ferry): add stacktrace to error handler in GqlTypedLink (#467).
 - **FIX**(ferry_flutter): bump version.
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(website): improve custom scalars documention (#517).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_generator` - `v0.8.0-dev.3`

 - **FIX**: Use Posix separators for output paths (#369).
 - **FIX**: revert broken transitive dependency.
 - **FIX**: upgrade analyzer dependency.
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **DOCS**(website): improve custom scalars documention (#517).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `normalize` - `v0.8.0-dev.5`

 - **REFACTOR**: apply lints fixes (#479).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**: Preserve backwards compatibility with dataIdFromObject (#368).
 - **FIX**: Streamline typename handling (#359).
 - **FIX**: Broken fragment spreads.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(website): improve custom scalars documention (#517).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **FEAT**(normalize): respect skip/include directives when checking for partial data (#433).

#### `ferry_hive_store` - `v0.5.1-dev.4`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(website): improve custom scalars documention (#517).

#### `ferry_store` - `v0.5.1-dev.4`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **DOCS**(website): improve custom scalars documention (#517).

#### `ferry_test_graphql2` - `v0.2.1-dev.3`

 - **REFACTOR**: fix dependencies.
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **DOCS**(website): improve custom scalars documention (#517).


## 2023-04-30

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.14.0-dev.7`](#ferry---v0140-dev7)
 - [`ferry_cache` - `v0.7.1-dev.4`](#ferry_cache---v071-dev4)
 - [`ferry_exec` - `v0.3.0-dev.3`](#ferry_exec---v030-dev3)
 - [`ferry_flutter` - `v0.8.0-dev.11`](#ferry_flutter---v080-dev11)
 - [`ferry_generator` - `v0.8.0-dev.2`](#ferry_generator---v080-dev2)
 - [`normalize` - `v0.8.0-dev.4`](#normalize---v080-dev4)

Packages with other changes:

 - [`ferry_hive_store` - `v0.5.1-dev.3`](#ferry_hive_store---v051-dev3)
 - [`ferry_store` - `v0.5.1-dev.3`](#ferry_store---v051-dev3)
 - [`ferry_test_graphql2` - `v0.2.1-dev.2`](#ferry_test_graphql2---v021-dev2)

---

#### `ferry` - `v0.14.0-dev.7`

 - **REFACTOR**(ferry): FetchPolicyTypedLink.request() to avoid pending timers in tests (#427).
 - **REFACTOR**(ferry): use scheduleMicrostask instead of Future.delayed in order to no have pending timers in widget tests.
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**(ferry): Re-use the same stream for multiple requests when possible (#487).
 - **FIX**(ferry): add stacktrace to error handler in GqlTypedLink (#467).
 - **FIX**(ferry): send error to main isolate when data message could not be serialized (#455).
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry): remove broken isolateSpawn functionality, FlutterIsolate does not support passing functions (#413).
 - **FIX**: pin normalize 0.6.0.
 - **FIX**(ferry): call cache handlers for every response from DataSource.Link.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add watchQuery, watchFragment, clearOptimisticPatches to IsolateClient  (#460).
 - **FEAT**(ferry): improve isolate error handling (#448).
 - **FEAT**(ferry): verify that updateResult function can be sent to the other isolate in debug mode using asserts and provide a better error message if updatgeResult cannot be serialized (#425).
 - **FEAT**(ferry): refactor isolateCommands, add addRequestToRequestController method (#422).
 - **FEAT**(ferry): add removeOptimisticResponse to isolate client (#412).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(ferry): add basic documentation for field policy (#494).
 - **DOCS**(ferry): fix typo in CHANGELOG (#384).
 - **DOCS**: remove stale code (#271).
 - **BREAKING** **FIX**(ferry): remove optimistic patch when listener unsubscribes before link responds with data instead of leaking optimistic patch forever (#466).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_cache` - `v0.7.1-dev.4`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_cache): use jsonMapEquals instead of DeepCollectionEquality.equals() to avoid it's O(n^2) complexity, remove duplicated .distinct() call (#477).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry_cache): fix cache emits update too often (#411).
 - **FIX**(ferry_cache): fix regression in watch() methods by making changeStream emit when new item is added to the cache (#403).
 - **FIX**(cache): Fix memory leak. (#385).
 - **FIX**: add possibleTypes to every function that can use it of normalize (#380).
 - **FIX**: pin normalize 0.6.0.
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**(ferry_cache): add `clearOptimisticPatches()` (#459).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).

#### `ferry_exec` - `v0.3.0-dev.3`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_flutter` - `v0.8.0-dev.11`

 - **FIX**(ferry): add stacktrace to error handler in GqlTypedLink (#467).
 - **FIX**(ferry_flutter): bump version.
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_generator` - `v0.8.0-dev.2`

 - **FIX**: Use Posix separators for output paths (#369).
 - **FIX**: revert broken transitive dependency.
 - **FIX**: upgrade analyzer dependency.
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `normalize` - `v0.8.0-dev.4`

 - **REFACTOR**: apply lints fixes (#479).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**: Preserve backwards compatibility with dataIdFromObject (#368).
 - **FIX**: Streamline typename handling (#359).
 - **FIX**: Broken fragment spreads.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **FEAT**(normalize): respect skip/include directives when checking for partial data (#433).

#### `ferry_hive_store` - `v0.5.1-dev.3`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**: add Reviews subscription to test graphql.

#### `ferry_store` - `v0.5.1-dev.3`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).

#### `ferry_test_graphql2` - `v0.2.1-dev.2`

 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).


## 2023-04-30

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.14.0-dev.6`](#ferry---v0140-dev6)
 - [`ferry_cache` - `v0.7.1-dev.3`](#ferry_cache---v071-dev3)
 - [`ferry_exec` - `v0.3.0-dev.2`](#ferry_exec---v030-dev2)
 - [`ferry_flutter` - `v0.8.0-dev.10`](#ferry_flutter---v080-dev10)
 - [`ferry_generator` - `v0.8.0-dev.1`](#ferry_generator---v080-dev1)
 - [`normalize` - `v0.8.0-dev.3`](#normalize---v080-dev3)

Packages with other changes:

 - [`ferry_hive_store` - `v0.5.1-dev.2`](#ferry_hive_store---v051-dev2)
 - [`ferry_store` - `v0.5.1-dev.2`](#ferry_store---v051-dev2)
 - [`ferry_test_graphql2` - `v0.2.1-dev.1`](#ferry_test_graphql2---v021-dev1)

---

#### `ferry` - `v0.14.0-dev.6`

 - **REFACTOR**(ferry): FetchPolicyTypedLink.request() to avoid pending timers in tests (#427).
 - **REFACTOR**(ferry): use scheduleMicrostask instead of Future.delayed in order to no have pending timers in widget tests.
 - **FIX**(ferry): Re-use the same stream for multiple requests when possible (#487).
 - **FIX**(ferry): add stacktrace to error handler in GqlTypedLink (#467).
 - **FIX**(ferry): send error to main isolate when data message could not be serialized (#455).
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry): remove broken isolateSpawn functionality, FlutterIsolate does not support passing functions (#413).
 - **FIX**: pin normalize 0.6.0.
 - **FIX**(ferry): call cache handlers for every response from DataSource.Link.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add watchQuery, watchFragment, clearOptimisticPatches to IsolateClient  (#460).
 - **FEAT**(ferry): improve isolate error handling (#448).
 - **FEAT**(ferry): verify that updateResult function can be sent to the other isolate in debug mode using asserts and provide a better error message if updatgeResult cannot be serialized (#425).
 - **FEAT**(ferry): refactor isolateCommands, add addRequestToRequestController method (#422).
 - **FEAT**(ferry): add removeOptimisticResponse to isolate client (#412).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(ferry): fix typo in CHANGELOG (#384).
 - **DOCS**: remove stale code (#271).
 - **BREAKING** **FIX**(ferry): remove optimistic patch when listener unsubscribes before link responds with data instead of leaking optimistic patch forever (#466).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_cache` - `v0.7.1-dev.3`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_cache): use jsonMapEquals instead of DeepCollectionEquality.equals() to avoid it's O(n^2) complexity, remove duplicated .distinct() call (#477).
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry_cache): fix cache emits update too often (#411).
 - **FIX**(ferry_cache): fix regression in watch() methods by making changeStream emit when new item is added to the cache (#403).
 - **FIX**(cache): Fix memory leak. (#385).
 - **FIX**: add possibleTypes to every function that can use it of normalize (#380).
 - **FIX**: pin normalize 0.6.0.
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**(ferry_cache): add `clearOptimisticPatches()` (#459).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).

#### `ferry_exec` - `v0.3.0-dev.2`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_flutter` - `v0.8.0-dev.10`

 - **FIX**(ferry): add stacktrace to error handler in GqlTypedLink (#467).
 - **FIX**(ferry_flutter): bump version.
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_generator` - `v0.8.0-dev.1`

 - **FIX**: Use Posix separators for output paths (#369).
 - **FIX**: revert broken transitive dependency.
 - **FIX**: upgrade analyzer dependency.
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `normalize` - `v0.8.0-dev.3`

 - **REFACTOR**: apply lints fixes (#479).
 - **FIX**(normalize): When there are dangling references in child objects of a list, by default do not treat the whole entity as partial data, but remove it from the list. This can be configured using the allowDanglingReference parameter.
 - **FIX**: Preserve backwards compatibility with dataIdFromObject (#368).
 - **FIX**: Streamline typename handling (#359).
 - **FIX**: Broken fragment spreads.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **FEAT**(normalize): respect skip/include directives when checking for partial data (#433).

#### `ferry_hive_store` - `v0.5.1-dev.2`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**: add Reviews subscription to test graphql.

#### `ferry_store` - `v0.5.1-dev.2`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).

#### `ferry_test_graphql2` - `v0.2.1-dev.1`

 - **REFACTOR**: fix dependencies.
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).


## 2023-04-30

### Changes

---

Packages with breaking changes:

 - [`ferry` - `v0.14.0-dev.2`](#ferry---v0140-dev2)
 - [`ferry_cache` - `v0.7.1-dev.2`](#ferry_cache---v071-dev2)
 - [`ferry_exec` - `v0.3.0-dev.1`](#ferry_exec---v030-dev1)
 - [`ferry_flutter` - `v0.8.0-dev.2`](#ferry_flutter---v080-dev2)
 - [`ferry_generator` - `v0.8.0-dev.1`](#ferry_generator---v080-dev1)
 - [`normalize` - `v0.8.0-dev.2`](#normalize---v080-dev2)

Packages with other changes:

 - [`ferry_hive_store` - `v0.5.1-dev.1`](#ferry_hive_store---v051-dev1)
 - [`ferry_store` - `v0.5.1-dev.1`](#ferry_store---v051-dev1)
 - [`ferry_test_graphql2` - `v0.2.1-dev.1`](#ferry_test_graphql2---v021-dev1)

---

#### `ferry` - `v0.14.0-dev.2`

 - **REFACTOR**(ferry): FetchPolicyTypedLink.request() to avoid pending timers in tests (#427).
 - **REFACTOR**(ferry): use scheduleMicrostask instead of Future.delayed in order to no have pending timers in widget tests.
 - **FIX**(ferry): send error to main isolate when data message could not be serialized (#455).
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry): remove broken isolateSpawn functionality, FlutterIsolate does not support passing functions (#413).
 - **FIX**: pin normalize 0.6.0.
 - **FIX**(ferry): call cache handlers for every response from DataSource.Link.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**(ferry): add watchQuery, watchFragment, clearOptimisticPatches to IsolateClient  (#460).
 - **FEAT**(ferry): improve isolate error handling (#448).
 - **FEAT**(ferry): verify that updateResult function can be sent to the other isolate in debug mode using asserts and provide a better error message if updatgeResult cannot be serialized (#425).
 - **FEAT**(ferry): refactor isolateCommands, add addRequestToRequestController method (#422).
 - **FEAT**(ferry): add removeOptimisticResponse to isolate client (#412).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **DOCS**(ferry): fix typo in CHANGELOG (#384).
 - **DOCS**: remove stale code (#271).
 - **BREAKING** **FIX**(ferry): remove optimistic patch when listener unsubscribes before link responds with data instead of leaking optimistic patch forever (#466).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_cache` - `v0.7.1-dev.2`

 - **REFACTOR**(ferry_cache): use jsonMapEquals instead of DeepCollectionEquality.equals() to avoid it's O(n^2) complexity, remove duplicated .distinct() call (#477).
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FIX**(ferry_cache): fix cache emits update too often (#411).
 - **FIX**(ferry_cache): fix regression in watch() methods by making changeStream emit when new item is added to the cache (#403).
 - **FIX**(cache): Fix memory leak. (#385).
 - **FIX**: add possibleTypes to every function that can use it of normalize (#380).
 - **FIX**: pin normalize 0.6.0.
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**(ferry_cache): add `clearOptimisticPatches()` (#459).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).

#### `ferry_exec` - `v0.3.0-dev.1`

 - **REFACTOR**: apply lints fixes (#479).
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FIX**(ferry_cache): ensure emitting only one update per updated data ID in cache in watchQuery/watchFragment (#416).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_flutter` - `v0.8.0-dev.2`

 - **FIX**(ferry_flutter): bump version.
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `ferry_generator` - `v0.8.0-dev.1`

 - **FIX**: Use Posix separators for output paths (#369).
 - **FIX**: revert broken transitive dependency.
 - **FIX**: upgrade analyzer dependency.
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).
 - **FEAT**(ferry): add IsolateClient (#405).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **CHORE**: update gql_code_builder, gql_exec and vestigial analyzer pubspec entry.

#### `normalize` - `v0.8.0-dev.2`

 - **FIX**: Preserve backwards compatibility with dataIdFromObject (#368).
 - **FIX**: Streamline typename handling (#359).
 - **FIX**: Broken fragment spreads.
 - **FIX**(ferry): add dispose method to TypedLinks (#272).
 - **FEAT**: generate possibleTypesMap in ferry_generator (#371).
 - **FEAT**: add Reviews subscription to test graphql.
 - **BREAKING** **FIX**(ferry_generator): properly generate nullable types for nullable elements in Lists (#445).
 - **BREAKING** **FEAT**(normalize): respect skip/include directives when checking for partial data (#433).

#### `ferry_hive_store` - `v0.5.1-dev.1`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).
 - **FEAT**: add Reviews subscription to test graphql.

#### `ferry_store` - `v0.5.1-dev.1`

 - **REFACTOR**: apply lints fixes (#479).
 - **FEAT**(ferry_hive_store): use jsonMapEquals instead of DeepCollectionEquality().equals to avoid it's O(n^2) complexity, add distinct: param to watch() method (#475).

#### `ferry_test_graphql2` - `v0.2.1-dev.1`

 - **REFACTOR**: fix dependencies.
 - **REFACTOR**(ferry_exec): remove cyclic dependency ferry_exec <-> ferry_test_graphql.
 - **FEAT**(ferry_generator): when/maybeWhen extensions (#470).

