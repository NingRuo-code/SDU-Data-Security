// 山东大学 · 24级计算机学院数据班
// 编译命令  typst compile exam.typ exam.pdf
// 版式参考 https://github.com/arshtyi/SDU-Neural-Networks-And-Deep-Learning
// 采用与 Typst 0.14 兼容的 ezexam 发行版，使用系统宋体、黑体及 Times New Roman。
#import "@preview/ezexam:0.3.1": EXAM, setup, title, exam-info, question, choices, zh-arabic

#let repo = "https://github.com/NingRuo-code/sdu-big-data-security-2024-data"
#let cohort = "24级计算机学院数据班"
#let serif = ((name: "Times New Roman", covers: "latin-in-cjk"), "SimSun", "New Computer Modern Math")
#let bold-cn = ("SimHei", "SimSun")
#let circled(n) = text(font: "SimSun", numbering("①", n))
#set document(
  title: "山东大学 " + cohort + "《大数据安全》期末试题（回忆补全版）",
  description: "原题按考场手稿整理。除单选第 5 题外的选项及单选第 10 题缺文根据课件补拟。",
  date: none,
)
#show: setup.with(
  mode: EXAM, resume: false,
  font: serif, heading-font: bold-cn, font-size: 11pt,
  heading-top: 0em, heading-bottom: .4em,
  line-height: .65em, par-spacing: .65em, par-justify: true,
  enum-spacing: .65em, list-spacing: .65em, enum-numbering: circled,
  page-numbering: zh-arabic(prefix: [大数据安全试题]),
  seal-line-student-info: (
    姓名: underline[~~~~~~~~~~~~~~~~~],
    学号: table(columns: 12, inset: .68em, []),
    班级: underline[~~~~~~~~~~~~~~~~~],
    座位号: table(columns: 2, inset: .68em, []),
  ),
)
#set text(lang: "zh", region: "CN")
#set heading(bookmarked: true)
#show math.equation: set text(font: "New Computer Modern Math")

// 整题排在一起。短选项每行四项，句子较长时改为两项或一项。
#let mc(stem, a, b, c, d, cols: 4) = block(breakable: false, width: 100%, above: 0pt, below: 0pt)[
  #question[
    #stem#box[（　　）。]
    #choices(columns: cols, r-gap: .65em, top: .65em, a, b, c, d)
  ]
]
#let blank(w: 5em) = box(width: w, height: .9em, baseline: .13em, stroke: (bottom: .5pt))
#let gap = v(1fr)

#title[山东大学 #underline[大数据安全] 期末试题]
#exam-info(info: (
  班级: cohort,
  题量: "32 题",
  版本: "回忆补全版",
  源码: link(repo + "/blob/main/exam.typ", underline[GitHub]),
), gap: 1.6em, top: .25em, bottom: .45em)
#align(center, text(size: 9.5pt)[本卷据考场手稿整理。单选第 5 题保留原选项，其余选项及单选第 10 题缺文据课件补拟。])
#v(.5em)

= 单项选择题（共 10 题，每题只有一项符合题意）
// 手稿第 1 至 10 题。第 5 题的四个选项及顺序按手稿保留。
#mc([DES 的有效密钥长度和分组长度分别是],
  [56 位、56 位], [64 位、56 位], [56 位、64 位], [64 位、64 位])
#gap
#mc([AES 算法中，直接提供非线性变换的操作是],
  [字节代换], [行移位], [列混淆], [轮密钥加])
#gap
#mc([RSA 公钥密码体制的设计所依据的数学困难问题是],
  [有限域上的离散对数问题], [椭圆曲线上的离散对数问题],
  [格上的最短向量问题], [大整数因数分解问题], cols: 2)
#gap
#mc([利用欧几里得算法，求得 $gcd(630, 462)$ 的值为],
  [14], [21], [42], [84])
#gap
#mc([双密钥三重 DES 的密钥满足],
  [$K_1 = K_2$], [$K_1 = K_3$], [$K_2 = K_3$], [$K_1 = K_2 = K_3$])
#gap
// 第二讲，第 23 页。
#mc([关于选择明文攻击（CPA），下列描述正确的是],
  [攻击者只能被动获取密文], [攻击者能选择密文并获得对应明文],
  [攻击者只能获得给定的明文及其密文], [攻击者能选择明文并获得对应密文], cols: 2)
#gap
#mc([数字签名主要用于实现],
  [来源认证、完整性验证和不可抵赖性], [消息保密和访问权限控制],
  [通信双方的会话密钥协商], [通信双方的身份匿名化], cols: 2)
#gap
#mc([计算 $2^123 mod 11$，结果为],
  [2], [8], [4], [6])
#gap
#mc([训练时植入带固定触发图案的样本，使模型遇到该图案时误分类，\ 面对普通样本仍表现正常。这属于],
  [成员推理攻击], [模型窃取攻击], [后门攻击], [对抗样本攻击])
