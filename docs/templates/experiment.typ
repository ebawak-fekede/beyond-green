// Copy beside an experiment's Go tests as record.typ and fill in the fields.
// This is a placeholder, not an experiment or a result.
// Use strings for id/title and Typst content [...] for the remaining fields.
// Content can contain prose, lists, tables, and links. Leave unknowns as none.
#let experiment = (
  id: none,
  title: none,
  question: none, // What we want to learn.
  subject: none, // Program, specification, boundary, and assumptions.
  methods: none, // Approaches, mechanisms, and sources of expectations.
  plan: none, // Predictions, controls, budgets, and authoring conditions.
  evaluation: none, // Faults/scenarios, run details, and artifact links.
  results: none, // Catches, misses, observations, and explanations.
  costs: none, // Effort and execution costs, including independent expectations.
  conclusions: none, // Answer, learning, limitations, and next questions.
  related: none, // Links to other experiments.
)
