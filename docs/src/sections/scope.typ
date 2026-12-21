= Scope and motivation <scope>

Testing asks whether an implementation behaves as intended. To answer that, we
need to distinguish:

- *Intent:* the behavior we want.
- *Specification:* how we express the required or allowed behavior.
- *Implementation:* the code whose behavior we observe.

A test compares an observation from the implementation against an expectation
from the specification. We want *independent sources of truth*: deriving the
expected answer from the same code or reasoning can reproduce the same mistake.
Complete independence is not always possible. The point is to identify shared
assumptions and avoid letting the implementation define its own correctness.

== Two limits worth separating

- *Coverage (spec → implementation):* given a property we wrote down, which
  inputs, states, and executions did the check cover? Exhaustive enumeration
  can cover a stated finite domain if the checks complete correctly. Types,
  model checking, and proofs can establish particular claims under their
  guarantees and assumptions, rather than relying only on sampled executions.
- *Imagination (intent → spec):* did we ask for the right properties, and do our
  assumptions match reality? A proof can establish a property that misses what
  we needed, or depend on assumptions the real environment does not satisfy.

Writing a spec, model, or test by hand can expose assumptions we would otherwise
leave buried. Fuzzing, fault injection, and differential testing can reveal
behavior we did not anticipate; mutation testing can reveal weaknesses in our
checks. None guarantees that we considered every requirement.

The practical question is which approaches help with these limits for the effort
spent. When a bug slips through, investigate whether the relevant behavior was
never exercised, the check was too weak, the specification missed a requirement,
or an assumption was wrong. More than one can apply.

== Boundaries, state, and execution <boundaries>

A test's *boundary* determines what it can observe. We want to study
progressively broader boundaries:

=== Pure <boundary-pure>

Computation without mutable state or external effects.

=== Single-process <boundary-single-process>

Shared state within one process: functions, modules, and threads.

=== Multi-process <boundary-multi-process>

State coordinated across processes on one machine.

=== Distributed <boundary-distributed>

State coordinated across machines over a network.

=== Execution

Execution is a separate consideration. Operations may be sequential,
interleaved within one thread, concurrent across threads, or concurrent across
processes or machines. *Order* can affect the result even when execution is
deterministic. We also want to distinguish determinism from *replayability*:
whether a particular execution can be reproduced.

These distinctions matter because a test can only expose behavior inside its
boundary and under conditions it actually exercises.

== Combining methods

Methods are not competing packages we must choose between wholesale. We can check
the same property on hand-picked, generated, or exhaustively enumerated inputs.
A generated operation sequence can be checked against a reference model; a
deterministic simulation can inject faults while checking invariants.

The #link(<methods>)[method catalog] tracks the approaches we want to explore.
Comparisons should identify what each added piece contributes, what it misses,
and whether the extra work is worthwhile.
