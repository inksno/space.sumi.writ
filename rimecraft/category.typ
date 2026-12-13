#import "_common.typ": (
  definition, domain, exists, forall, horizontal, initial, invert, ja, map, morphisms, objects, ruby, template,
  terminal, vertical,
)
#show: template
#show: ja
#set document(title: "圈")

#import "@preview/cetz:0.5.2"
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#let edge = edge.with(marks: "->", label-sep: 1pt)

#import "@preview/drawstring:0.1.0": *
#let string-diagram = string-diagram.with(style: (direction: "down"))
#let process = process.with(fill: none)

#set table(
  columns: 2,
  stroke: none,
  align: (right, center),
)

#title()

#definition[圈][
  以下が#emph[圈]を定める.
  - #emph[對象]の類$C objects$.
    - $a∈C objects$を$a∈C$とも書く.
  - 各$a,b∈C$に#emph[射]の集合$morphisms(a, b, category: C)$または$morphisms(a, b)$.
    - $f∈b^a$を$a->^f b$とも書く.
    $
      #string-diagram(serial(wire($a$), process($f$), wire($b$)))
    $

  - 各$a,b,c∈C$に#emph[合成]$vertical:morphisms(a, b) times morphisms(b, c)->morphisms(, c)$.
  - #emph[結合律]$(f vertical g) vertical h = f vertical (g vertical h)$
    $
      #string-diagram(serial(wire($a$), process($f$), wire($b$, length: 2), process($g vertical h$), wire($d$, length: 2)))
      =
      #string-diagram(serial(wire($a$), process($f$), wire($b$), process($g$), wire($c$), process($h$), wire($d$)))
      =
      #string-diagram(serial(wire($a$, length: 2), process($f vertical g$), wire($c$, length: 2), process($h$), wire($d$)))
    $

  - 各$a∈C$に恆等射$a->^(1_a)a$.
  - 各$a->^f b$に#emph[吸収律]$1_a vertical f = f = f vertical 1_b$
  $
    #string-diagram(serial(wire($a$), process($1_a$, stroke: (dash: "dashed")), wire($a$), process($f$), wire($b$)))
    =
    #string-diagram(serial(wire($a$, length: 2), process($f$), wire($b$, length: 2)))
    =
    #string-diagram(serial(wire($a$), process($f$), wire($b$), process($1_b$, stroke: (dash: "dashed")), wire($b$)))
  $
]

#definition[同型][
  $
    f:a->b\
    g:b->a\
    f vertical g = 1_a\
    g vertical f = 1_b\
  $
  なら$a,b$は#emph[#ruby[isomorphic][同型]].
  $a≅^f_g b$.
  $f,g$は#emph[#ruby[isomorphism][同型射]].
  $f invert_vertical=g$は$f$の#emph[#ruby[inverse][逆射]].
  $
    #string-diagram(serial(wire($a$), process($f$), wire($b$), process($g$), wire($a$)))
    =
    #string-diagram(wire($a$, length: 5)),space.quad
    #string-diagram(serial(wire($b$), process($g$), wire($a$), process($f$), wire($b$)))
    =
    #string-diagram(wire($b$, length: 5))
  $
]

#definition[亞群][
  任意の射に逆射が存在せば圈は#emph[#ruby[groupoid][亞群]].
]

#definition[函手][
  $C,D$は圈なれ.
  $
                 a∈C & => a F∈D \
    (f vertical g) F & = (f F) vertical (g F) \
               1_a F & = 1_(a F) \
         a_0->^f a_1 & => a_0 F->^(f F) a_1 F
  $
  なら$F$は$C$から$D$への#emph[函手]. $C->^F D$.

  $
    #string-diagram(parallel(serial(wire($a$), process($f$), wire($b$), process($g$), wire($c$)), wire($F$, length: 3)))
    =
    #string-diagram(serial(wire($a F$), process($f F$), wire($b F$), process($g F$), wire($c F$)))
  $
]

#definition[恆等函手][
  $
    a 1_C & = a \
    f 1_C & = f
  $
  は恆等函手$C->^(1_C) C$を定める.

  $
    #string-diagram(wire($1_C$, stroke: (dash: "dashed")))
  $
]

#definition[合成函手][
  $C,D,E$は圈なれ.
  $C->^F D->^G E$なれ.
  $
    a (F horizontal G) & = (a F)G \
    f (F horizontal G) & = (f F)G
  $
  は$C->^(F horizontal G)E$を定める.

  $
    #string-diagram(parallel(wire($F$), wire($G$)))
    =#string-diagram(wire($F horizontal G$))
  $
]

