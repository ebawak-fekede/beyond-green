= Method catalog <methods>

A running checklist of testing methods and related verification approaches to
account for. Details, measurements, and conclusions live in each experiment's
`record.typ`; this table only tracks which methods exist on the radar and
links to the experiments that covered them (via Typst labels, e.g. `#link(<exp-id>)[exp-id]`).

#table(
  columns: (1.6fr, 1.2fr, 0.9fr),
  inset: 6pt,
  align: left,
  [*Method*], [*Category*], [*Accounted for*],
  [Example-based testing], [Situations / Expectations], [No],
  [Property-based testing], [Situations / Expectations], [No],
  [Coverage-guided fuzzing], [Situations], [No],
  [Exhaustive enumeration], [Situations], [No],
  [Reference model (model-based)], [Expectations], [No],
  [Differential testing], [Expectations], [No],
  [Metamorphic testing], [Expectations], [No],
  [Scripted operations], [Execution], [No],
  [Controlled time (fake clock)], [Execution], [No],
  [Generated schedules], [Execution], [No],
  [Deterministic simulation (DST)], [Execution], [No],
  [Fakes vs. real dependencies], [Components], [No],
  [Fault injection], [Failures & observations], [No],
  [Mutation testing], [Failures & observations], [No],
  [Race detection], [Failures & observations], [No],
  [Type systems], [Static / formal], [No],
  [Model checking], [Static / formal], [No],
  [Formal proofs], [Static / formal], [No],
)
