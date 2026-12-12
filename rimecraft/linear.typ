#import "_common.typ": (
  absolute, annihilator, axiom, closure, cokernel, complexes, continuouslyDifferentiable, definition, distance, domain,
  example, exists, forall, frontier, image, initial, integers, interior, invert, ja, kernel, kronecker, map, morphisms,
  naturals, norm, note, nullity, objects, proof, proposition, rank, rationals, reals, represent, ruby, sift, size, span,
  template, terminal, trace, transpose, unionAll, vertical,
)
#show: template
#show: ja
#set document(title: "線形代數")

#set table(
  align: (right + horizon, center),
  columns: (1fr, 2fr),
  stroke: none,
)

#let slash = $class("binary", slash)$

#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import "@preview/cetz:0.5.3"

#title()

= 線形空間


#definition[單群][
  以下を持つ集合$A$は*#ruby[monoid][單群]*.
  #align(center, table(

    [*演算*],
    $
      dot:A^2->A
    $,

    [*結合律*],
    $
      (α dot β) dot γ & = α dot (β dot γ)
    $,

    [*恆元*],
    $
      1 & in A
    $,

    [左, 右*恆等律*],
    $
      1 dot α & = α \
      α dot 1 & = α
    $,
  ))

  更に以下を滿たせば*#ruby[commutative][可換]*單群.
  #align(center, table(
    [*交換律*],
    $
      α dot β=β dot α
    $,
  ))
]

#definition[群][
  以下を持つ單群$A$は*#ruby[group][群]*.
  #align(center, table(
    [*左逆元*],
    $
      invert & : A → A
    $,
    [*左逆元律*],
    $
      (α invert) dot α & = 1 \
    $,
  ))
  更に交換律を持てば可換群.
]

#proposition[右逆元][
  $
    α dot (α invert) = 1
  $

  #proof[
    $
        & α dot (α invert) \
      = & 1 dot (α dot (α invert)) \
      = & (((α invert) invert) dot (α invert)) dot (α dot (α invert)) \
      = & ((α invert) invert) dot ((α invert) dot (α dot (α invert))) \
      = & ((α invert) invert) dot (((α invert) dot α) dot (α invert)) \
      = & ((α invert) invert) dot (1 dot (α invert)) \
      = & ((α invert) invert) dot (α invert) \
      = & 1 \
    $
  ]
]

#definition[環][
  以下を持つ$A$は*#ruby[ring][環]*.
  #align(center, table(
    [*和*の可換群],
    $(A,+)$,

    [*積*の單群],
    $(A,dot)$,

    [左, 右*分配律*],
    $
      α dot (β+γ) & = (α dot β) + (α dot γ) \
      (α+β) dot γ & = (α dot γ) + (b dot γ)
    $,
  ))
  更に積の單群が可換なら可換環.
]

#definition[體][
  以下を持つ$A$は*#ruby[field][體]*.
  #align(center, table(
    [可換環],
    $(A,+,dot)$,
    [可換群],
    $(A without {0},slash,dot)$,
  ))
]

#definition[模][
  以下を持つ可換群$(X,+)$は$A$-*左#ruby[module][模]*.
  #align(center, table(
    [*#ruby[scalar][純量]*の環],
    $A$,
    [*純量倍*],
    $
      dot:A times X & ->X
    $,
    [左分配律],
    $
      α dot (x + y) & = (α dot x)+(α dot y) \
    $,
    [右分配律],
    $
      (α+β) dot x & =(α dot x)+(β dot x) \
    $,
    [結合律],
    $
      (α dot β) dot x & = α dot (β dot x) \
    $,
    [恆等律],
    $
      1 dot x & = x
    $,
  ))
  代わりに
  $
    dot:X times A->X
  $
  なら$X$は$A$-*右模*.

  $A$が可換環なら左模か右模$X$は$A$-*#ruby[module][模]*.
]

#definition[線形空間][
  $A$-模$X$は$X$が體なら$A$-*#ruby[linear space][線形空間]*.
]

