# Tools for ferry_generator2

Run both from `packages/ferry_generator2_end_to_end`. They create packages in
the temporary directory of your system and do not change this repository. CI
does not run them.

## Check random queries

```sh
dart run tool/fuzz.dart
```

This writes random valid queries with overlapping type conditions, fragments,
aliases, `@include` and `@skip`. It generates their classes with three configs
and checks that:

- the code compiles
- a response that a server could send can be parsed, and `toJson` returns the
  same data
- `==`, `hashCode` and `copyWith` work after a round trip

It takes about 20 seconds. Run it after changes to the selection or data class
code, and add a regular test for every bug it finds.

If a check fails, the tool prints the problem, the response and the path of the
packages. The query `Q12` is in `lib/q12.graphql`. The tool also prints the
options that repeat the run.

| Option | Meaning |
| --- | --- |
| `--seed=1` | Uses the same queries every time. |
| `--queries=500` | Changes the number of queries per config. The default is 100. |
| `--ref=v1` | Checks the generator of a branch, tag or commit. |

## Measure performance

```sh
dart run tool/benchmark.dart --baseline=origin/master
```

This compares the generator in your working tree with the one at a git ref. It
prints the time of a full rebuild and of a rebuild after changing one query, the
size of the generated code, and the speed of `fromJson`, `toJson`, `==` and
`hashCode`. Without `--baseline` it only measures your working tree.

All values are medians of five runs. A comparison takes about three minutes.
Close other programs first, and repeat the run before you trust a difference of
less than 10%.
