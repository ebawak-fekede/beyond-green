= Research process <process>

We compare ways of expressing and checking expected behavior, using small
programs as shared subjects.

+ *Choose a subject:* start with a pure function; later use separate subjects
  for state, concurrency, and wider boundaries. State whether the target of
  evaluation is the implementation, a model, or the tests.
+ *Write alternative specifications:* express the same intended behavior using
  examples, properties, or a reference model. Keep the intended requirements
  fixed even when their expression changes.
+ *Turn them into checks:* describe each approach through the four
  #link(<approach-dimensions>)[comparison dimensions]. State which answers change
  and which stay fixed; isolate one dimension where practical and disclose
  coupled changes. Inspect and reason through checks, including those written
  by agents, rather than only generating and running them.
+ *Explain the checks before evaluation:* write down what you currently understand
  about them, where their expectations come from, and any known limitations.
  For each dimension, consider independence, cost, and strength of evidence.
  Explain whether independent expectations are needed for the claim. Record
  budgets and keep any predictions so they can be compared with results.
  Predictions are optional; an unknown is a reason to explore, not a missing
  hypothesis to invent.
+ *Challenge them:* for executable suites, verify they pass the baseline, then
  run them against the same faulty implementations. For static or formal
  approaches, record corresponding outcomes against stated claims and
  assumptions rather than treating them as sampled executions. Record
  detections, misses, diagnostic clarity, and the cost to write,
  run, review, repair, and maintain each test. For misses, investigate whether
  the behavior was unexercised, the check was weak, the specification was
  incomplete, or an assumption was wrong. Do not force every miss into one cause.
+ *Conclude:* keep notes and conclusions alongside the experiment. Record
  what you learned, how it compared with any predictions, and what remains
  uncertain. Relate differences to the dimensions changed; do not attribute
  effects to one dimension when several changed. Record tradeoffs in independence,
  cost, and strength of evidence, within a stated domain and assumptions.

== Documenting methods

Use the experiment record to describe each method's purpose and its answers to
the four comparison questions. Across each dimension, assess independence and
shared assumptions, cost, and strength of evidence. For example, compare generated cases with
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
from detecting incorrect behavior. Independence is not a universal prerequisite:
justify the sources against the claim being made, rather than requiring a
separate oracle for every check.

For LLM-authored tests, use the same model, context, tools, and budget for each
approach. Keep faulty implementations hidden during authoring, and record
generation, human review, and human-repair costs separately. Commit suite
authoring and pre-evaluation predictions before adding fault-run results.
Separate commits preserve the sequence but do not by themselves establish that
the author never saw the faults; record what information was available.

== Structured experiment records

Each experiment keeps a structured Typst record beside its test code, using
`docs/templates/experiment.typ` as the starting point. Each record has nine
properties:

- `id`: stable identifier, also used as its Typst label.
- `title`: experiment name.
- `objective`: what we want to understand; specific questions may emerge later.
- `subject`: program, specification, boundary, assumptions, and target of evaluation.
- `approaches`: concrete designs described through the four comparison dimensions.
- `plan`: what to try next, changed/fixed dimensions, constraints, and optional predictions.
- `exploration`: what happened, including iterations, run details, effort, and artifact links.
- `findings`: discoveries, surprises, catches, misses, and possible explanations.
- `reflection`: learning, limitations, relevant tradeoffs, revisions, and next questions.
- `related`: links to other experiments.

Use strings for `id` and `title`; the remaining properties accept Typst content
containing prose, lists, tables, or links. Leave unknown values as `none` rather
than inventing results. Independence, shared assumptions, costs, and strength of
evidence belong within the sections where they matter, not mandatory separate
fields or subsections. State the scope and assumptions of any absence claim,
including the risk of preserving bugs through implementation-derived expectations.
Preserve each evaluated revision when adapting an approach after seeing results.
Keep subject contracts and reasoning in code comments rather than separate
Markdown READMEs; use Typst for research reports.

Register each record in `docs/src/experiments.typ`; the assembled report renders
experiment sections from those records rather than maintaining a separate prose
copy. Add links between records where useful; the records do not by themselves
constitute an automatically generated knowledge graph.

Link catalog entries to experiment headings using their Typst labels. A link
means the method has been explored in that experiment, not that it is fully
understood or settled across all boundaries.