#example[零空間][
  線形空間$𝟘={0}$は*#ruby[null space][零空間]*.
]

#definition[部分線形空間][
  - $X$は$A$-線形空間,
  - $S⊆X$,
  - $S$は$X$と同じい演算で$A$-線形空間
  なら$S$は$X$の*線形部分空間*.
  $S⊆_"lin"X$.
]

#definition[商線形空間][
  - $X$は$A$-線形空間,
  - $S⊆_"lin"X$,
  なれ.
  $
        x+S & =S map_s x+s \
    x_0~x_1 & <=> x_1-x_0∈S \
            & <=> x_1∈x_0+S
  $
  と定める.
  $
    X slash S & =X slash ~ \
              & =X map_x (x+S)
  $
  は*#ruby[quotient linear space][商線形空間]*.
]

#example[
  $2$次元實線形空間$reals^2$と原點を含む$1$次元實線形空間$S$を考える.
  #let faint = black.transparentize(70%)
  #figure(
    grid(
      columns: 3,
      gutter: 1em,
      cetz.canvas(length: 1cm, {
        import cetz.draw: *
        set-style(content: (padding: 1em / 4))
        line((-2, 0), (2, 0), stroke: faint, mark: (end: ">", fill: faint, stroke: none))
        line((0, -1), (0, 1), stroke: faint, mark: (end: ">", fill: faint, stroke: none))
        line((-.5, -1), (.5, 1), name: "S")
        content("S.end", $S$, anchor: "south-west")

        line((0, 0), (30deg, 1), mark: (end: ">", fill: black, stroke: none), name: "x")
        content("x.end", $x$, anchor: "west")
        let d = .614
        line((-.5 + d, -1), (.5 + d, 1), name: "x+S")
        content("x+S.end", $x+S$, anchor: "south-west")
      }),
      cetz.canvas(length: 1cm, {
        import cetz.draw: *
        set-style(content: (padding: 1em / 4))
        line((-2, 0), (2, 0), stroke: faint, mark: (end: ">", fill: faint, stroke: none))
        line((0, -1), (0, 1), stroke: faint, mark: (end: ">", fill: faint, stroke: none))

        for i in range(0, 7) {
          line((-.5 + i / 4, -1), (.5 + i / 4, 1), name: "S")
          if i != 0 {
            line((-.5 - i / 4, -1), (.5 - i / 4, 1), name: "S")
          }
        }

        content((0, 1), $reals^2 slash S$, anchor: "south")
      }),
    ),
  )
]



= 基

#let linCombine = math.op("comb")

#definition[線形結合][
  $S⊆X,α:S->A$なれ.
  $
    S linCombine α= (S map_x ((x α) dot x))sum
  $
  は$S$の*#ruby[linear combination][線形結合]*.
]

#definition[線形獨立][
  $S⊆X$は
  $
    S linCombine α=0 => S forall_x x α=0
  $
  なら*#ruby[linearly independent][線形獨立]*.
  $S$は線形獨立でなければ*#ruby[linearly dependent][線形從屬]*.
]

#definition[線形包][
  $S⊆X$なれ.
  $
    S span=A^S map_α (S linCombine α)
  $
  は$S$の*#ruby[linear span][線形包]*.
  $S$は$S span$を*張る*.
]

#definition[基][
  $S⊆X$は線形獨立なれ.
  $S span=X$なら$S$は$X$の*#ruby[basis][基]*.
]

#proposition[][
  $S={x_0, ..., x_(m-1)},S span=X,m<n$なら
  $T={y_0, ..., y_(n-1)}$は線形從屬.
]

#proposition[][
  $S span=X=T span$なら$S size=T size$.
]

#definition[次元][
  有限線形空間$X$の基底の濃度は*#ruby[dimension][次元]*$X dim$.
]

= 線形寫像

