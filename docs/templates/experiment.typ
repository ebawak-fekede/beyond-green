// Copy beside an experiment's Go tests as record.typ and fill in the fields.
// This is a placeholder, not an experiment or a result.
// Use strings for id/title and Typst content [...] for the remaining fields.
// Content can contain prose, lists, tables, and links. Leave unknowns as none.
#let experiment = (
  id: none,
  title: none,
  // - What I want to understand; specific questions may emerge later.
  // - Independence, effort, or confidence goals, if relevant.
  objective: none,
  // - Program, intended behavior, boundary, and assumptions.
  subject: none,
  // - How intended behavior is expressed.
  // - How cases are selected or coverage established.
  // - What is controlled, substituted, or left real.
  // - How satisfaction of the specification is established.
  // - Expectation sources and shared assumptions, where relevant.
  approaches: none,
  // - What to try next, what changes, and what stays fixed.
  // - Constraints, budgets, and optional predictions.
  plan: none,
  // - What I actually did, including successive iterations.
  // - Revisions, runs, scenarios, commands, seeds, and artifact links.
  // - Effort measurements alongside the activities they describe.
  exploration: none,
  // - Discoveries, surprises, catches, and misses.
  // - Supporting evidence and possible explanations.
  findings: none,
  // - What I learned and what remains uncertain.
  // - Relevant independence, shared-assumption, and cost tradeoffs.
  // - Strength and limitations of evidence; changes and next questions.
  reflection: none,
  // - Links to related experiments.
  related: none,
)
