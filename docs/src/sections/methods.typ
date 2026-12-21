= Method catalog <methods>

A running checklist of testing methods and related verification approaches to
account for. Details, measurements, and conclusions live in each experiment's
`record.typ`; this table links to the experiments that covered them via Typst
labels, e.g. `#link(<exp-id>)[exp-id]`.

These methods overlap and can be combined. “Smallest boundary” links to the
#link(<boundaries>)[boundary definitions] and is a starting point, not a restriction;
requirements such as concurrency matter separately. “Experiments” links to the
experiments that explored each method; a dash means none are recorded yet.
A link records exploration in that experiment, not complete understanding of
the method or evidence that it works equally well at every boundary.

#table(
  columns: (1.2fr, 3fr, 0.9fr, 0.8fr),
  inset: 5pt,
  align: left,
  table.header([*Method*], [*Description and distinction*], [*Smallest boundary*], [*Experiments*]),
  [Example-based testing],
  [Checks chosen cases against explicit expectations. Unlike generated cases, each scenario is selected by the author; it can check the same properties as a property-based suite.],
  [#link(<boundary-pure>)[Pure]],
  [#link(<intervals-examples-vs-properties>)[Intervals: round 1]],

  [Property-based testing],
  [Checks a general rule over inputs, commonly using generators and shrinking. Unlike individual examples, the rule describes many cases. Inputs need not be random: exhaustive enumeration can check the same property.],
  [#link(<boundary-pure>)[Pure]],
  [#link(<intervals-examples-vs-properties>)[Intervals: round 1]],

  [Coverage-guided fuzzing],
  [Uses execution feedback to steer input generation toward new behavior, unlike unguided generation. It still needs assertions or other checks to recognize incorrect results.],
  [#link(<boundary-pure>)[Pure]],
  [—],

  [Exhaustive enumeration],
  [Checks every input in a stated finite domain rather than sampling. It can use the same property or model as a generated test; its exhaustive claim ends at that domain and assumes correct, completed checks.],
  [#link(<boundary-pure>)[Pure]],
  [—],

  [Reference model (model-based)],
  [Computes expected behavior using a simpler function or state machine. Unlike another production implementation, the model prioritizes clarity; it must avoid copying the implementation's mistakes.],
  [#link(<boundary-pure>)[Pure]],
  [—],

  [Differential testing],
  [Compares implementations on the same cases. Unlike a reference-model check, it need not designate one as correct. Disagreement needs investigation; agreement can hide shared mistakes.],
  [#link(<boundary-pure>)[Pure]],
  [—],

  [Metamorphic testing],
  [Checks relationships between related runs without requiring each exact answer. A form of property testing distinguished by its cross-run checks; wrong results can still satisfy a weak relationship.],
  [#link(<boundary-pure>)[Pure]],
  [—],

  [Scripted operations],
  [Checks an author-chosen action sequence rather than isolated calls or generated sequences. Exercises history-dependent behavior, but a fixed script does not necessarily fix concurrent interleavings.],
  [#link(<boundary-single-process>)[Single-process]],
  [—],

  [Controlled time (fake clock)],
  [Advances time explicitly instead of sleeping, making timer cases faster and reproducible. Unlike full simulation, a fake clock alone does not control scheduling or external events.],
  [#link(<boundary-single-process>)[Single-process]],
  [—],

  [Generated schedules],
  [Varies execution order or interleavings, rather than only input values. Unlike a fixed script, explores alternative orders within the harness's scheduling controls.],
  [#link(<boundary-single-process>)[Single-process]],
  [—],

  [Deterministic simulation (DST)],
  [Coordinates controlled scheduling, time, randomness, and simulated I/O for replayable runs. Broader than a fake clock; replayability alone guarantees neither exhaustive exploration nor realism.],
  [#link(<boundary-single-process>)[Single-process]],
  [—],

  [Fakes vs. real dependencies],
  [Trades controllable substitutes against actual integration behavior. Unlike fakes, real components can expose mismatched environmental assumptions; neither choice supplies an oracle by itself.],
  [#link(<boundary-single-process>)[Single-process]],
  [—],

  [Fault injection],
  [Causes failures such as dropped messages or rejected writes to check recovery. Unlike mutation testing, usually changes operating conditions rather than program logic.],
  [#link(<boundary-single-process>)[Single-process]],
  [—],

  [Mutation testing],
  [Changes program logic to see whether tests notice. Unlike fault injection, evaluates test sensitivity, not recovery. Surviving changes may expose weak tests or be behaviorally equivalent.],
  [#link(<boundary-pure>)[Pure]],
  [#link(<intervals-examples-vs-properties>)[Intervals: round 1]],

  [Race detection],
  [Reports unsynchronized conflicting memory accesses during execution, even when output assertions pass. Unlike general ordering checks, targets data races, not all logical concurrency bugs.],
  [#link(<boundary-single-process>)[Single-process]],
  [—],

  [Type systems],
  [Check type-expressed constraints without sampling executions. Unlike runtime tests, can exclude classes of errors under the type system's guarantees; cannot establish requirements the types do not express.],
  [#link(<boundary-pure>)[Pure]],
  [—],

  [Model checking],
  [Explores model states and transitions against properties, rather than only enumerating function inputs. Unlike a simulation run, can systematically explore alternatives; conclusions depend on model fidelity, bounds, and completion.],
  [#link(<boundary-single-process>)[Single-process]],
  [—],

  [Formal proofs],
  [Establish stated properties under explicit assumptions without testing individual executions. Unlike finite-state exploration, need not enumerate states; still depends on the specification, assumptions, and trusted tools.],
  [#link(<boundary-pure>)[Pure]],
  [—],
)
