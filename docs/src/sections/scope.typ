= Scope and motivation <scope>

Testing asks whether an implementation behaves as intended. To answer that, we
need to distinguish:

- *Intent:* the behavior we want.
- *Specification:* how we express the required or allowed behavior.
- *Implementation:* the code whose behavior we observe.

A test checks an observation against an expectation derived from the
specification. That expectation needs some independence from the implementation:
if both share the same mistake, the test may pass incorrectly. We want to
understand how examples, properties, and models express expectations—and what
incorrect behavior they can still allow.

== Boundaries, state, and execution

A test's *boundary* determines what it can observe. We want to study
progressively broader boundaries:

- Pure computation, without mutable state or external effects.
- Shared state within one process: functions, modules, and threads.
- State coordinated across processes on one machine.
- State coordinated across machines over a network.

Execution is a separate consideration. Operations may be sequential,
interleaved within one thread, concurrent across threads, or concurrent across
processes or machines. *Order* can affect the result even when execution is
deterministic. We also want to distinguish determinism from *replayability*:
whether a particular execution can be reproduced.

These distinctions matter because a test can only expose behavior inside its
boundary and under conditions it actually exercises.

== What testing methods change

Testing methods make different choices about:

- *Situations:* hand-picked examples, generated inputs, or coverage-guided fuzzing.
- *Expectations:* exact results, properties, invariants, reference models, other
  implementations, or relationships between runs.
- *Execution:* scripted operations, controlled time, generated schedules, or
  deterministic simulation.
- *Components:* models, fakes, or real dependencies.
- *Failures and observations:* injected faults, code mutations, and tools such
  as race detectors.

These choices can be combined: a generated sequence can be checked against a
model, or a simulation can inject failures while checking invariants. We want to
understand *what each choice contributes*, what it misses, and when changing the
way a test is written is worth the cost.
