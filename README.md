# Beyond Green

I'm using this project to build a deeper, practical understanding of software testing and testing techniques: how different approaches work, what kinds of mistakes they catch, what they miss, and how much effort they cost.

Part of what I enjoy about writing code by hand is that it forces you to actually think through what you're building. With coding agents generating more of the code and the tests, it's easy to stop doing that and just trust a green checkmark. I want this project to help me push back on that habit—to stay engaged with how a system behaves rather than taking passing tests at face value.

> Program testing can be a very effective way to show the presence of bugs, but it is hopelessly inadequate for showing their absence.
>
> — Edsger W. Dijkstra, *Notes on Structured Programming* (EWD249)

Dijkstra's quote is useful food for thought here, not as a reason to dismiss testing, but as a prompt to be honest about what a passing run actually tells you and where its limits are.

## Scope and motivation

Testing is about checking whether code behaves as intended. It helps to keep three things separate:

- **Intent:** the behavior we actually want.
- **Specification:** how we write down the required or allowed behavior.
- **Implementation:** the code we run and observe.

A test compares an observation from the implementation against an expectation from the specification. **Independent sources of truth** can help expose mistakes that checks derived from the same code or reasoning would repeat. Independence is not an absolute requirement: implementation-derived expectations can help detect behavioral changes, but do not independently establish correctness. Record where expectations come from, which assumptions are shared, and what the comparison can support.

### Two limits worth separating

Dijkstra's warning usually gets treated as one blanket problem, but two different limits are doing the work:

- **Coverage (spec → implementation):** given a property you already thought to write down, which inputs, states, and executions did the check cover? Exhaustive enumeration can cover a stated finite domain if the checks complete correctly. Type systems, model checking, and proofs can establish particular claims under their guarantees and assumptions, rather than relying only on sampled executions.
- **Imagination (intent → spec):** did you think to ask for the right property, and do your assumptions about the world hold up? Even a proof stops here—it can verify the wrong invariant or rely on a broken assumption about the environment.

Writing a spec, model, or test by hand helps with the second limit because it forces you to surface assumptions you might otherwise leave buried. Techniques like fuzzing, mutation testing, fault injection, and differential testing help from the other side by surfacing behavior you wouldn't have thought to write down.

The point of comparing methods here is practical: under real effort constraints, what kinds of mistakes does each approach catch, what does a passing run actually rule out, and when a bug slips through, was it because the check never reached that state or because the spec never asked about it?

### Boundaries, state, and execution

A test's boundary sets what it can observe. I plan to work from simpler boundaries up to harder ones:

- Pure computation (no mutable state or external effects).
- Shared state in one process: functions, modules, and threads.
- State coordinated across processes on one machine.
- State coordinated across machines over a network.

Execution is a separate axis. Operations might run sequentially, interleaved on one thread, concurrently across threads, or across processes and machines. Order can change the outcome even when execution is deterministic. It's also worth separating determinism from replayability: whether you can actually reproduce a given run later.

## Dimensions of an approach

We compare and combine approaches through four questions, rather than assigning
each method to one exclusive category:

1. **How do we express the intended behavior?** Examples, properties, invariants,
   models, or relationships between executions.
2. **How do we select cases or establish coverage?** Hand-picked or generated
   inputs, coverage-guided search, operation sequences, schedule exploration,
   exhaustive enumeration, or symbolic reasoning over a stated domain.
3. **What do we control, substitute, or leave real?** Time, randomness,
   scheduling, dependencies, storage, network delivery, and failures. For models
   and proofs, identify what environmental behavior is assumed or abstracted away.
4. **How do we establish whether the behavior satisfies the specification?**
   Executed assertions, result comparisons, runtime detectors, static analysis,
   model checking, or proof.

These questions are separable, not perfectly independent: the way we express a
requirement can constrain how we check it, and the harness limits which schedules
we can explore. State what is being evaluated—the implementation, a model, or
the tests themselves. Mutation testing evaluates the tests, for example.

