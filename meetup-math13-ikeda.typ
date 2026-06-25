#set text(lang: "ja", font: ("Harano Aji Mincho"), size: 11pt)
#set par(leading: 0.8em)
#show link: underline
#show link: set text(fill: blue)
#import "@preview/hydra:0.6.2": hydra
#import "@preview/sicons:16.0.0": *
#let bg-color = rgb("#ffffff")
#set page(
  fill: bg-color,
  numbering: "1 / 1",
  paper: "a4",
  header: context [
    #let page-num = counter(page).get().last()
    #if page-num > 1 [
      #rect(width: 100%, height: 100%, stroke: (bottom: 1pt))[
        #grid(
          columns: (1fr, 1fr, 1fr),
          align(left)[#hydra(1, skip-starting: false)], 
          align(center)[],
          align(right)[#link("https://github.com/Riley719/meetup-math13")[#box(baseline: 15%, sicon(slug: "github", size: 1em, icon-color: "default")) ノート置き場]]
        )
      ]
    ]
  ],
  footer: context [
    #let page-num = counter(page).get().last()
    #if page-num > 1 [
      #rect(width: 100%, height: 100%, stroke: (top: 1pt))[
        #grid(
          columns: (1fr, 1fr, 1fr),
          align(left)[], 
          align(center)[#counter(page).display("— 1/1 —", both: true)],
          align(right)[\@Riley]
        )
      ]
    ]
  ]
)
#set par(justify: true, first-line-indent: (amount: 1em, all: true))
#show math.equation: set block(breakable: true)
#let title = "On Krull's Dimension Theorem for Certain Graded Rings and Its Applications"
#show title: set align(center)
#show title: set text(weight: "black", size: 2em, font: ("Times New Roman"))
#let author = "池田 吏来　（東京科学大M2）"
#show author: set align(center)
#show author: set text(size: 1em, font: ("Harano Aji Mincho"))
#set heading(numbering: (..args) => {
  let nums = args.pos() // 引数の位置引数を`array`として取得
  if nums.len() == 1 { // 階層総数が1しかない，即ち最高階層
    return numbering("1. ", ..nums)
  } else {
    return numbering("1.1. ", ..nums)
  }
})
#let heading_font(body) = {
  // font: (日本語文字を含まないフォント, 日本語文字を含むフォント)
  set text(font: ("Harano Aji Mincho"))
  body
}
#show heading: heading_font
#show strong: set text(font: ("Harano Aji Mincho"))
#import "@preview/statementsp:0.1.1": *
#show heading: reset-counter(statementnum, levels: 1)

#let Hom = "Hom"
#let varinjlim = math.op(
  context {
    let lim = $lim$
    let s = measure(lim)
    let w = s.width
    let h = s.height
    let arrow = math.stretch($->$, size: w)
    let offset = 0.7em
    
    box(width: w, height: h + offset, baseline: h)[
      #align(top)[#lim]
      #place(top + center, dy: h - 0.15em, arrow)
    ]
  },
  limits: true
)

#let pfsp(
  title: "(" + text[$p r o o f$] + ")",
  body
) = [
  #title \ #body #h(1fr) $qed$
]

#newstatementsp(
  box-name: "Exer",
  box-display: "Ex", 
  title-color: rgb("#000000"), 
  box-color: rgb("#cccccc")
)
#newstatementsp(
  box-name: "lem",
  box-display: "補題",
  title-color: black,
  box-color: rgb("CCCCFF")
)
#newstatementsp(
  box-name: "th",
  box-display: "Theorem",
  title-color: black,
  box-color: rgb("FFCCCC")
)

#title
#author



= 概要

本資料は第13回数学系交流会（東京科学大）における2026年７月２日(木)13:00～14:30の#link("https://rirai.ikura-home.com")[池田 吏来]（東京科学大M2）による発表の事前報告書である。本発表はarXiv:2605.00463に基づく。分野は可換環、特に次数付き環の次元論である。

環の次元論とは、Krull次元など、環に定まる様々な不変量を研究する分野である。Krull次元は幾何的に、特に多様体で言えば多様体の次元に対応する概念である。設定によってはKrull次元とは定義を異にする次元も環に対して定義できる。これらの次元を活用して、環やそのイデアルの構造を調べたり、コホモロジーの消滅非消滅を述べたり、特異点解消の理論を展開したりできる。この意味で環の次元論は大変重要である。ネーター環に対する次元論は非常にうまく整備されており、様々定義した次元が実は等しいということがよくある。

しかし、計算機代数であり、自然な次数付き環の構造を持つイニシャル代数は、ネーター環になるとは限らない。したがって、従来のネーター環の次元論の適用限界を迎える。そこで、発表者はイニシャル代数の次元を捉えるために、Smokeの次元定理を一般化した。

本発表では、次数付き環に対するさまざまな次元の定義、イニシャル代数の紹介、そして発表者の主張する次元定理を説明する。最後に、主定理に関する例と問題を紹介して終わる。

= 参考資料
#[
  #set par(first-line-indent: 0pt)
  #box(baseline: 15%, sicon(slug: "arxiv", size: 1em, icon-color: "default")) 論文のリンク \
  #link("https://arxiv.org/abs/2605.00463")[https://arxiv.org/abs/2605.00463]

  #box(baseline: 15%, sicon(slug: "youtube", size: 1em, icon-color: "default")) 解説動画のリンク \
  #link("https://www.youtube.com/playlist?list=PLRjQpg-mYYm3b2Wgw5VHd-VB85mEZ0i3z")[https://www.youtube.com/playlist?list=PLRjQpg-mYYm3b2Wgw5VHd-VB85mEZ0i3z]

  #box(baseline: 15%, sicon(slug: "github", size: 1em, icon-color: "default")) 事前報告書置き場 \
  #link("https://github.com/Riley719/meetup-math13")[https://github.com/Riley719/meetup-math13]
]

#pagebreak()

= 板書

当日の発表は基本的に次に示す29枚の板書に沿って行う予定である。

#align(center)[
  #grid(
    columns: 2,           // 2列で配置（3列にする場合は 3 に変更してください）
    gutter: 10pt,         // 画像（枠線）同士の隙間
    ..range(1, 30).map(p => 
      rect(
        stroke: 0.5pt + black, // 黒い実線の枠
        inset: 0pt,            // 枠線と画像の間の余白をなくす
        image("koryukai-ikeda-2.pdf", page: p, width: 100%) // 枠に合わせて幅を指定
      )
    )
  )
]