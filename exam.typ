// 山东大学 · 24级计算机学院数据班
// 在本目录运行 typst compile exam.typ exam.pdf
#let cohort = "24级计算机学院数据班"
#let course = "大数据安全"
#let edition = "手抄整理版"
#let ink = rgb("#1d2834")
#let red = rgb("#902637")
#let gray = rgb("#52606c")
#let rule = rgb("#bec7cd")
#let light = rgb("#dce1e5")
#let sans = "Noto Sans SC"
#let title-font = ("Source Han Serif SC", sans)
#let two-digits(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let digits(t) = text(font: "DejaVu Sans Mono", weight: "bold", t)

#set document(
  title: "山东大学 · " + cohort + "｜大数据安全期末试题（" + edition + "）",
  description: "根据考场手抄稿整理，共 32 题。缺文已标注，不含答案。",
  keywords: ("山东大学", cohort, course, "期末试题"),
  date: none,
)
#set text(lang: "zh", region: "CN", font: sans, size: 11.6pt, fill: ink)
#set par(justify: false, leading: 0.78em, spacing: 0pt)
#show math.equation: set text(font: "New Computer Modern Math", size: 1.1em)
#let hairline(tone, wt: 0.55pt) = block(
  width: 100%, height: 0pt, above: 0pt, below: 0pt, stroke: (top: wt + tone),
)
#set page(
  paper: "a4",
  margin: (x: 20mm, top: 25mm, bottom: 23.5mm),
  header-ascent: 5.6mm,
  footer-descent: 5mm,
  header: [
    #set text(size: 10pt, fill: ink, weight: 500)
    #text(fill: red, weight: 700, tracking: 0.14em)[山东大学]
    #h(1fr)
    #cohort
    #v(3.4mm)
    #hairline(red, wt: 1.1pt)
  ],
  footer: context [
    #hairline(rule)
    #v(3.1mm)
    #set text(size: 9pt, fill: gray)
    #course#h(0.65em)期末试题#h(0.9em)#text(fill: rule)[│]#h(0.9em)#edition
    #h(1fr)
    #text(fill: red)[#digits(two-digits(counter(page).get().first()))]
    #h(0.45em)/#h(0.45em)#digits(two-digits(counter(page).final().first()))
  ],
)

// 一级标题同时用作 PDF 书签。
#show heading.where(level: 1): it => {
  block(above: 0pt, below: 0pt, width: 100%)[
    #set text(font: title-font, size: 19pt, weight: 900, fill: ink)
    #it.body
  ]
}
#let part(num, name, total) = [
  #grid(
    columns: (1fr, auto), align: (left + horizon, right + horizon),
    heading(level: 1, supplement: none)[#text(fill: red)[#num、]#name],
    text(size: 10pt, weight: 500, fill: gray, total),
  )
  #v(4mm)
  #hairline(rule)
]
#let question(n, body) = block(
  width: 100%, above: 0pt, below: 0pt, breakable: false,
  grid(
    columns: (11mm, 1fr),
    align: left + top,
    [#box(baseline: 0pt)[#text(fill: red, size: 11pt)[#digits(two-digits(n))]]],
    body,
  ),
)
#let missing(s) = text(size: 9.6pt, fill: red)[〔#s〕]
#let choice(k, it) = [#text(size: 10pt, fill: gray, weight: 700)[#k.]#h(0.5em)#it]
#let blank(w: 5.5em) = box(
  width: w, height: 0.93em, baseline: 0.13em, stroke: (bottom: 0.58pt + gray),
)
#let answer-lines(n) = {
  for _ in range(n) {
    v(1fr)
    grid(columns: (11mm, 1fr), [], hairline(rule, wt: 0.4pt))
  }
}
#let sub(n, it) = grid(
  columns: (2.4em, 1fr), align: left + top,
  text(fill: gray, size: 0.94em)[（#n）], it,
)

// 第一页
#grid(
  columns: (1fr, auto), align: (left + horizon, right + horizon),
  [
    #text(font: title-font, weight: 900, size: 29pt, tracking: 0.04em)[#course]
    #h(3mm)#text(size: 19pt, weight: 500)[期末试题]
  ],
  [#text(size: 10pt, fill: red, weight: 500)[#edition]#h(0.9em)#text(size: 10pt, fill: gray)[共 32 题]],
)
#v(8.5mm)
#part("一", "选择题", "15 题")
#v(4mm)
#text(size: 9.8pt, fill: gray)[手稿只记录了第 5 题的选项。第 10 题的缺文用〔　〕标明。]
#v(1.3fr)
#question(1)[DES 的有效密钥长度和分组长度分别是（　　）。]
#v(1fr)
#question(2)[AES 算法中，直接提供非线性变换的操作是（　　）。]
#v(1fr)
#question(3)[RSA 公钥密码体制的设计所依据的数学困难问题是（　　）。]
#v(1fr)
#question(4)[利用欧几里得算法，$gcd(630, 462)$ 的值为（　　）。]
#v(1fr)
#question(5)[
  双密钥三重 DES 的密钥满足（　　）。
  #v(3mm)
  #grid(
    columns: (1fr, 1fr, 1fr, 1.1fr),
    choice("A", $K_1 = K_2$), choice("B", $K_1 = K_3$),
    choice("C", $K_2 = K_3$), choice("D", $K_1 = K_2 = K_3$),
  )
]
#v(1fr)
#question(6)[关于选择明文攻击（CPA），下列描述正确的是（　　）。]
#v(1fr)
#question(7)[数字签名主要用于实现（　　）。]
#v(1fr)
#question(8)[计算 $2^123 (mod 11)$，结果为（　　）。]
#v(1fr)
#question(9)[训练时植入带固定触发图案的样本，使模型遇到该图案时误分类，\ 面对普通样本仍表现正常。这属于（　　）。]
#v(1fr)
#question(10)[记用户 $A$ 的参数为 $(N_A, e_A, d_A)$，用于签名，#missing("手稿省写")用于加密。\ 当 $N_A < N_B$ 时，#missing("下文未抄录")]
#v(1fr)
#question(11)[下列属于对称密码算法的是（　　）。]
#v(1fr)
#question(12)[下列哪些基于离散对数问题（含椭圆曲线情形）设计？（　　）]
#v(1fr)
#question(13)[密码学哈希函数通常要求的安全性质包括（　　）。]
#v(1fr)
#question(14)[关于数字签名，下列说法正确的有（　　）。]
#v(1fr)
#question(15)[根据课上介绍的大模型安全实验，下列说法正确的有（　　）。]
#v(0.55fr)

