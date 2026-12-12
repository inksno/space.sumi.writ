#import "@preview/theorion:0.6.0": *
#import cosmos.rainbow: *

#let template(doc) = [
  #set footnote(numbering: n => str(n - 1))

  #counter(page).update(0)
  #set page(footer: context [
    #place(center, counter(page).display((..it) => $#it.at(0)<#(it.at(1) + 1)$, both: true))
  ])

  #set figure(supplement: "fig", numbering: it => it - 1)
  #show figure.caption: it => {
    strong[#it.supplement#it.counter.display(it.numbering) ]
    it.body
  }

  #show math.equation: set text(font: ("Asana Math", "Noto Emoji"))
  #set math.equation(numbering: it => [eq#(it - 1)])

  #show: show-theorion
  #set-inherited-levels(0)
  #set-theorion-numbering(_ => (..nums) => numbering("1", ..nums.pos().map(n => n - 1)))

  #doc
]

#import "@preview/rubby:0.10.2": get-ruby
#let ruby = get-ruby()

#let ja(doc) = [
  #set text(lang: "ja", font: ("Alegreya", "Shippori Mincho B1", "Noto Emoji"))

  #import "@preview/cjk-spacer:0.2.1": cjk-spacer
  #show: cjk-spacer

  #doc
]

// number
#let naturals = $NN$
#let integers = $ZZ$
#let rationals = $QQ$
#let reals = $RR$
#let complexes = $CC$
#let quaternions = $HH$

// logic
#let forall = $class("relation", forall)$
#let exists = $class("relation", exists)$
$
  A forall_a a p <=> A forall p
$

// set
#let map = $class("binary", !)$
#let comap = $class("binary", ¡)$
#let sift = $class("binary", fence.dotted)$
#let represent = $op("repr")$

#let size = $op(⧻)$
#let unionAll = $class("unary", union.big)$
#let interAll = $class("unary", inter.big)$

// algebra
#let invert = $op(slash)$
#let index = $class("binary", ⁝)$

// category
#let objects = $class("normal", "ob")$
#let morphisms(a, b, category: none) = if category == none {
  $#b^#a$
} else {
  $(#b^#a)_#category$
}
#let domain = $op("dom")$
#let codomain = $op(overline("dom"))$
#let vertical = $class("binary", triangle.b.small)$
#let verticalRev = $class("binary", triangle.t.small)$
#let horizontal = $class("binary", triangle.r.small)$
#let horizontalRev = $class("binary", triangle.l.small)$
#let initial = $op(excl.inv)$
#let terminal = $op(excl)$

// linear
#let span = $op("span")$
#let matrices = $op("mat")$
#let transpose = $op("tp")$
#let trace = $op("⧅")$
#let kernel = $op("ker")$
#let cokernel = $op(overline("ker"))$
#let image = $op("im")$
#let rank = $op("rank")$
#let nullity = $op("null")$
#let annihilator = $op("ann")$

// analysis
#let absolute = $op(bar)$
#let norm = $op(bar.double)$
#let distance = $class("binary", 📏)$
#let ball = $class("binary", 🥎)$

// calculus
#let adjoint = $class("unary", dagger)$
#let conjugate = math.overline
#let kronecker = $op("kron")$
#let continuouslyDifferentiable(m, domain, codomain) = $op("cd")_(#domain, #codomain)^#m$

// topology
#let frontier = $op("fr")$
#let closure = $op("cl")$
#let interior = $op("in")$

// lattice
#let inf = $op(⨅)$
#let sup = $op(⨆)$
#let complement = $op(not)$
