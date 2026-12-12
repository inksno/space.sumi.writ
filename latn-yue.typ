#set document(title: "romanisation of cantonese")
#set page(paper: "a5", flipped: true)
#set text(lang: "zh", font: ("Noto Serif", "Noto Serif TC"))
#set table(stroke: none, align: left + horizon)
#set align(center + horizon)
#set table(align: center, stroke: none, gutter: 1em / 4)

#import "@preview/cjk-unbreak:0.2.3": remove-cjk-break-space
#show: remove-cjk-break-space

#import "@preview/rubby:0.10.2": get-ruby
#let r(x, y) = box(get-ruby(size: 1em, alignment: "start")(x, y), inset: (right: 1em / 4))

#grid(
  columns: 3,
  gutter: 3em,
  table(
    columns: 5,
    align: center,
    [(q)m\ [m]], [(q)n\ [n]], none, [(q)g\ [ŋ]], none,
    [(q)w\ [w]], [(q)l\ [l]], [(q)j\ [j]], none, none,
    [p b\ [p]], [t d\ [t]], [ţ ḑ\ [ts]], [k c\ [k]], [kw cw\ [kʷ]],
    [ꝑ ƀ\ [pʰ]], [ŧ đ\ [tʰ]], [ṯ ḏ\ [tsʰ]], [ꝁ ꞓ\ [kʰ]], [ꝁw ꞓw\ [kʰʷ]],
    [f v\ [f]], none, [s z\ [s]], [x h\ [h]], none,
  ),
  table(
    columns: 4,
    [i\ [iː, ɪ]], none, [u\ [yː]], [u\ [uː, ʊ]],
    [e\ [ɛː, e]], [ø\ [œː, ɵ]], [y\ [ɐ]], [o\ [ɔː, o]],
    none, none, [a\ [aː]],
  ),

  table(
    columns: 2,
    align: left,
    [平], [∅],
    [上], [q],
    [去], [s],
    [入],
    [
      g↦k\ n↦t\ m↦p
    ],
  ),

  grid.cell(colspan: 3, align(center, block(align(left, {
    set par(leading: 1.5em)
    r[kos][個]
    r[kos][個]
    r[jyn][人]
    r[qjyt][一]
    r[ṯøt][出]
    r[syjs][世]
    r[ḑyws][就]
    r[hyjs][係]
    r[ḑis][自]
    r[jyw][由]
    r[kes][嘅]
    [，]
    linebreak()
    r[xyjq][喺]
    r[ţun][尊]
    r[im][嚴]
    r[đug][同]
    r[ꞓun][權]
    r[lejs][利]
    r[zøgs][上]
    r[mins][面]
    r[qjyt][一]
    r[løt][律]
    r[ƀig][平]
    r[tygq][等]
    [。]
    linebreak()
    r[ꞓøjq][佢]
    r[dejs][哋]
    r[jywq][有]
    r[lejq][理]
    r[sigs][性]
    r[đug][同]
    r[løg][良]
    r[sym][心]
    [，]
    linebreak()
    r[i][而]
    r[ṯeq][且]
    r[qig][應]
    r[koj][該]
    r[jugs][用]
    r[xig][兄]
    r[dyjs][弟]
    r[ţiq][姊]
    r[mujs][妹]
    r[kymq][咁]
    r[kes][嘅]
    r[ţig][精]
    r[zyn][神]
    r[xøjs][去]
    r[wus][互]
    r[søg][相]
    r[tøjs][對]
    r[dojs][待]
    [。]
  })))),
)