#definition[線形寫像][
  $X,Y$は$A$-線形空間なれ.
  $f:X->Y$が以下を持つなら$f$は*#ruby[linear map][線形寫像]*.
  $f:X->_"lin"Y$.
  #align(center, table(
    [*線形性*],
    $
      (x_0+x_1) f & = (x_0 f)+(x_1 f) \
      (α dot x) f & = α dot (x f)
    $,
  ))
]

#definition[固有值][
  $
    f:X & ->_"lin"X \
    x f & = λ dot x
  $
  なら$λ$は$f$の*#ruby[eigenvalue][固有值]*.
  $x$は$λ$に關する$f$の*#ruby[eigenvector][固有向量]*.
]

#definition[核][
  $
    f kernel=X sift_x (x f = 0)
  $
  は$f:X->_"lin"Y$の*#ruby[kernel][核]*.
]
#proposition[
  核は部分線形空間.
]

#definition[像][
  $
    f image=X map_x (x f)
  $
  は$f:X->_"lin"Y$の*#ruby[image][像]*.
]
#proposition[
  像は部分線形空間.
]

#definition[餘核][
  $
    cokernel f=Y slash (f image)
  $
  は$f:X->_"lin"Y$の*#ruby[cokernel][餘核]*.
]
#proposition[
  餘核は部分線形空間.
]


#definition[完全列][
  線形寫像の列
  $
    dots.c →X_i→^(f_i)X_(i+1)→^(f_(i+1))X_(i+2)→dots.c
  $
  は各$i$に
  $
    f_i image=f_(i+1) kernel
  $
  なら*#ruby[exact sequence][完全列]*.

  #figure(cetz.canvas({
    import cetz.draw: *
    set-style(content: (padding: 1em / 4), line: (stroke: (dash: "dotted")))
    circle((0, 0), radius: 1, name: "0")
    circle((0, 0), radius: 1 / 2, name: "0ker")
    circle((3, 0), radius: 1, name: "1")
    circle((3, 0), radius: 1 / 2, name: "1ker")
    circle((6, 0), radius: 1, name: "2")
    circle((6, 0), radius: 1 / 2, name: "2ker")

    line("0.north", "1ker.north")
    line("0.south", "1ker.south")
    line("1.north", "2ker.north")
    line("1.south", "2ker.south")

    line("0ker.north", "1ker.center")
    line("0ker.south", "1ker.center")
    line("1ker.north", "2ker.center")
    line("1ker.south", "2ker.center")

    content("0.north", $X_i$, anchor: "south")
    content("1.north", $X_(i+1)$, anchor: "south")
    content("2.north", $X_(i+2)$, anchor: "south")
    content("0.center", $0$, anchor: "south")
    content("1.center", $0$, anchor: "south")
    content("2.center", $0$, anchor: "south")
    circle("0.center", radius: 1 / 24, stroke: none, fill: black)
  }))
]

#definition[始射][
  零空間からの唯一の線形寫像
  $
    initial_X & : & 𝟘 && >-> & X \
              &   & 0 && |-> & 0
  $
  は*始射*.
]

#definition[終射][
  零空間への唯一の線形寫像
  $
    terminal_X:X->>𝟘 \
  $
  は*終射*.
]

#proposition[單射][
  $
    𝟘>->^initial X->^f Y
  $
  が完全列なら$f$は單射.

  #proof[
    $initial image={0}=f kernel$.
    $
            x_0f & =x_1f \
      (x_1-x_0)f & =0 \
         x_1-x_0 & ∈ f kernel={0} \
         x_1-x_0 & =0 \
             x_0 & =x_1 \
    $
  ]
]


#proposition[全射][
  $
    X->^f Y->>^terminal 𝟘
  $
  が完全列なら$f$は全射.

  #proof[
    $terminal kernel=Y=f image$.
  ]
]

