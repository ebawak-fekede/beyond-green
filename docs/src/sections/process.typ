= Research process <process>

We compare ways of expressing and checking expected behavior, using small
programs as shared subjects.

+ *Choose a subject:* start with a pure function; later use separate subjects
  for state, concurrency, and wider boundaries.
+ *Write alternative specifications:* express the same intended behavior using
  examples, properties, or a reference model.
+ *Turn them into tests:* vary one choice at a time where practical. Keep the
  specification fixed when comparing case selection, or the cases fixed when
  comparing checks. Inspect and reason through specs and tests, including those
  written by agents, rather than only generating and running them.
+ *Explain the checks before evaluation:* write down what they establish, where
  their expectations come from, which assumptions they share with the
  implementation, and which mistakes you expect them to miss. Keep these
  predictions so they can be compared with the results.
+ *Challenge them:* run the tests against the same faulty implementations. A
  test must pass on the correct baseline before it receives credit for detecting
  a fault. Record catches, misses, diagnostic clarity, and the cost to write,
  run, review, repair, and maintain each test. For misses, investigate whether
  the behavior was unexercised, the check was weak, the specification was
  incomplete, or an assumption was wrong. Do not force every miss into one cause.
+ *Conclude:* keep notes and conclusions alongside the experiment. Record what
  the comparison showed, how it compared with the predictions, and what remains
  uncertain. State what a passing run rules out, within which domain and under
  which assumptions.

== Documenting methods

Use the experiment record to describe each method's purpose, mechanism,
comparison, expected value, costs, and limits, including the source of its
expectations and what a passing run establishes. For example, compare generated cases with
hand-picked examples that check the same property; compare a reference model
with targeted assertions using the same operation sequences.

== Designing useful comparisons

Compare plausible approaches using explicit budgets and faults relevant to the
claimed advantage. Record misses and inconclusive results as well as successes;
avoid merely demonstrating that more tests catch more bugs. State the budget
before evaluation and record both authoring effort and execution cost.

*Cost of independent expectations:* record the effort needed to derive, review,
and maintain expectations separately from the implementation. Reading expected
behavior off existing code can save work, but risks making the implementation
the specification: tests may preserve its bugs and accidental behavior rather
than detect them. Note where expectations depend on the implementation and what
independent reasoning supports them. Treat this as a limitation on the evidence,
not just a saving in authoring time; distinguish detecting behavioral change
from detecting incorrect behavior.

For LLM-authored tests, use the same model, context, tools, and budget for each
approach. Keep faulty implementations hidden during authoring, and record
generation, human review, and human-repair costs separately. Commit suite
authoring and pre-evaluation predictions before adding fault-run results.
Separate commits preserve the sequence but do not by themselves establish that
the author never saw the faults; record what information was available.

== Structured experiment records

Each experiment keeps a structured Typst record beside its test code, using
`docs/templates/experiment.typ` as the starting point. Each record has eleven
properties:

- `id`: stable identifier, also used as its Typst label.
- `title`: experiment name.
- `question`: what we want to learn.
- `subject`: program, specification, boundary, and assumptions.
- `methods`: approaches, how they work, and sources of expectations.
- `plan`: pre-evaluation predictions, controls, budgets, and authoring conditions.
- `evaluation`: faults or scenarios, run details, and links to reproducible artifacts.
- `results`: catches, misses, observations, and explanations.
- `costs`: effort and execution costs, including independent expectations.
- `conclusions`: answer to the question, learning, limitations, and next questions.
- `related`: links to other experiments.

Use strings for `id` and `title`; the remaining properties accept Typst content
containing prose, lists, tables, or links. Leave unknown values as `none` rather
than inventing results. Compare predictions with results in `conclusions` and
state the scope and assumptions of any absence claim there, including the risk
of preserving bugs through implementation-derived expectations.

Register each record in `docs/src/experiments.typ`; the assembled report renders
experiment sections from those records rather than maintaining a separate prose
copy. Add links between records where useful; the records do not by themselves
constitute an automatically generated knowledge graph.

Link catalog entries to experiment headings using their Typst labels. A link
means the method has been explored in that experiment, not that it is fully
understood or settled across all boundaries.