#definition[自然變換][
  $C,D$は圈なれ.
  $C->^(F,G)D$なれ.
  $a∈C & => a F->^(a α)a G$なれ.
  $
    f α=(f F) vertical (b α)=(a α) vertical (f G)
  $
  なら$α$は$F$から$G$への#emph[自然變換]. $F->^α G$.

  $
    #string-diagram(serial(wire($a F$), process($f F$), wire($b F$), process($b α$), wire($b G$)))
    =#string-diagram(parallel(serial(wire($a$), process($f$), wire($b$, length: 3)), serial(wire($F$, length: 3), process($α$), wire($G$))))
    =#string-diagram(parallel(serial(wire($a$, length: 2), process($f$), wire($b$, length: 2)), serial(wire($F$, length: 2), process($α$), wire($G$, length: 2))))
    =#string-diagram(parallel(serial(wire($a$, length: 3), process($f$), wire($b$)), serial(wire($F$), process($α$), wire($G$, length: 3))))
    = #string-diagram(serial(wire($a F$), process($a α$), wire($a G$), process($f G$), wire($b G$)))
  $
]

#definition[恆等自然變換][
  $
    a 1_F & = 1_(a F) \
  $
  は恆等自然變換$F->^(1_F) F$を定める.

  $
    #string-diagram(serial(wire($F$), process($1_F$, stroke: (dash: "dashed")), wire($F$)))
  $
]

#definition[垂直合成][
  $
    C stretch(->)^(F->^α G->^β H)D \
    a (α vertical β) = (a α) vertical (a β)
  $
  は#emph[垂直合成]$F stretch(->)^(α vertical β)H$を定める.

  $
    #string-diagram(serial(wire($F$), process($α$), wire($G$), process($β$), wire($H$)))
    =#string-diagram(serial(wire($F$, length: 2), process($α vertical β$), wire($G$, length: 2)))
  $
]

#definition[水平合成][
  $
    C stretch(->)^(F_0->^α F_1) D stretch(->)^(G_0->^β G_1)E \
    a (α horizontal β) = ((a α)G_0) vertical ((a F_1) β)= ((a F_0)β) vertical ((a α)G_1)
  $
  は#emph[水平合成]$F_0 horizontal G_0 stretch(->)^(α horizontal β)F_1 horizontal G_1$を定める.

  $
    α horizontal F = α horizontal 1_F \
    F horizontal α = 1_F horizontal α \
  $
  と定める.

  $
    #string-diagram(parallel(
      serial(wire($F_0$, length: 3), process($α$), wire($F_1$)),
      serial(wire($G_0$), process($β$), wire($G_1$, length: 3)),
    ))
    =
    #string-diagram(serial(wire($F_0 horizontal G_0$), process($F_0 horizontal β$), wire($F_0 horizontal G_1$), process($α horizontal G_1$), wire($F_1 horizontal G_1$)))
    =#string-diagram(serial(wire($F_0 horizontal G_0$, length: 2), process($α horizontal β$), wire($F_1 horizontal G_1$, length: 2)))
    =#string-diagram(serial(wire($F_0 horizontal G_0$), process($α horizontal G_0$), wire($F_1 horizontal G_0$), process($F_1 horizontal β$), wire($F_1 horizontal G_1$)))
    =
    #string-diagram(parallel(
      serial(wire($F_0$), process($α$), wire($F_1$, length: 3)),
      serial(wire($G_0$, length: 3), process($β$), wire($G_1$)),
    ))
  $
]

#definition[函手圈][
  $
    C->^F D & => F∈D^C \
    F->^α G & => α∈morphisms(F, G, category: D^C)
  $
  は$C,D$の函手圈$D^C$を定める.
]