#proposition[次元定理][
  $
           ι & : & f kernel && >-> & X \
             &   &        x && |-> & x \
           π & : &        Y && ->> & f cokernel \
             &   &        y && |-> & y+(f image) \
           f & : &        X &&  -> & Y \
    tilde(f) & : &        X && ->> & X image
  $
  と定めると
  $
    𝟘>->^initial f kernel>->^ι X→^f Y->>^π f cokernel->>^terminal 𝟘
  $
  は完全列.
  これを分解すると
  $
    𝟘 >->^initial f kernel >->^ι X ->>^tilde(f) f image & ->>^terminal 𝟘 \
                                  𝟘 >->^initial f image & >->^ι Y ->>^π f cokernel ->>^terminal 𝟘
  $
]


= 雙對

#definition[雙線形寫像][
  $X_0,X_1,Y$は線形空間なれ.
  $f:X_0 times X_1->Y$は
  $
    X_0 forall_(x_0)x_0 f \_:X_1->_"lin"Y\
    X_1 forall_(x_1)\_ f x_1:X_0->_"lin"Y\
  $
  なら*#ruby[bilinear map][雙線形寫像]*.
  $f:X_0 times X_1 ->_"2lin"Y$.
]

#definition[雙對空間][
  $X,Y$は$A$-線形空間なれ.
  $
    f:X times V stretch(->)_"2lin" S\
    X without {0} forall_x Y exists_y x f y ≠ 0\
    Y without {0} forall_y X exists_x x f y ≠ 0\
  $
  なら$(X,Y,f)$は*#ruby[dual pair][雙對組]*.
  $Y$は$X$の*#ruby[dual space][雙對空間]*.
]

#example[
  $X$は$complexes$-線形空間なれ.
  $
    φ in overline(X) & <=>φ:X->_"lin" complexes \
             x (φ+ψ) & = (x φ)+(x ψ) \
         x (α dot φ) & = α dot (x φ) \
  $
  なら$(X,overline(X), (x,φ)|->x φ)$は*雙對組*.
]

#definition[轉置][
  $
                     f & : &           X & -> && Y \
           f transpose & : & overline(Y) & -> && overline(X) \
    x(φ (f transpose)) &   &             & =  && (x f)φ
  $
  と定める.
  $transpose f$は$f$の*#ruby[transposition][轉置]*.
]


= 内積空間

#definition[範空間][
  $X$は$A$-線形空間なれ.
  $
            norm:X & -> reals \
                 0 & ≤ x norm \
        x norm = 0 & => x = 0 \
    (α dot x) norm & = (α absolute) dot (x norm) \
        (x+y) norm & ≤ (x norm)+(y norm)
  $
  なら$X$は*#ruby[normed space][_範空間_]*.
]

#proposition[][
  範空間は距離空間.

  #proof[
    $x distance y & = (y - x)norm$より.
  ]
]

#definition[banach空間][
  範空間は範が導く距離で完備空間なら*banach空間*.
]

#definition[内積空間][
  $X$は$complexes$-線形空間なれ.
  $
          dot : X^2 & -> CC \
            x dot y & = overline(y dot x) \
        (x+y) dot z & = (x dot w)+(y dot z) \
    (a dot x) dot y & = a dot (x dot y) \
        x dot x = 0 & => x = 0 \
                  0 & ≤ x dot x
  $
  なら$X$は*内積空間*.
]

#proposition[][
  内積空間は範空間.
  #proof[
    $x norm & = (x dot x)^(2 slash)$より.
  ]
]

#definition[hilbert空間][
  内積空間は内積が導く範でbanach空間なら*hilbert空間*.
]

#definition[隨伴][
  $X,Y$は内積空間なれ.
  $
    f:X->_"lin"X\
    overline(f):X->_"lin"X\
    X^2 forall_(x,y) (x f) dot y = x dot (y overline(f))
  $
  なら$overline(f)$は$f$の*#ruby[adjoint][隨伴]*寫像.
]

#definition[正規直交基][
  $S$は基なれ.
  $
    S^2 forall_(s,s') s dot s' = s kronecker s'
  $
  なら$S$は*#ruby[orthonormal][正規直交]基*.
]

#definition[酉寫像][
  to do
]

#definition[自己隨伴寫像][
  to do
]
