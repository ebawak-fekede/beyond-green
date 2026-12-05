# Beyond Green

## Preamble

Testing helps us find out whether code behaves as intended. Automated tests exercise the code and check its behavior, providing evidence of correctness and helping uncover bugs.

This research explores different ways to write automated tests for code and systems. I want to understand what makes each method work, which problems it is suited to, and what value it provides relative to the effort and cost involved. The goal is to find approaches that give us the most useful evidence of correctness for the resources spent.

## Scope and motivation

Testing asks whether an implementation behaves as intended. To answer that, we need to distinguish:

- **Intent:** the behavior we want.
- **Specification:** how we express the required or allowed behavior.
- **Implementation:** the code whose behavior we observe.

A test checks an observation against an expectation derived from the specification. That expectation needs some independence from the implementation: if both share the same mistake, the test may pass incorrectly. We want to understand how examples, properties, and models express expectations—and what incorrect behavior they can still allow.

### Boundaries, state, and execution

A test's **boundary** determines what it can observe. We want to study progressively broader boundaries:

- Pure computation, without mutable state or external effects.
- Shared state within one process: functions, modules, and threads.
- State coordinated across processes on one machine.
- State coordinated across machines over a network.

Execution is a separate consideration. Operations may be sequential, interleaved within one thread, concurrent across threads, or concurrent across processes or machines. **Order** can affect the result even when execution is deterministic. We also want to distinguish determinism from **replayability**: whether a particular execution can be reproduced.

These distinctions matter because a test can only expose behavior inside its boundary and under conditions it actually exercises.

### What testing methods change

Testing methods make different choices about:

- **Situations:** hand-picked examples, generated inputs, or coverage-guided fuzzing.
- **Expectations:** exact results, properties, invariants, reference models, other implementations, or relationships between runs.
- **Execution:** scripted operations, controlled time, generated schedules, or deterministic simulation.
- **Components:** models, fakes, or real dependencies.
- **Failures and observations:** injected faults, code mutations, and tools such as race detectors.

These choices can be combined: a generated sequence can be checked against a model, or a simulation can inject failures while checking invariants. We want to understand **what each choice contributes**, what it misses, and when changing the way a test is written is worth the cost.

## Research process

We compare ways of expressing and checking expected behavior, using small programs as shared subjects.

1. **Choose a subject:** start with a pure function; later use separate subjects for state, concurrency, and wider boundaries.
2. **Write alternative specifications:** express the same intended behavior using examples, properties, or a reference model.
3. **Turn them into tests:** vary one choice at a time where practical. Keep the specification fixed when comparing case selection, or the cases fixed when comparing checks.
4. **Challenge them:** run the tests against the same faulty implementations. A test must pass on the correct baseline before it receives credit for detecting a fault. Record catches, misses, diagnostic clarity, and the cost to write, run, and maintain each test.
5. **Conclude:** keep notes and conclusions alongside the experiment. Record what the comparison showed and what remains uncertain.

### Documenting methods

Each method gets a note covering:

| Question | What to record |
| --- | --- |
| Purpose | What problem is the method meant to address? |
| Mechanism | How does it choose cases, express expectations, or control execution? |
| Comparison | Which alternative will we compare it against, and what stays fixed? |
| Expected value | Which kinds of mistakes might it expose? |
| Cost and limits | Writing, running, maintenance, diagnosis, and likely blind spots. |

For example, compare property-generated cases with hand-picked examples that check the same property; compare a reference model with targeted assertions using the same operation sequences.

### Designing useful comparisons

Compare plausible approaches using explicit budgets and faults relevant to the claimed advantage. Record misses and inconclusive results as well as successes; avoid merely demonstrating that more tests catch more bugs.

For LLM-authored tests, use the same model, context, tools, and budget for each approach. Keep faulty implementations hidden during authoring, and record generation and human-repair costs separately.

## Project layout

- `docs/src/main.typ` assembles the Typst research document from shared styles and sections.
- `subjects/` contains Go subjects and experiments; structured Typst records live beside the test code they describe.
- `go.mod` defines the Go module. Its module path is a placeholder.

```text
subjects/<subject>/
  <subject>.go                # Baseline Go code
  README.md                   # Intended behavior and boundary
  experiments/<comparison>/
    record.typ                # Structured hypothesis, methods, results, conclusions
    suites/<test-design>/     # Go tests, one package per design
    suites/<alternative>/     # Comparison tests for the same subject
    faults/                   # Fault descriptions or patches
    runs/                     # Commands, seeds, results, and costs
```

Build the document with `sh docs/build.sh`; the generated PDF is `docs/build/research.pdf`. Typst sources are the research document's canonical source. This README retains the agreed project overview and process.

Each experiment must record its report as structured Typst data beside its test code, following `docs/templates/experiment.typ`. Experiment sections in the assembled report must be rendered from those records, rather than maintained as separate prose. No experiment records exist yet.

Register each record in `docs/src/experiments.typ`. Keep comparison suites together so they use the same subject and faults; link run artifacts from the record instead of duplicating them. Individual subjects and experiments will be added after they are chosen.