#grid(
  columns: 2,
  gutter: 1em,
  definition[普遍射][
    $
      b∈D \
      C->^F D \
      b->^g a F \
      morphisms(b, (a'F)) forall_g' morphisms(a, a') exists^1_F g'=g vertical f F
    $
    なら$g$は$b$から$F$への#emph[普遍射].

    $
      #string-diagram(serial(wire($b$), process($forall_g'$), unbundle, parallel(wire($a'$), wire($F$, length: 3))))
      =#string-diagram(serial(wire($b$), process($g$), unbundle, parallel(
        serial(wire($a$), process($exists^1_F$), wire($a'$)),
        wire($F$),
      )))
    $
  ],
  definition[餘普遍射][
    $
      b∈D \
      C->^F D \
      b->^g a F \
      morphisms(a'F, b) forall_g' morphisms(a', a) exists^1_F g'= (f F)vertical g
    $
    なら$g$は$F$から$b$への#emph[餘普遍射].
    $
      #string-diagram(serial(parallel(wire($a'$), wire($F$, length: 3)), bundle, process($forall_(g')$), wire($b$)))
      =#string-diagram(serial(
        parallel(serial(wire($a'$), process($exists^1_F$), wire($a$)), wire($F$)),
        bundle,
        process($g$),
        wire($b$),
      ))
    $
  ],
)

#definition[自然同型][
  各$a in C objects$に$a F≅^(a α) a G$なら$α$は$F$から$G$への#emph[自然同型].
  $F≅^α G$.
]

#definition[隨伴][
  #align(center, table(
    columns: 2,
    emph[餘隨伴函手], $C->^F D$,
    emph[隨伴函手], $D->^G C$,
    emph[單位], $1_C->^α F horizontal G$,
    emph[餘單位], $G horizontal F->^β 1_D$,
    emph[之字律], $(α horizontal F) vertical (F horizontal β) = 1_F$,
    emph[餘之字律], $(G horizontal α) vertical (β horizontal G) = 1_G$,
  ))
  は#emph[隨伴]を定める.
  $F tack.l^α_β G$.

  $
    #box(baseline: horizon, diagram(
      node((0, 0), $α$, shape: rect, stroke: black, name: <a>),
      node((rel: (1, 1), to: <a>), $β$, shape: rect, stroke: black, name: <b>),

      edge(<a>, (rel: (0, -1)), label: $1_C$, marks: (), dash: "dotted"),
      edge(<a>, (rel: (0, 2)), label: $F$, marks: (), label-side: left),
      edge(<a>, <b>, label: $G$, marks: ()),
      edge(<b>, (rel: (0, -2)), label: $F$, marks: ()),
      edge(<b>, (rel: (0, 1)), label: $1_D$, marks: (), dash: "dotted", label-side: left),
    ))
    space.quad & =space.quad
                 #box(baseline: horizon, diagram(
                   node((0, 0), $1_F$, shape: rect, stroke: (dash: "dotted"), name: <1>),
                   edge(<1>, (rel: (0, -1)), label: $F$, marks: ()),
                   edge(<1>, (rel: (0, 1)), label: $F$, marks: (), label-side: left),
                 )) \
    #box(baseline: horizon, diagram(
      node((0, 0), $β$, shape: rect, stroke: black, name: <b>),
      node((rel: (1, -1), to: <b>), $α$, shape: rect, stroke: black, name: <a>),

      edge(<b>, (rel: (0, -2)), label: $G$, marks: ()),
      edge(<b>, <a>, label: $F$, marks: (), label-side: right),
      edge(<a>, (rel: (0, -1)), label: $1_C$, marks: (), dash: "dotted"),
      edge(<b>, (rel: (0, 1)), label: $1_D$, marks: (), dash: "dotted", label-side: left),
      edge(<a>, (rel: (0, 2)), label: $G$, marks: (), dash: "dotted", label-side: left),
    ))
    space.quad & =space.quad
                 #box(baseline: horizon, diagram(
                   node((0, 0), $1_G$, shape: rect, stroke: (dash: "dotted"), name: <1>),
                   edge(<1>, (rel: (0, -1)), label: $G$, marks: ()),
                   edge(<1>, (rel: (0, 1)), label: $G$, marks: (), label-side: left),
                 ))
  $
]

#definition[極限][
  $
                                & C->^Δ C^I \
    a∈C objects, i∈I objects => & i(a Δ) =a \
     a∈C objects,i_0->^p i_1 => & p(a Δ) = 1_a \
                 a_0->^f a_1 => & a_0Δ->^(f Δ)a_1Δ \
    a_0->^f a_1, i∈I objects => & i (f Δ) = f \
  $
  と定める.

  $Δ$から$F$への餘普遍射$a Δ->^α F$は$F$の#emph[極限].

  #figure(diagram(
    node((0, -.5), $C$),
    node((0, 0), $a$, name: <a>),
    node((0, 1), $a'$, name: <a1>),
    edge(<a1>, <a>, label: $f$, marks: "..>", label-side: left),

    node((1, -.5), $C^I$),
    node((1, 0), $a Δ$, name: <Fa>),
    node((1, 1), $a'Δ$, name: <Fa1>),
    node((2, 0), $F$, name: <b>),
    edge(<Fa1>, <Fa>, label: $f Δ$, marks: "..>", label-side: left),
    edge(<Fa1>, <b>, label: $forall_α'$, label-side: right),
    edge(<Fa>, <b>, label: $α$),
  ))

  $
    #string-diagram(serial(parallel(wire($a'$), wire($Δ$, length: 3)), bundle, process($forall_(α')$), wire($F$)))
    =#string-diagram(serial(
      parallel(serial(wire($a'$), process($exists^1_f$), wire($a$)), wire($Δ$)),
      bundle,
      process($α$),
      wire($F$),
    ))
  $
]

#let categorySet = $op("set")$
#definition[射函手][
  $a∈C$なら
  $
              C & ->^morphisms(s, □) categorySet \
    overline(C) & ->^morphisms(□, t) categorySet \
  $
]

