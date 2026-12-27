// 编译命令  typst compile exam.typ exam.pdf
// 版式参考  https://github.com/arshtyi/SDU-Neural-Networks-And-Deep-Learning
#import "@preview/ezexam:0.3.1": EXAM, choices, exam-info, question, setup, title, zh-arabic

#let course = "大数据安全"
#let cohort = "24级计算机学院数据班"
#let edition = "回忆版"
#let repo = "https://github.com/NingRuo-code/SDU-Data-Security"

#let spacing = .65em
#let math-font = "New Computer Modern Math"
#let circled(n) = text(font: "SimSun", numbering("①", n))

#show: setup.with(
    mode: EXAM,
    resume: false,
    font: (
        (name: "Times New Roman", covers: "latin-in-cjk"),
        "SimSun",
        math-font,
    ),
    heading-font: ("SimHei", "SimSun"),
    heading-top: 0em,
    heading-bottom: .4em,
    line-height: spacing,
    par-spacing: spacing,
    enum-spacing: spacing,
    list-spacing: spacing,
    enum-numbering: circled,
    page-numbering: zh-arabic(prefix: course + "试题"),
    seal-line-student-info: (
        姓名: underline[~~~~~~~~~~~~~~~~~],
        学号: table(columns: 12, inset: .68em, []),
        班级: underline[~~~~~~~~~~~~~~~~~],
        座位号: table(columns: 2, inset: .68em, []),
    ),
)
#set par(justify: true)
#set text(lang: "zh", region: "CN")
#set heading(bookmarked: true)
#show math.equation: set text(font: math-font)

// 客观题整题排版，题间均分本页余量。列数由 ezexam 按选项宽度决定。
#let questions(..items) = {
    let whole = block.with(breakable: false, width: 100%, spacing: 0pt)
    items.pos().map(whole).join(v(1fr))
}
#let choices = choices.with(r-gap: spacing, top: spacing)
#let answer = box[（　　）。]
#let blank(width: 5em) = box(
    width: width,
    height: .9em,
    baseline: .13em,
    stroke: (bottom: .5pt),
)

#set document(
    title: [山东大学 #cohort《#course》期末试题（#edition）],
    description: "根据考场手稿与课程课件整理，含单选、多选、填空、简答和计算题。",
    date: none,
)
#title[山东大学 #underline[#course] 期末试题]
#exam-info(
    info: (
        班级: cohort,
        题量: "32 题",
        版本: edition,
        源码: link(repo + "/blob/main/exam.typ", underline[GitHub]),
    ),
    gap: 1.6em,
    top: .25em,
    bottom: .45em,
)
#align(center, text(size: 9.5pt)[本卷根据考场手稿与课程课件整理，供复习参考。])
#v(.5em)

= 单项选择题（共 10 题，每题只有一项符合题意）

#questions(
    question[
        DES 的有效密钥长度和分组长度分别是#answer
        #choices([56 位、56 位], [64 位、56 位], [56 位、64 位], [64 位、64 位])
    ],

    question[
        AES 算法中，直接提供非线性变换的操作是#answer
        #choices([字节代换], [行移位], [列混淆], [轮密钥加])
    ],

    question[
        RSA 公钥密码体制的设计所依据的数学困难问题是#answer
        #choices(
            [有限域上的离散对数问题],
            [椭圆曲线上的离散对数问题],
            [格上的最短向量问题],
            [大整数因数分解问题],
        )
    ],

    question[
        利用欧几里得算法，求得 $gcd(630, 462)$ 的值为#answer
        #choices(14, 21, 42, 84)
    ],

    // 第 5 题的四个选项及顺序按手稿保留。
    question[
        双密钥三重 DES 的密钥满足#answer
        #choices($K_1 = K_2$, $K_1 = K_3$, $K_2 = K_3$, $K_1 = K_2 = K_3$)
    ],

    // 第二讲，第 23 页。
    question[
        关于选择明文攻击（CPA），下列描述正确的是#answer
        #choices(
            [攻击者只能被动获取密文],
            [攻击者能选择密文并获得对应明文],
            [攻击者只能获得给定的明文及其密文],
            [攻击者能选择明文并获得对应密文],
        )
    ],

    question[
        数字签名主要用于实现#answer
        #choices(
            [来源认证、完整性验证和不可抵赖性],
            [消息保密和访问权限控制],
            [通信双方的会话密钥协商],
            [通信双方的身份匿名化],
        )
    ],

    question[
        计算 $2^123 mod 11$，结果为#answer
        #choices(2, 8, 4, 6)
    ],

    question[
        训练时植入带固定触发图案的样本，使模型遇到该图案时误分类，\
        面对普通样本仍表现正常。这属于#answer
        #choices([成员推理攻击], [模型窃取攻击], [后门攻击], [对抗样本攻击])
    ],

    // 第十二讲，第 25 至 27 页。仅针对课件中的 RSA 双模数直接嵌套方案。
    question[
        在课上的 RSA 嵌套方案中，用户 $A$ 的签名参数为
        $(N_A, e_A, d_A)$，用户 $B$ 的加密参数为 $(N_B, e_B, d_B)$。当
        $N_A < N_B$ 时，发送方 $A$ 和接收方 $B$ 的操作顺序分别是#answer
        #choices(
            [先加密后签名，先解密后验签],
            [先签名后加密，先验签后解密],
            [先加密后签名，先验签后解密],
            [先签名后加密，先解密后验签],
        )
    ],
)

