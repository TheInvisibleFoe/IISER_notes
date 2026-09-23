#import "@preview/cetz:0.3.1"
#import "@preview/physica:0.9.8": *
#import "@preview/ctheorems:1.1.3": *
#import "@preview/subpar:0.2.2"
#import "@preview/i-figured:0.2.4"
#import "@preview/equate:0.3.3": *
#import "@preview/intextual:0.1.1":*

#show: thmrules

#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#show: codly-init.with()
#codly(languages: (python: (name: "Python", color: rgb("#006699"))))


// // Alternate Link styles, have to experiment later.
// #show link: set text(navy)
// #show link: this => {
//   let show-type = "box" // "box" or "filled", see below
//   let label-color = olive
//   let default-color = eastern

//   if show-type == "box" {
//     if type(this.dest) == label {
//       // Make the box bound the entire text:
//       set text(bottom-edge: "bounds", top-edge: "bounds")
//       box(this, stroke: label-color + 1pt)
//     } else {
//       set text(bottom-edge: "bounds", top-edge: "bounds")
//       box(this, stroke: default-color + 1pt)
//     }
//   } else if show-type == "filled" {
//     if type(this.dest) == label {
//       text(this, fill: label-color)
//     } else {
//       text(this, fill: default-color)
//     }
//   } else {
//     this
//   }
// }



// After proof end, insert a QED symbol
#let qe = $suit.club.filled$

// Define theorem environments
#let theorem = thmbox(
  "theorem",
  "Theorem",
  fill: rgb("#e8e8f8"),
  stroke: rgb("#000000") + 1pt,
  radius: 0.0em,
)
#let lemma = thmbox(
  "theorem", // Lemmas use the same counter as Theorems
  "Lemma",
  fill: rgb("#efe6ff"),
)
#let corollary = thmbox(
  "corollary",
  "Corollary",
  base: "theorem", // Corollaries are 'attached' to Theorems
  fill: rgb("#f8e8e8"),
)

#let claim = thmbox(
  "claim", // Definitions use their own counter
  "Claim",
  fill: rgb("#e8f8e8"),
  stroke: rgb("#000000") + 1pt,
  radius: 0.0em,
)
#let definition = thmbox(
  "definition", // Definitions ising_honeycomb_triangularuse their own counter
  "Definition",
  fill: rgb("#e8f8e8"),
)

#let amp = thmbox(
  "assumption", // Definitions use their own counter
  "Assumption",
  fill: rgb("#ffffff"),
  stroke: rgb("#000000") + 1pt,
  radius: 0.0em,
  base:none,
)
#let result = thmbox(
  "result", // Definitions use their own counter
  "Result",
  fill: rgb("#cce5FF"),
  stroke: rgb("#000000") + 1pt,
  radius: 0.0em,
  base:none,
)
#let exercise = thmbox(
  "exercise",
  "Exercise",
  stroke: rgb("#ffaaaa") + 1pt,
  base: none, // Unattached: count globally
).with(numbering: "I") // Use Roman numerals

// Examples and remarks are not numbered
#let example = thmplain("example", "Example").with(numbering: none)
#let remark = thmbox(
  "remark",
  "Remark",
  stroke: rgb("a1111a") + 1pt,
  radius: 0.0em,
  inset: 1.5em,
).with(numbering: none)

// Proofs are attached to theorems, although they are not numbered
#let proof = thmproof(
  "proof",
  "Proof",
  base: "theorem",
)

#let solution = thmplain(
  "solution",
  "Solution",
  base: "exercise",
  inset: 0em,
).with(numbering: none)


#let app-counter = counter("app")
#let app(title) = {
  app-counter.step()
  context { heading(numbering:none, [Appendix #app-counter.display(): #title], supplement : [Appendix]) }
  // let num = context app-counter
  // label(str(num))
}
// Macros for commonly used symbols and constructs

// align* environments
#let nonum(eq) = math.equation(block: true, numbering: none, eq)

// Basic Symbols
#let ot = sym.times.o
#let xx = $bold(x)$
#let pm = sym.plus.minus
#let mp = sym.minus.plus
#let fl= $frak(L)$
#let fz= $frak(Z)$
#let infty = sym.infinity
#let int = sym.integral
#let oint = sym.integral.cont
#let to =$-->$
#let prod =$product$
#let eps = $epsilon.alt$
#let ddot(a) = $dot.double(#a)$

#let vhr = $vb(hat(r))$
#let sigx = $upright(sans(sigma))_(x)$
#let sigy = $upright(sans(sigma))_(y)$
#let sigz = $upright(sans(sigma))_(z)$
#let sigi = $upright(sans(sigma))_(i)$
#let sigj = $upright(sans(sigma))_(j)$

#let sx = $upright(sans(S))_x$
#let sy = $upright(sans(S))_y$
#let sz = $upright(sans(S))_z$

#let mU = $upright(sans(U))$
#let mL = $upright(sans(L))$
#let miz = $upright(sans(I))_(z)$
#let mix = $upright(sans(I))_(x)$
#let miy = $upright(sans(I))_(y)$
#let mi1 = $upright(sans(vb(I)))^((1))$
#let mi2 = $upright(sans(vb(I)))^((2))$
#let vI = $vb(upright(sans(I)))$
#let mm(a) = $upright(sans(#a))$

#let dU = $dd(U)$
#let dV = $dd(V)$
#let dS = $dd(S)$
#let dM = $dd(M)$
#let dA = $dd(A)$
#let dT = $dd(T)$
#let dh = $dd(h)$
#let kb = $k_B$

#let ss = $sigma$
#let aa = $alpha$
#let bb = $beta$

#let do = $Delta_omega$


// Define a macro to disable numbering in a section and exclude it
// from the outline
#let nonumber(body) = {
  set heading(numbering: none, outlined: false)
  body
}
