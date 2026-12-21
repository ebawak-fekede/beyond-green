= Scope and motivation <scope>

Testing asks whether an implementation behaves as intended. To answer that, we
need to distinguish:

- *Intent:* the behavior we want.
- *Specification:* how we express the required or allowed behavior.
- *Implementation:* the code whose behavior we observe.

A test compares an observation from the implementation against an expectation
from the specification. *Independent sources of truth* can expose mistakes that
checks derived from the same code or reasoning would repeat. Independence is
not an absolute requirement: implementation-derived expectations can detect
behavioral changes, but do not independently establish correctness. Record the
sources, shared assumptions, and limits of the comparison.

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

== Dimensions of an approach <approach-dimensions>

We compare and combine approaches through four questions, not exclusive
categories:

+ *How do we express the intended behavior?* Examples, properties, invariants,
  models, or relationships between executions.
+ *How do we select cases or establish coverage?* Hand-picked or generated
  inputs, coverage-guided search, operation sequences, schedule exploration,
  exhaustive enumeration, or symbolic reasoning over a stated domain.
+ *What do we control, substitute, or leave real?* Time, randomness, scheduling,
  dependencies, storage, network delivery, and failures. For models and proofs,
  also state what environmental behavior is assumed or abstracted away.
+ *How do we establish whether the behavior satisfies the specification?*
  Executed assertions, result comparisons, runtime detectors, static analysis,
  model checking, or proof.

The questions are separable, not perfectly independent. A specification language
can constrain how we check a claim, and a harness limits the schedules we can
explore. State what is being evaluated: the implementation, a model, or the
tests themselves. Mutation testing evaluates the tests, for example.

Across each dimension, consider:

- *Independence and shared assumptions:* where information comes from and where
  the same mistake could appear on both sides. Independent sources are useful
  where the claim needs them, not mandatory for every useful check.
- *Cost:* effort to construct, understand, review, execute, diagnose, and
  maintain the approach, including independent expectations.
- *Strength of evidence:* what the result establishes, over which domain and
  assumptions, and what remains unchecked.