#pagebreak()

= 多项选择题（共 5 题，每题至少有两项符合题意）

// 对应手稿第 11 至 15 题。
#questions(
    question[
        下列属于对称密码算法的是#answer
        #choices([AES], [RSA], [三重 DES], [ElGamal])
    ],

    question[
        下列算法中，基于离散对数问题（含椭圆曲线情形）设计的有#answer
        #choices([RSA], [ElGamal], [DSA], [ECDSA])
    ],

    question[
        密码学哈希函数通常要求的安全性质包括#answer
        #choices([抗原像性], [抗第二原像性], [可逆性], [抗碰撞性])
    ],

    // 第十二讲，第 6 至 8 页。
    question[
        关于数字签名，下列说法正确的有#answer
        #choices(
            [可用签名者的公钥验证签名],
            [同一人签署的不同文件可互换签名],
            [签名可保证消息内容的机密性],
            [发生争议时，第三方可核验签名],
        )
    ],

    // 第十三讲，第 21、45、50、62、69 至 70 页。
    question[
        根据课上介绍的大模型安全实验，下列说法正确的有#answer
        #choices(
            [经过 SFT 和 DPO 后，预训练数据污染造成的部分行为变化仍可观察到],
            [预训练数据污染实验中，各组模型在对齐后的越狱违规率均有上升],
            [图像问答中，回答仍与原图相关，但措辞和立场可能受到图像的影响],
            [量化实验比较了 NF4、FP4 和 GPTQ 三种量化方法],
        )
    ],
)

#v(1.5fr)
= 填空题（共 10 题，20 空）

#questions(
    question[信息安全中，C、I、A 依次指 #blank()、#blank()、#blank()。],

    question[香农提出的两项重要密码设计原则是 #blank() 和 #blank()。],

    question[AES 的字节运算在有限域 #blank() 上进行，域加法可用按位 #blank(width: 4em) 实现。],

    question[$7$ 在模 $26$ 下的最小正整数乘法逆元是 #blank()。],

    question[整数加法群是一个无限循环群，其生成元可以是 #blank()。],

    question[超声语音注入利用了麦克风电路的 #blank() 特性。],

    question[AES-192 的迭代轮数为 #blank(width: 4em) 轮，分组长度为 #blank(width: 4em) 位。],

    question[
        在不使用哈希函数且不作填充的 RSA 签名体制中，$x_1$ 和 $x_2$ 用同一私钥签名后分别为\
        $y_1$ 和 $y_2$，模数为 $n$，那么 $(x_1 times x_2) mod n$ 的签名为 #blank(width: 8em)。
    ],

    question[
        MD5 的分组、摘要、长度字段各占 #blank(width: 4em)、#blank(width: 4em)、#blank(width: 4em) 位。
    ],

    question[AES 中的四种操作是 #blank()、#blank()、#blank()、#blank()。],
)

#pagebreak()

// 主观题的题后留白用于手写作答。
#let question = question.with(bottom: 1fr)

= 简答题（共 4 题）

#question[数字签名方案有哪两类？公钥加密算法需要满足什么条件才能实现数字签名？]

#question[请举出三个群的例子，并给出各群的单位元以及其中元素的逆元。]

#question(bottom: 1.15fr)[
    已知 $2^n$ 不是素数，试给出有限域 $"GF"(2^n)$ 的构造方法。\
    请从元素构成和二元运算两方面阐述。
]

#question[
    写出人工智能内生安全中针对 AI 的三类攻击。\
    仅在测试时对输入图片添加微小扰动使模型误分类，属于哪一类？模型参数是否改变？
]

#pagebreak()

= 计算题（共 3 题）

#question[
    设 $p = 23$，$F = ZZ slash (p)$，椭圆曲线 $E_23(1, 4)$ 的方程为 $y^2 = x^3 + x + 4$。
    + 该椭圆曲线由哪些点组成？给出 3 个点即可，不包含 $P$、$Q$ 两点。
    + 计算 $P + Q$，其中 $P = (13, 11)$，$Q = (7, 3)$。
]

#question(bottom: 1.15fr)[
    在 RSA 加密体制中，已知素数 $p = 5$，$q = 13$，公钥指数 $e = 5$。请写出计算过程。
    + 求 $n$、$phi(n)$ 及私钥指数 $d$（取 $e$ 模 $phi(n)$ 的最小正逆元）。
    + 若已知明文 $m = 7$，求对应的密文。
    + 若另一密文 $c = 23$，求对应的明文。
]

#question[
    在有限域 $"GF"(2^8)$ 中，已知
    $
        f(x) &= x^6 + x^4 + x^2 + x + 1, \
        g(x) &= x^7 + x, \
        h(x) &= x^8 + x^4 + x^3 + x + 1.
    $
    计算 $f(x) times g(x) mod h(x)$，并给出具体过程。
]