#let associator = $op(α)$
#let unitor0 = $op(ε_0)$
#let unitor1 = $op(ε_1)$
#definition[單群圈][
  $
    C times C & ->^⊗ C \
            1 & in C \
      (a⊗b)⊗c & ≅^(vec(a, b, c)associator) a⊗(b⊗c) \
          1⊗a & ≅^(a unitor0) a \
          a⊗1 & ≅^(a unitor1) a \
  $
  #grid(
    columns: 2,
    gutter: 1em,
    align: horizon,
    diagram(
      node((0, 0), $(a⊗(b⊗c))⊗d$, name: <lr>),
      node((0, 1), $((a⊗b)⊗c)⊗d$, name: <ll>),
      node((2, 0), $a⊗((b⊗c)⊗d)$, name: <rl>),
      node((0, 2), $(a⊗b)⊗(c⊗d)$, name: <c>),
      node((2, 2), $a⊗(b⊗(c⊗d))$, name: <rr>),
      edge(<ll>, <lr>, label: $vec(a, b, c)associator⊗1_d$, label-side: left),
      edge(<lr>, <rl>, label: $vec(a, b⊗c, d)associator$),
      edge(<ll>, <c>, label: $vec(a⊗b, c, d)associator$),
      edge(<c>, <rr>, label: $vec(a, b, c⊗d)associator$),
      edge(<rl>, <rr>, label: $1_a⊗vec(b, c, d)associator$, label-side: left),
    ),
    diagram(
      node((0, 0), $(a⊗1)⊗b$, name: <l>),
      node((0, 1), $a⊗(1⊗b)$, name: <r>),
      node((2, .5), $a⊗b$, name: <c>),
      edge(<l>, <r>, label: $vec(a, 1, b)associator$),
      edge(<l>, <c>, label: $unitor1 a⊗1_b$, label-angle: auto),
      edge(<r>, <c>, label: $1_a⊗unitor0 b$, label-side: right, label-angle: auto),
    ),
  )
  なら$(C,⊗,1,associator,unitor0,unitor1)$は#emph[單群圈].

  $
    #string-diagram(parallel(serial(wire($a_0$), process($f$), wire($a_1$)), serial(
      wire($b_0$),
      process($g$),
      wire($b_1$),
    )))
    =
    #string-diagram(serial(wire($a_0⊗b_0$), process($f⊗g$), wire($a_1⊗b_1$)))
  $
]

#definition[豐穰圈][
  - 單群圈$M$.
  - 類$C objects$
  - 各$a,b in C objects$に$morphisms(a, b) in M objects$
  - 各$a,b,c in C objects$に$vertical:morphisms(a, b)⊗morphisms(b, c)->morphisms(a, c)$.
  #align(center, diagram(
    node((0, 0), $(morphisms(a, b)⊗morphisms(b, c))⊗morphisms(c, d)$, name: <l>),
    node((0, 1), $morphisms(a, b)⊗(morphisms(b, c)⊗morphisms(c, d))$, name: <r>),
    node((1, 0), $morphisms(a, c)⊗morphisms(c, d)$, name: <lv>),
    node((1, 1), $morphisms(a, b)⊗morphisms(b, d)$, name: <rv>),
    node((2, .5), $morphisms(a, d)$, name: <v>),
    edge(<l>, <r>, label: $associator$),
    edge(<l>, <lv>, label: $vertical⊗1$),
    edge(<r>, <rv>, label: $1⊗vertical$),
    edge(<lv>, <v>, label: $vertical$),
    edge(<rv>, <v>, label: $vertical$),
  ))
  なら$C$は$M$-#emph[豐穰圈].
]