Across **each dimension**, consider:

- **Independence and shared assumptions:** what comes from a separate source,
  what is derived from the implementation, and where could the same mistake
  occur on both sides? Independent sources are useful where the claim needs
  them, not a prerequisite for every useful check.
- **Cost:** effort to construct, understand, review, run, diagnose, and maintain
  the approach, including the cost of independent expectations.
- **Strength of evidence:** what does the result establish, over which domain
  and assumptions, and what remains unchecked?

## Research process

To compare techniques fairly, each experiment uses a small shared program as a subject:

1. **Pick a subject.** Start with a pure function; later add separate subjects for state, concurrency, and wider boundaries. State whether the target of evaluation is the implementation, a model, or the tests.
2. **Write alternative specifications.** Describe the same intended behavior using examples, properties, or a reference model. Keep the intended requirements fixed even when their expression changes.
3. **Turn them into checks.** Describe each approach through the four questions above. State which answers change and which stay fixed; isolate one dimension where practical and disclose coupled changes. Inspect and reason through the checks rather than just generating and running them.
4. **Explain the checks before evaluation.** Record your current understanding, budgets, and known limitations. Predictions are optional; an unknown is a reason to explore, not a hypothesis to invent. For each dimension, consider shared assumptions, effort, and possible evidence. Explain whether independent expectations are needed for the claim.
5. **Challenge the checks.** For executable suites, verify they pass the baseline, then run them against the same faulty implementations. For static or formal approaches, record corresponding outcomes against the stated claims and assumptions rather than treating them as sampled test runs. Record detections, misses, diagnostic clarity, and costs. Investigate whether behavior was unexamined, a check too weak, the specification incomplete, or an assumption wrong; more than one can apply.
6. **Write down conclusions.** Record what you learned and compare results with any predictions. Relate differences to the dimensions changed without attributing effects to one when several changed. Record relevant tradeoffs and uncertainties; preserve evaluated revisions when adapting an approach.

### Documenting methods

For each method, record:

| Question | What to record |
| --- | --- |
| Purpose | What problem is the method meant to address? |
| Design | How does it answer the four questions above? |
| Comparison | Which dimensions change, which stay fixed, and which changes are coupled? |
| Independence | Where do expectations and assumptions come from, and is independence needed for the claim? |
| Expected value | What kinds of mistakes should it catch? |
| Absence claim | What, if anything, does a passing run rule out? |
| Cost and limits | Writing, running, maintenance, debugging, and likely blind spots. |

One cost to consider is establishing and maintaining expectations independently
of the implementation. Deriving them from existing code saves effort, but risks
making that code the specification: tests can preserve its bugs and accidental
behavior instead of detecting them. Record both the effort spent on independent
reasoning and any reliance on implementation-derived expectations. Distinguish
checks for behavioral change from checks for correctness.

For instance: property-generated inputs versus hand-picked examples checking the same property, or a reference model versus targeted assertions on the same sequence of operations.

### Designing useful comparisons

Use explicit budgets and faults tied to the advantage being claimed. Record misses and inconclusive runs alongside catches—there's not much point just proving that more tests catch more bugs.

If tests are written by an LLM, keep the model, context, tools, and budget the same across approaches. Hide the faulty implementations during authoring, and track generation, human review, and human repair costs separately. Commit suites and predictions before fault-run results; record what information the author had, since commit order alone does not establish that faults were hidden.

## Project layout

- `docs/src/main.typ` assembles the Typst research document from shared styles and sections.
- `subjects/` holds the Go subjects and experiments; Typst records live next to the test code they describe.
- `go.mod` defines the Go module (the module path is currently a placeholder).