// 第二页
#pagebreak()
#part("二", "填空题", "10 题　·　20 空")
#v(1fr)
#let fill-in(n, body) = {
  question(n, body)
  v(1fr)
  if n < 10 {
    hairline(light, wt: 0.4pt)
    v(1fr)
  }
}
#[
  #set text(size: 12pt)
  #set par(leading: 1em)
  #fill-in(1)[信息安全中，C、I、A 依次指 #blank()、#blank()、#blank()。]
  #fill-in(2)[香农提出的两项重要密码设计原则是 #blank(w: 6.5em) 和 #blank(w: 6.5em)。]
  #fill-in(3)[AES 的字节运算在有限域 #blank() 上进行，域加法可用按位 #blank(w: 4em) 实现。]
  #fill-in(4)[$7$ 在模 $26$ 下的最小正整数乘法逆元是 #blank()。]
  #fill-in(5)[整数加法群是一个无限循环群，其生成元可以是 #blank()。]
  #fill-in(6)[超声语音注入利用了麦克风电路的 #blank(w: 6em) 特性。]
  #fill-in(7)[AES-192 的迭代轮数为 #blank(w: 4em) 轮，分组长度为 #blank(w: 4em) 位。]
  #fill-in(8)[在不使用哈希函数且不作填充的 RSA 签名体制中，$x_1$ 和 $x_2$ 用同一私钥签名后分别为 $y_1$ 和 $y_2$，模数为 $n$，那么 $(x_1 times x_2) mod n$ 的签名为 #blank(w: 8em)。]
  #fill-in(9)[MD5 的分组、摘要、长度字段各占 #blank(w: 4em)、#blank(w: 4em)、#blank(w: 4em) 位。]
  #fill-in(10)[AES 中的四种操作是 #blank()、#blank()、#blank()、#blank()。]
]

// 第三页
#pagebreak()
#part("三", "简答题", "4 题")
#v(7mm)
#question(1)[数字签名方案有哪两类？公钥加密算法需要满足什么条件才能实现数字签名？]
#answer-lines(5)
#v(9mm)
#question(2)[请举出三个群的例子，并给出各群的单位元以及其中元素的逆元。]
#answer-lines(5)
#v(9mm)
#question(3)[已知 $2^n$ 不是素数，试给出有限域 $"GF"(2^n)$ 的构造方法。\ 请从元素构成和二元运算两方面阐述。]
#answer-lines(6)
#v(9mm)
#question(4)[写出人工智能内生安全中针对 AI 的三类攻击。\ 仅在测试时对输入图片添加微小扰动使模型误分类，属于哪一类？模型参数是否改变？]
#answer-lines(5)
#v(1mm)

// 第四页
#pagebreak()
#part("四", "计算题", "3 题")
#v(7mm)
#question(1)[
  设 $p = 23$，$F = ZZ slash (p)$，椭圆曲线 $E_23(1, 4)$ 的方程为 $y^2 = x^3 + x + 4$。
  #v(4mm)
  #sub(1)[该椭圆曲线由哪些点组成？给出 3 个点即可，不包含 $P$、$Q$ 两点。]
  #v(3.25mm)
  #sub(2)[计算 $P + Q$，其中 $P = (13, 11)$，$Q = (7, 3)$。]
]
#answer-lines(6)
#v(9mm)
#question(2)[
  在 RSA 加密体制中，已知素数 $p = 5$，$q = 13$，公钥指数 $e = 5$。请写出计算过程。
  #v(4mm)
  #sub(1)[求 $n$、$phi(n)$ 及私钥指数 $d$（取 $e$ 模 $phi(n)$ 的最小正逆元）。]
  #v(3.25mm)
  #sub(2)[若已知明文 $m = 7$，求对应的密文。]
  #v(3.25mm)
  #sub(3)[若另一密文 $c = 23$，求对应的明文。]
]
#answer-lines(7)
#v(9mm)
#question(3)[
  在有限域 $"GF"(2^8)$ 中，已知
  #v(4mm)
  #pad(left: 2.4em)[
    $f(x) = x^6 + x^4 + x^2 + x + 1,$ \
    $g(x) = x^7 + x,$ \
    $h(x) = x^8 + x^4 + x^3 + x + 1.$
  ]
  #v(4mm)
  计算 $f(x) times g(x) mod h(x)$，并给出具体过程。
]
#answer-lines(6)
#v(1mm)
