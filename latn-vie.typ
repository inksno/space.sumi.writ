#set document(title: "vietnamese orŧograꝑy modification")
#set page(paper: "a5")
#set text(lang: "vi", font: "Noto Serif")
#set table(stroke: none, align: left + horizon)
#set align(horizon)

#grid(
  columns: 1fr,
  align: center,
  gutter: 1em,
  table(
    columns: 5,
    [m], [n], none, [ň [ɲ]], [g [ŋ]],
    [p], [t], [tr [ʈ]], [ť [c]], [k],
    [ꝑ [f]], [ŧ [tʰ]], none, none, [ꝁ [x]],
    [b [ɓ]], [d [ɗ]], none, none, [c [ɣ]],
    [], [], [s [ʂ]], [x [s]], [h],
    [v], [z], none, [j [z]], none,
    none, [l], [r [ʐ]], none,
  ),
  grid(
    columns: 2,
    gutter: 2em,
    align: horizon,
    table(
      columns: 3,
      [i], [w [ɯ]], [u],
      [ê [e]], [y [ɤ]\ â [ʌ]], [ô [o]],
      [e [ɛ]], [ă [ɐ]\ a], [o [ɔ]],
    ),
    table(
      columns: 3,
      [a [˧]], [á [˧˥]], [ả [˧˩˧]],
      [à [˨˩]], [ạ [˧ˀ˨]], [ã [˧ˀ˥]],
    ),
  ),
)


#align(center, block(breakable: false, table(
  columns: 2,
  align: left,
  stroke: none,
  gutter: 1em,
  [*old*],
  [
    mọi con người sinh ra đều tự do và bình đẳng về nhân phẩm và quyền lợi.\
    họ được tạo hóa ban cho lý trí và lương tâm và phải đối xử với nhau với tinh thần huynh đệ.
  ],

  [*new*],
  [
    mọj kon gwàj siň ra dềv tẉ zo và bìň dẳg về ňân ꝑẩm và kuiàn lỵj.\
    họ dwạk tạv huá ban ťo lí trí và lwag tâm và ꝑảj dốj xw̉ výj ňăv výj tiň ŧằn huiň dệ.
  ],
)))
