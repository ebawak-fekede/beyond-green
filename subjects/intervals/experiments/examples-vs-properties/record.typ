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
  exploration: none,
  findings: none,
  reflection: none,
  related: none,
)
