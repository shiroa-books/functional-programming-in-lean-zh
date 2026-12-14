#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "递归和归纳")

#metadata(none) <recursion-vs-induction>

上一章中的函数  和  可以从两个角度看待。 从一方面看，它们是递归函数，构建了命题的证明，就像其他递归函数可能构建列表、字符串或任何其他数据结构一样。 从另一方面上看，它们也对应于 _数学归纳法 (Mathematical Induction)_ 的证明。

数学归纳是一种证明技术，通过两个步骤证明一个命题对 _所有_ 自然数成立：

+ 证明该命题对 $0$ 成立。这称为 _基本情况(Base Case)_。
+ 在假设命题对某个任意选择的数 $n$ 成立的前提下，证明它对 $n + 1$ 成立。这称为 _归纳步骤(Induction Step)_。假设命题对 $n$ 成立的假设称为 _归纳假设(Induction Hypothesis)_。

因为我们不可能对 _每个_ 自然数进行检查，归纳提供了一种手段来编写原则上可以扩展到任何特定自然数的证明。 例如，如果需要对数字 3 进行具体证明，那么可以首先使用基本情况，然后归纳步骤三次，分别证明命题对 0、1、2，最后对 3 成立。 因此，它证明了该命题对所有自然数成立。
