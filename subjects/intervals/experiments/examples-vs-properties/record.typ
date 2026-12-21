#let evidence = json("runs/round-01/results.json")
#let evidence-url = "https://github.com/ebawak-fekede/beyond-green/tree/88d619b79ded10bbef0defc3e835c16937d17c48/subjects/intervals/experiments/examples-vs-properties/runs/round-01"
#let artifact-url = evidence-url.replace("/tree/", "/blob/")

#let experiment = (
  id: "intervals-examples-vs-properties",
  title: "Interval merging: example-based vs. property-based testing",
  objective: [
    Learn how concrete examples and generated properties express the same
    interval-merging contract. Work through their assumptions, diagnostic
    behavior, and effort before drawing conclusions about effectiveness.
  ],
  subject: [
    #link(<boundary-pure>)[Pure computation]: union of closed intervals with
    integer endpoints on a continuous number line. Touching endpoints merge;
    adjacent integer points do not. Output is sorted, non-overlapping, and
    unaliased; input is unchanged. Empty input returns `nil`; reversed endpoints
    panic. The authoritative contract is in `subjects/intervals/intervals.go`.

    The implementation is the subject; the suites are evaluated by their
    response to later code mutations. Inspection supports confidence in the
    baseline, not a proof of correctness.
  ],
  approaches: [
    #table(
      columns: (1fr, 2fr, 2fr),
      table.header([Dimension], [Examples], [Generated properties]),
      [Behavior expression], [Ten explicit input/output examples plus invalid-input rejection.],
      [Union preservation, canonical output, idempotence, order invariance, isolation, and rejection.],
      [Case selection], [Chosen cases, including extreme machine integers.],
      [2,000 cases, seed 20261221, up to eight intervals with endpoints in -8 through 8; sixteen invalid inputs.],
      [Environment], [Ordinary in-process calls, no external dependencies.],
      [Same; fixed pseudorandom seed.],
      [Checking], [Exact output assertions, panic checks, input and alias checks.],
      [Assertions plus an independent membership scan at integer and half-integer points.],
    )

    The property oracle scans coverage rather than implementing a second merge
    algorithm. Expected example outputs were reasoned from the contract, not
    captured from the implementation. The same agent wrote the baseline and
    both suites, so neither has independent authorship. Properties are bounded
    and have no automatic shrinking. This is a package comparison: both behavior
    expression and case selection change.
  ],
  plan: [
    Freeze the initial suites and this plan before constructing fault patches.
    Run both suites on the clean baseline, then apply each fault independently
    to a disposable checkout of the frozen revision. Record detection, survival,
    or an invalid evaluation; do not count build failures as detections.

    Keep the baseline, contract, compiler, and fault set fixed. Use 2,000 generated
    cases and the ten chosen examples, not an equal authoring-time budget. Both
    approaches are agent-authored with the same conversation context; this is
    a worked learning example, not a blinded or statistically controlled study.
    The author saw the implementation. Faults will be designed after the suites,
    but shared authorship and prior discussion still bias the comparison.

    Known scope difference: the generator excludes machine-integer extremes,
    whereas an example includes them. Mutation outcomes cannot establish a
    universal method ranking. No authoring-time measurements were collected;
    report that absence rather than invent a cost estimate.
  ],
  exploration: [
    The suites and initial plan were committed as `cf1a2ed` before fault
    construction. Eight independent replacement descriptions followed in
    `dde6ed5`; the disposable evaluator followed in `a2fcffa`. Each variant was
    exported from the frozen suite revision, not from the working directory.
    Both baseline runs passed; all sixteen mutated-suite runs were valid
    evaluations. The production source was never mutated in place.

    #table(
      columns: (1fr, 2fr),
      [Frozen revision], [#evidence.revision],
      [Toolchain], [#evidence.go_version],
      [Platform], [#evidence.platform],
      [Run started (UTC)], [#evidence.started_utc],
    )

    #link(artifact-url + "/command.txt")[Exact command and replay notes],
    #link(artifact-url + "/results.json")[machine-readable outcomes], and
    #link(evidence-url)[individual JSON test logs] are retained with the code.
    From the repository root, inside `nix develop`, replay into a new directory:

    ```sh
    go run ./subjects/intervals/experiments/examples-vs-properties/runs \
      -revision cf1a2ed \
      -out subjects/intervals/experiments/examples-vs-properties/runs/replay-01
    ```

    No elapsed authoring, independent-review, or maintenance effort was measured.
    The suites contain 58 and 99 source lines respectively, including comments
    and blanks; these counts describe code volume, not productivity or difficulty.
    Per-command elapsed times are recorded, but include process startup and
    compilation/cache effects. This single sequential run is not a benchmark.
    After evaluation, example interval literals were changed to named fields
    to satisfy `go vet`; their values and checks did not change. The run evidence
    still refers to the original frozen revision, not this style cleanup.
  ],
  findings: [
    The following table is rendered from `runs/round-01/results.json`, not
    maintained as a second set of outcome data.

    #table(
      columns: (2fr, 1fr, 1fr),
      table.header([Variant], [Examples], [Properties]),
      ..evidence.results.chunks(2).map(pair => (
        [#pair.at(0).variant],
        [#pair.at(0).outcome],
        [#pair.at(1).outcome],
      )).flatten(),
    )

    - Examples detected all eight selected mutations; generated properties
      detected seven. The survivor was subtraction-based sorting at machine
      extremes, outside the generator's domain. The limitation was documented
      before evaluation; this is not a surprising discovery or evidence that
      examples are generally superior.
    - The adjacency mutation failed the generated union check at doubled
      coordinate 7 (the point 3.5), case 1. Probing only integer points would
      miss that particular gap. The chosen point-interval example also exposed
      the contract distinction directly.
    - Example failures identify named scenarios and expected outputs. Generated
      failures include the seed, case index, input, and violated rule. Their
      seven-interval adjacency counterexample was not minimized: replayability
      was provided, shrinking was not.
    - Both suites detected input mutation, reversed-input acceptance, and the
      nil/empty contract difference. A union-only check would not establish
      these API requirements; they required explicit checks.
  ],
  reflection: [
    This round illustrates the difference between a general property and the
    cases on which it is checked. The union property is broader than any one
    example, but its generator never reaches integer-overflow conditions.
    More iterations of this bounded generator cannot remove that blind spot.
    Conversely, these examples cover only the scenarios their author selected.

    The membership oracle avoids copying the sort-and-sweep implementation,
    which reduces one source of shared mistakes. It still depends on the same
    interpretation of closed continuous intervals, and on bounded arithmetic.
    Shared agent authorship, hand-selected faults, one seed, one small subject,
    no shrinking, and no independent human review sharply limit generalization.
    Fault construction after suite authoring preserves a useful history but
    does not make this a blinded study or an equal-effort comparison.

    Passing establishes only that the recorded checks found no violation in the
    executed cases. The membership probes cover all coverage cells for each
    generated bounded input; the input combinations themselves were sampled,
    not exhaustively enumerated. The tests do not prove the full contract or
    validate the intent behind it. Nothing here establishes maintenance cost.

    A next investigation could add boundary-biased generation and an oracle
    safe at arbitrary integer endpoints, while keeping the frozen round intact.
    Another could compare the same property checks on chosen versus generated
    cases to isolate selection more closely. Neither revision has been made
    or evaluated in this round.
  ],
  related: none,
)
