= Research process <process>

We compare ways of expressing and checking expected behavior, using small
programs as shared subjects.

+ *Choose a subject:* start with a pure function; later use separate subjects
  for state, concurrency, and wider boundaries.
+ *Write alternative specifications:* express the same intended behavior using
  examples, properties, or a reference model.
+ *Turn them into tests:* vary one choice at a time where practical. Keep the
  specification fixed when comparing case selection, or the cases fixed when
  comparing checks.
+ *Challenge them:* run the tests against the same faulty implementations. A
  test must pass on the correct baseline before it receives credit for detecting
  a fault. Record catches, misses, diagnostic clarity, and the cost to write,
  run, and maintain each test.
+ *Conclude:* keep notes and conclusions alongside the experiment. Record what
  the comparison showed and what remains uncertain.

== Documenting methods

Each method gets a note covering its purpose, mechanism, comparison, expected
value, costs, and limits. For example, compare property-generated cases with
hand-picked examples that check the same property; compare a reference model
with targeted assertions using the same operation sequences.

== Designing useful comparisons

Compare plausible approaches using explicit budgets and faults relevant to the
claimed advantage. Record misses and inconclusive results as well as successes;
avoid merely demonstrating that more tests catch more bugs.

For LLM-authored tests, use the same model, context, tools, and budget for each
approach. Keep faulty implementations hidden during authoring, and record
generation and human-repair costs separately.

== Structured experiment records

Each experiment keeps a structured Typst record beside its test code, using
`docs/templates/experiment.typ` as the starting point. Record the question,
hypothesis, subject, specifications, methods, comparison controls, faults, runs,
observations, costs, conclusions, and limitations. Link to reproducible artifacts
where appropriate; leave unknown values as `none` rather than inventing results.

Register each record in `docs/src/experiments.typ`; the assembled report renders
experiment sections from those records rather than maintaining a separate prose
copy. Add links between records where useful; the records do not by themselves
constitute an automatically generated knowledge graph.
