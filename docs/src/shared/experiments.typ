// Experiment sections are generated from records, not separate prose.
#let render-experiments(experiments) = {
  if experiments.len() > 0 {
    heading(level: 1, [Experiments])
    for experiment in experiments {
      assert(experiment.id != none, message: "experiment id is required")
      assert(experiment.title != none, message: "experiment title is required")
      [#heading(level: 2, experiment.title)#label(experiment.id)]
      parbreak()
      strong("ID: ")
      experiment.id
      for (name, value) in (
        ("Question", experiment.question),
        ("Subject", experiment.subject),
        ("Methods", experiment.methods),
        ("Plan", experiment.plan),
        ("Evaluation", experiment.evaluation),
        ("Results", experiment.results),
        ("Costs", experiment.costs),
        ("Conclusions", experiment.conclusions),
        ("Related experiments", experiment.related),
      ) {
        if value != none {
          heading(level: 3, name)
          value
        }
      }
    }
  }
}
