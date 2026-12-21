#import "shared/styles.typ": document-style
#import "shared/experiments.typ": render-experiments
#import "experiments.typ": experiments
#show: document-style

#align(center + horizon)[
  #text(size: 26pt, weight: "bold")[Beyond Green]
  #v(12pt)
  A working document on specifications, testing methods, and their value.
]

#pagebreak()
#outline(title: [Contents], depth: 2)
#pagebreak()

#include "sections/preamble.typ"
#include "sections/scope.typ"
#include "sections/methods.typ"
#include "sections/process.typ"
#include "sections/development.typ"

#render-experiments(experiments)
