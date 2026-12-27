## 0.1.0

> Note: This release has breaking changes.

 - **BREAKING** **FIX**(generator2): fix selection merging, variables and name clashes (#687).

Breaking changes since 0.1.0-dev.8:

 - Fields of fragments with `@include` or `@skip` are nullable.
 - Variables and input fields with a default value, like `first: Int! = 10`, are nullable in Dart and can be omitted.
 - If a type condition selects more of a nested field, its class has a more specific type for that field.
 - Fields named `num`, `override`, `dynamic`, `identical`, `Object` or `noSuchMethod` get the prefix `G`, for example `Gnum`. The same applies to enum values named `ArgumentError` or `noSuchMethod`.
 - Fragment requests need `vars` if the fragment uses variables in directives.
 - Queries with conflicting fields, or with definitions that lead to the same class name, fail to build.
 - AST constants for type extensions are named after the type plus `Extension`.
 - `code_builder` 4.5.0 and `gql` 1.0.0 are the minimum versions.

## 0.1.0-dev.8

 - **FIX**(generators): support analyzer 14 and build 5 (#681).

## 0.1.0-dev.7

> Note: This release has breaking changes.

 - **BREAKING** **FIX**(generator2): improve nullable copyWith ergonomics (#676).

## 0.1.0-dev.6

 - **FIX**(generator2): validate variables in custom scalar literals (#675).

## 0.1.0-dev.5

 - **FIX**(generator2): skip root __typename on subscriptions (#669).

## 0.1.0-dev.4

 - **FIX**(generator2): escape enum value member collisions (#668).

## 0.1.0-dev.3

 - **FIX**(generator2): dedupe transitive shared fragment imports (#667).

## 0.1.0-dev.2

 - **FIX**(generator2): default __typename for concrete data classes (#666).

## 0.1.0-dev.1

 - **FIX**(ferry_generator2): satisfy pub publish validation (#665).
 - **DOCS**(ferry_generator2): add package license (#664).

## 0.1.0-dev.0

 - **DOCS**(ferry_generator2): add package license and authorship note.
 - **CHORE**(ferry_generator2): rename the public builder entrypoint to
   `ferry_generator2.dart` and add missing `logging` dev dependency.