#gap
// 第十二讲第 25 至 27 页。仅针对课件中的 RSA 双模数直接嵌套方案。
#mc([在课上的 RSA 嵌套方案中，用户 $A$ 的签名参数为 $(N_A, e_A, d_A)$，用户 $B$ 的加密参数为 $(N_B, e_B, d_B)$。当 $N_A < N_B$ 时，发送方 $A$ 和接收方 $B$ 的操作顺序分别是],
  [先加密后签名，先解密后验签], [先签名后加密，先验签后解密],
  [先加密后签名，先验签后解密], [先签名后加密，先解密后验签], cols: 2)

#pagebreak()
= 多项选择题（共 5 题，每题至少有两项符合题意）
// 对应手稿第 11 至 15 题。
#mc([下列属于对称密码算法的是],
  [AES], [RSA], [三重 DES], [ElGamal])
#gap
#mc([下列算法中，基于离散对数问题（含椭圆曲线情形）设计的有],
  [RSA], [ElGamal], [DSA], [ECDSA])
#gap
#mc([密码学哈希函数通常要求的安全性质包括],
  [抗原像性], [抗第二原像性], [可逆性], [抗碰撞性])
#gap
// 第十二讲，第 6 至 8 页。
#mc([关于数字签名，下列说法正确的有],
  [可用签名者的公钥验证签名], [同一人签署的不同文件可互换签名],
  [签名可保证消息内容的机密性], [发生争议时，第三方可核验签名], cols: 2)
#gap
// 第十三讲，第 21、45、50、62、69 至 70 页。
#mc([根据课上介绍的大模型安全实验，下列说法正确的有],
  [经过 SFT 和 DPO 后，预训练数据污染造成的部分行为变化仍可观察到],
  [预训练数据污染实验中，各组模型在对齐后的越狱违规率均有上升],
  [图像问答中，回答仍与原图相关，但措辞和立场可能受到图像的影响],
  [量化实验比较了 NF4、FP4 和 GPTQ 三种量化方法], cols: 1)
#v(1.5fr)
= 填空题（共 10 题，20 空）
#question[信息安全中，C、I、A 依次指 #blank()、#blank()、#blank()。]
#gap
#question[香农提出的两项重要密码设计原则是 #blank() 和 #blank()。]
#gap
#question[AES 的字节运算在有限域 #blank() 上进行，域加法可用按位 #blank(w: 4em) 实现。]
#gap
#question[$7$ 在模 $26$ 下的最小正整数乘法逆元是 #blank()。]
#gap
#question[整数加法群是一个无限循环群，其生成元可以是 #blank()。]
#gap
#question[超声语音注入利用了麦克风电路的 #blank() 特性。]
#gap
#question[AES-192 的迭代轮数为 #blank(w: 4em) 轮，分组长度为 #blank(w: 4em) 位。]
#gap
#question[在不使用哈希函数且不作填充的 RSA 签名体制中，$x_1$ 和 $x_2$ 用同一私钥签名后分别为\ $y_1$ 和 $y_2$，模数为 $n$，那么 $(x_1 times x_2) mod n$ 的签名为 #blank(w: 8em)。]
#gap
#question[MD5 的分组、摘要、长度字段各占 #blank(w: 4em)、#blank(w: 4em)、#blank(w: 4em) 位。]
#gap
#question[AES 中的四种操作是 #blank()、#blank()、#blank()、#blank()。]

#pagebreak()
= 简答题（共 4 题）
#question[数字签名方案有哪两类？公钥加密算法需要满足什么条件才能实现数字签名？]
#gap
#question[请举出三个群的例子，并给出各群的单位元以及其中元素的逆元。]
#gap
#question[已知 $2^n$ 不是素数，试给出有限域 $"GF"(2^n)$ 的构造方法。\ 请从元素构成和二元运算两方面阐述。]
#v(1.15fr)
#question[写出人工智能内生安全中针对 AI 的三类攻击。\ 仅在测试时对输入图片添加微小扰动使模型误分类，属于哪一类？模型参数是否改变？]
#gap

#pagebreak()
= 计算题（共 3 题）
#question[
  设 $p = 23$，$F = ZZ slash (p)$，椭圆曲线 $E_23(1, 4)$ 的方程为 $y^2 = x^3 + x + 4$。
  + 该椭圆曲线由哪些点组成？给出 3 个点即可，不包含 $P$、$Q$ 两点。
  + 计算 $P + Q$，其中 $P = (13, 11)$，$Q = (7, 3)$。
]
#gap
#question[
  在 RSA 加密体制中，已知素数 $p = 5$，$q = 13$，公钥指数 $e = 5$。请写出计算过程。
  + 求 $n$、$phi(n)$ 及私钥指数 $d$（取 $e$ 模 $phi(n)$ 的最小正逆元）。
  + 若已知明文 $m = 7$，求对应的密文。
  + 若另一密文 $c = 23$，求对应的明文。
]
#v(1.15fr)
#question[
  在有限域 $"GF"(2^8)$ 中，已知
  $
    f(x) &= x^6 + x^4 + x^2 + x + 1, \
    g(x) &= x^7 + x, \
    h(x) &= x^8 + x^4 + x^3 + x + 1.
  $
  计算 $f(x) times g(x) mod h(x)$，并给出具体过程。
]
#gap
