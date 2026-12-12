#set page(width: auto, height: auto, margin: 1cm)
#import "@preview/fletcher:0.6.0" as fletcher: diagram, edge, node

#let io = text(red)[io] // ionian (major)
#let ae = text(blue)[ae] // aeolian (minor)
#let mi = text(green)[mi] // mixolydian (dominant)
#let hd = text(purple)[hd] // half diminished

#let diatonic = node.with(stroke: .5pt)
#let nondiatonic = node.with(stroke: (dash: "dotted", thickness: .5pt))

#diagram(
  diatonic((0, 0), [c #io], name: <c_io>),
  diatonic((1, 0), [f #io], name: <f_io>),
  diatonic((1, 1), [g #mi], name: <g_mi>),
  edge(<c_io>, <f_io>, marks: "->"),
  edge(<f_io>, <g_mi>, marks: "=>"),
  edge(<g_mi>, <c_io>, marks: "==>"),

  diatonic((-1, 0), [a #ae], name: <a_ae>),
  diatonic((2, 0), [d #ae], name: <d_ae>),
  diatonic((0, 1), [e #ae], name: <e_ae>),

  diatonic((2, 1), [b #hd], name: <b_hd>),

  edge(<c_io>, <a_ae>, label: "t", marks: ".."),
  edge(<f_io>, <d_ae>, label: "s", marks: ".."),
  edge(<g_mi>, <e_ae>, label: "d", marks: ".."),
  edge(<c_io>, <e_ae>, label: "t", marks: ".."),
  edge(<g_mi>, <b_hd>, label: "d", marks: ".."),
  edge(<d_ae>, <b_hd>, label: "s", marks: ".."),

  diatonic((2, -2), [e #ae], name: <e_ae1>),
  nondiatonic((2, -1), [a #mi], name: <a_mi>),
  edge(<e_ae1>, <a_mi>, marks: "=>"),
  edge(<a_mi>, <d_ae>, marks: "==>"),

  nondiatonic((0, 3), [f♯ #ae], name: <f_sharp_ae>),
  nondiatonic((0, 2), [b #mi], name: <b_mi>),
  edge(<f_sharp_ae>, <b_mi>, marks: "=>"),
  edge(<b_mi>, <e_ae>, marks: "==>"),

  nondiatonic((1, -2), [g #ae], name: <g_ae>),
  nondiatonic((1, -1), [c #mi], name: <c_mi>),
  edge(<g_ae>, <c_mi>, marks: "=>"),
  edge(<c_mi>, <f_io>, marks: "==>"),

  nondiatonic((1, 2), [d #mi], name: <d_mi>),
  edge(<a_ae>, (rel: (0, 4)), (rel: (2, 0)), <d_mi>, marks: "=>"),
  edge(<d_mi>, <g_mi>, marks: "==>"),

  nondiatonic((-1, -2), [b #ae], name: <b_ae>),
  nondiatonic((-1, -1), [e #mi], name: <e_mi>),
  edge(<b_ae>, <e_mi>, marks: "=>"),
  edge(<e_mi>, <a_ae>, marks: "==>"),

  nondiatonic((2, 2), [d♭ #mi], name: <d_flat_mi>),
  edge(<d_flat_mi>, <g_mi>, label: "tritone", marks: "..", label-angle: auto),
)
