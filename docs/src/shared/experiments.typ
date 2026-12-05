// Experiment sections are generated from records, not separate prose.
#let render-experiments(experiments) = {
  if experiments.len() > 0 {
    heading(level: 1, [Experiments])
    for experiment in experiments {
      assert(experiment.id != none, message: "experiment id is required")
      assert(experiment.title != none, message: "experiment title is required")
      heading(level: 2, experiment.title)
      for (name, value) in (
        ("ID", experiment.id),
        ("Question", experiment.question),
        ("Hypothesis", experiment.hypothesis),
        ("Subject", experiment.subject),
      ) {
        if value != none {
          parbreak()
          strong(name + ": ")
          value
        }
      }
      for (name, values) in (
        ("Specifications", experiment.specifications),
        ("Methods", experiment.methods),
        ("Controls", experiment.controls),
        ("Faults", experiment.faults),
        ("Runs", experiment.runs),
        ("Observations", experiment.observations),
        ("Costs", experiment.costs),
        ("Conclusions", experiment.conclusions),
        ("Limitations", experiment.limitations),
        ("Artifacts", experiment.artifacts),
        ("Related records", experiment.related),
      ) {
        if values.len() > 0 {
          heading(level: 3, name)
          list(..values)
        }
      }
    }
  }
}
