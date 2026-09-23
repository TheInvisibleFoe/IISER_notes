#import "../src/lib.typ": *
// Typst does not support global variables, so for now we import
// everything we need into an import file and import it here and
// for all subfiles.

// Some Macros are also defined in the import file.
#import "imports.typ": *

#show: codly-init.with()
#codly(languages: (python: (name: "Python", color: rgb("#006699"))))

// #import "@preview/zebraw:0.6.3":*
// #show: zebraw

// No idea what this does, but it seems fancy.
#show "Typst": fancy-typst
#show "LaTeX": fancy-latex

// Next line HAS to be HERE for ctheorems to work properly
#show: thmrules

// This line has to be here for intertext
#show: intertext-rule

// Sub numering with Equate
// Problems with line spacing.
// #show: equate.with(breakable: true, sub-numbering: false, number-mode: "label")

// Document type for this template
#show: tuw-thesis.with(
  header-title: "PH5114",
  lang: "en",
)
#maketitle(
  title: "PH5114: Nonequilibrium Quantum Dynamics",
  thesis-type: [Lecture Notes],
  authors: (
    (
      name: "Sabarno Saha",
      email: [#link("mailto:ss22ms037@iiserkol.ac.in")],
      supervisor: "Prof. Rangeet Bhattacharyya",
    ),
  ),
)
// #abstract[
//   #include "abstract.typ"
// ]

#set heading(numbering: "1.", supplement: [Section])
#let lec-counter = counter("lab")

#let lec(title) = {
  lec-counter.step()
  context { heading(numbering:none, [Lecture #lec-counter.display(): #title], supplement : [Lec.]) }
}

// #codly(number-format: none)

#v(2em)
#figure(
  image("assets/cartoon.jpeg",width:60%)
)

#pagebreak()
#outline(
  title: [Table of Contents(By Topic)],
  target: heading.where(supplement: [Section]),
)

#pagebreak()

#outline(
  title: [Table of Contents(By Lecture)],
  target: heading.where(supplement: [Lec.]),
)
#pagebreak()

#set math.equation(supplement:"Eq.")

#lec("Preliminaries")
#include "lec01.typ"

#pagebreak()
#lec("Hamiltonians and their Couplings")
#include "lec02.typ"

#pagebreak()
#lec("Bloch Equations")
#include "lec03.typ"
// #show: appendix
// #include "appendix.typ"
#pagebreak()
#bibliography("refs.bib")
#pagebreak()