```text
subjects/<subject>/
  <subject>.go                # Baseline code, with contract and reasoning in comments
  experiments/<comparison>/
    record.typ                # Objective, approaches, plan, exploration, findings, reflection
    suites/<test-design>/     # Go tests, one package per design
    suites/<alternative>/     # Comparison tests for the same subject
    faults/                   # Fault descriptions or patches
    runs/                     # Commands, seeds, results, and costs
```

Run `sh docs/build.sh` to build the document into `docs/build/research.pdf`. The Typst files are the canonical source; this README is just the overview and process.

Each experiment records its report as structured Typst data alongside its test code, following `docs/templates/experiment.typ`. The assembled report renders experiment sections from those records rather than duplicating them in separate prose.

Records use nine properties: `id`, `title`, `objective`, `subject`, `approaches`,
`plan`, `exploration`, `findings`, `reflection`, and `related`. Apart from
the ID and title, each accepts Typst content (prose, lists, tables, or links);
leave unknowns as `none`. Include the specification and assumptions in `subject`,
next steps and constraints in `plan`, and run artifacts in `exploration`.
Describe the four dimensions in `approaches`. Include independence, shared
assumptions, costs, and strength of evidence within the sections where they matter,
not mandatory standalone fields. An objective can be exploratory; predictions
and specific questions can develop through the work.
Subject contracts live in code comments; research reports live in Typst.

Register each new record in `docs/src/experiments.typ`. Keep comparison suites together so they share the same subject and faults, and link run artifacts from the record instead of copying them. Subjects and experiments will be added as they're chosen.

## Git conventions

### Branches

`main` stays clean; direct pushes are not allowed and all changes go through pull requests on GitHub.

Use `<classifier>/<short-kebab-case-description>` (with a real issue number only when one exists—never invent one). Classifiers reflect the work done in this repo and match pull requests:

- `subject` — adding or updating a baseline Go subject and its spec.
- `experiment` — comparison experiments (suites, faults, runs, and `record.typ`).
- `docs` — Typst layout, templates, README, and non-experiment notes.
- `bugfix` — fixing a broken baseline, test harness, build script, or record.
- `refactor` — restructuring code, suites, or Typst templates without changing results.
- `ci` — GitHub Actions workflows or automated checks.
- `chore` — repo config, dependencies, and maintenance.

For example: `subject/ringbuf`, `experiment/ringbuf-model-vs-examples`, `docs/git-conventions`.

Do not keep long-lived fault branches. Faults live as patches or descriptions inside `experiments/<comparison>/faults/` so they stay self-contained and easy to replay from `main`.

### Commits

Use `<type>(<optional-scope>): <short imperative summary>`.

- Types: `subject`, `test`, `fault`, `run`, `docs`, `fix`, `refactor`, `ci`, `chore`.
- Lower-case, imperative mood, no trailing period, ≤ 72 characters. Omit parentheses when there is no scope.
- Use the subject name as the scope when helpful:
  - `subject(ringbuf): add baseline implementation and spec`
  - `test(ringbuf): add model-based suite`
  - `fault(ringbuf): add wraparound off-by-one patch`
  - `run(ringbuf): record baseline and fault-run logs`
  - `docs(ringbuf): add experiment record and conclusions`
- Keep `test(...)` authoring commits separate from `fault(...)` and `run(...)` commits so git history preserves the separation (especially for LLM-authored tests).
- Keep generated files ignored (`docs/build/`, `*.test`, `coverage.out`). Commit plain-text run commands, seeds, and logs under `runs/`.

### Pull requests and merging

PR titles use the branch classifier: `<classifier>: <short imperative summary>` (or `<classifier>/<issue-ref>: ...` when linked to a real issue).

Before merging a PR:

1. Fetch the latest `main` and rebase the PR branch onto it. Do not merge `main` into the PR branch. If the branch was already pushed, update it with `--force-with-lease`.
2. Rerun validation on the rebased head (`go test ./...` and `sh docs/build.sh`).
3. Merge with a **merge commit** to preserve branch history. Do not squash-merge or use GitHub's rebase-merge.
