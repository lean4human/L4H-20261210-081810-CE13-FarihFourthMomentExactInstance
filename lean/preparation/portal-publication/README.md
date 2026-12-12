# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    An exact fourth-moment bound for mean efficiency

## Original statement

    At $\alpha=1$, consider Borel probability laws on $\mathbb R$ concentrated on $[0,\infty)$ with raw moments $m_1=1$, $m_2=\frac{5}{3}$, $m_3=3$, and $m_4=\frac{17}{3}$. Prove that every such law has mean efficiency $\mathbb E[(1+X)^{-1}]\le\frac{11}{18}$ and that the uniform law on $\{0,1,2\}$ satisfies all four moment constraints and attains this bound. Prove that no feasible law is concentrated on two real points. After dropping the fourth-moment constraint, show that the law assigning masses $\frac{10}{27},\frac{16}{27},\frac{1}{27}$ to $0,\frac{3}{2},3$, respectively, satisfies the first three moment constraints and has mean efficiency $\frac{37}{60}$, strictly greater than the mean efficiency of every law satisfying all four constraints.

## Source or original work

    Trureturing's preregistration in project issue 34960 and the fixed Lean proof document the exact instance. Badr Farih poses the general questions in Sharp Bounds on the Mean Efficiency of a Fluctuating Machine, arXiv:2609.15443v3, dated 24 September 2026, Section Ten, subsection Six, printed page thirty-two.

## Definitions and assumptions

    A law is a Borel probability measure $\mu$ on $\mathbb R$ with $\mu([0,\infty))=1$. A prescribed $k$-th raw moment requires $x\mapsto x^k$ to be $\mu$-integrable and equals $m_k=\int_{\mathbb R} x^k\,\mathrm d\mu(x)$. The prescribed four-moment vector is $(m_1,m_2,m_3,m_4)=(1,\frac{5}{3},3,\frac{17}{3})$. The efficiency parameter is $\alpha=1$ and $X$ has law $\mu$. Concentration on two real points means $\mu(\{a,b\})=1$ for some $a,b\in\mathbb R$, possibly with $a=b$.

## Source attribution

Authors: Trureturing

Location: The Trureturing problem dossier, lines 22 through 36, links the exact-event preregistration in project issue 34960 and records the selected moments and conclusions. The fixed Lean result theorem, lines 235 through 245, proves this instance.

Registration kind: `written-result`

Badr Farih posed the general fourth-moment and two-point questions in Section Ten, subsection Six, printed page thirty-two. Trureturing registered the project event, selected the moment vector and proved the exact instance in Lean.

Previous manuscript commit: `1f8a4d46cc7b608cab2699fb1eb3eb0d879378af`

## 中文题名

平均效率的四阶矩精确上界

## 中文题面

在 $\alpha=1$ 时，考虑集中于 $[0,\infty)$ 的 $\mathbb R$ 上的 Borel 概率分布，其原始矩为 $m_1=1$、$m_2=\frac{5}{3}$、$m_3=3$、$m_4=\frac{17}{3}$。证明任一此类分布的平均效率满足 $\mathbb E[(1+X)^{-1}]\le\frac{11}{18}$，且 $\{0,1,2\}$ 上的均匀分布满足全部四个矩约束并达到该上界。证明不存在集中在两个实数点上的可行分布。去掉四阶矩约束后，证明在 $0,\frac{3}{2},3$ 三点分别赋予概率 $\frac{10}{27},\frac{16}{27},\frac{1}{27}$ 的分布满足前三个矩约束，其平均效率为 $\frac{37}{60}$，严格大于满足全部四个矩约束的任一分布的平均效率。

## 中文假设

分布指 $\mathbb R$ 上满足 $\mu([0,\infty))=1$ 的 Borel 概率测度 $\mu$。指定第 $k$ 阶原始矩时，要求 $x\mapsto x^k$ 关于 $\mu$ 可积，且该矩为 $m_k=\int_{\mathbb R} x^k\,\mathrm d\mu(x)$。指定的四矩向量为 $(m_1,m_2,m_3,m_4)=(1,\frac{5}{3},3,\frac{17}{3})$。效率参数为 $\alpha=1$，且 $X$ 的分布为 $\mu$。集中在两个实数点上是指存在 $a,b\in\mathbb R$，使得 $\mu(\{a,b\})=1$，允许 $a=b$。

## 中文来源说明

Trureturing 的项目第 34960 号议题预登记和固定版本的 Lean 证明记录了这一精确实例。Badr Farih 在《Sharp Bounds on the Mean Efficiency of a Fluctuating Machine》（arXiv:2609.15443v3，2026 年 9 月 24 日）第十节第六小节、印刷第三十二页提出一般问题。

## Mathematical value

At an intermediate third raw moment, the fourth-moment constraint gives an attained upper bound below a value attainable with only three moments and excludes every two-point law.

## 中文价值说明

在一个中间第三原始矩值处，第四矩约束给出了可达上界，该上界低于仅约束前三个矩时的一个可达值，并排除了所有两点分布。
