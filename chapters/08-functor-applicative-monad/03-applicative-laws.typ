#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "5.3. 应用函子的契约")

#metadata(none) <applicative-laws>

就像 、 以及实现了  和  的类型一样， 也有一套所有实例都应遵守的规则。

应用函子应该遵循四条规则：

+ 应遵循同一律，即
+ 应遵循函数复合律，即
+ 对纯操作进行排序应等同于无操作，即 `=`
+ 纯操作的顺序不应影响结果，即

要检验对于  实例的这些规则，首先将  展开为 。

第一条规则表明 。  的  定义指明，这与  相同，这是已被检查过的  规则之一。

第二条规则指出 。 如果 、 或  中有任何一个是 ，则两边均为 ，因此该属性成立。 假设  是 ， 是 ， 是 ，那么这等价于声明 。 对两边求值得到相同的结果：

第三条规则直接源于  的定义：

在第四种情况下，假设  是 ，因为如果它是 ，则等式的两边都是 。  的求值结果直接为 ，正如  也是如此。

== 所有的应用函子都是函子 <applicatives-are-functors>

的两个运算符足以定义 ：

然而，只有当  的契约保证了  的契约时，这才能用于实现 。  的第一条规则是 ，这直接源于  的第一条规则。  的第二条规则是 。 这里展开  的定义得到 。 利用纯操作排序等同于无操作的规则，左边可以重写为 。 这是应用函子遵循函数复合律规则的一个实例。

这证明了  扩展  的定义是合理的，其中  的默认定义是根据  和  给出的：

== 所有的单子都是应用函子 <monads-are-applicative>

的实例已经需要  的实现。 结合 ，这足以定义 ：

再次检查  契约是否蕴含  契约，如果  扩展了 ，这将允许将其用作  的默认定义。

本节的其余部分包含一个论证，即这个基于  的  实现实际上满足  契约。 函数式编程的美妙之处之一在于，这种论证可以用纸笔推导出来，使用的就是 #cross-link("/chapters/03-getting-to-know/01-evaluating.typ")[关于求值表达式的初始章节] 中的求值规则。 在阅读这些论证时思考操作的含义有时会有助于理解。

将 `do` 记法替换为显式使用 `>>=` 可以更容易地应用  规则：

要检查此定义是否遵循同一律，请检查 。 左侧等价于 。 中间的 unit 函数可以立即消除，得到 。 利用  是 `>>=` 的左单位元这一事实，这等同于 ，即 。 因为  与  相同，这等同于 ，并且利用  是 `>>=` 的右单位元这一事实，可以得到 。

这种非正式的推理可以通过一些重新格式化使其更易于阅读。 在下表中，将 “`EXPR1 ={ REASON }= EXPR2`” 读作 “`EXPR1` 与 `EXPR2` 相同，因为 `REASON`”：

#callout(title: "Reason")[
is a left identity of `>>=`
]

#callout(title: "Reason")[
Reduce the call to
]

#callout(title: "Reason")[
is the same as
]

#callout(title: "Reason")[
is a right identity of `>>=`
]

要检查它是否遵循函数复合律，请检查 。 第一步是用  的这个定义替换 `<*>`。 之后，使用  契约中的同一律和结合律规则进行一系列（有点长）步骤，足以从一个推导到另一个：

#callout(title: "Reason")[
Definition of
]

#callout(title: "Reason")[
is a left identity of `>>=`
]

#callout(title: "Reason")[
Insertion of parentheses for clarity
]

#callout(title: "Reason")[
Associativity of `>>=`
]

#callout(title: "Reason")[
is a left identity of `>>=`
]

#callout(title: "Reason")[
Associativity of `>>=`
]

#callout(title: "Reason")[
is a left identity of `>>=`
]

#callout(title: "Reason")[
Definition of function composition
]

#callout(title: "Reason")[
Time to start moving backwards!  is a left identity of `>>=`
]

#callout(title: "Reason")[
Associativity of `>>=`
]

#callout(title: "Reason")[
Associativity of `>>=`
]

#callout(title: "Reason")[
This includes the definition of
]

#callout(title: "Reason")[
This also includes the definition of
]

要检查对纯操作进行排序是否等同于无操作：

#callout(title: "Reason")[
Replacing  with its definition
]

#callout(title: "Reason")[
is a left identity of `>>=`
]

#callout(title: "Reason")[
is a left identity of `>>=`
]

最后，要检查纯操作的顺序是否不影响结果：

#callout(title: "Reason")[
Definition of
]

#callout(title: "Reason")[
is a left identity of `>>=`
]

#callout(title: "Reason")[
Clever replacement of one expression by an equivalent one that makes the rule match
]

#callout(title: "Reason")[
is a left identity of `>>=`
]

#callout(title: "Reason")[
Definition of
]

这证明了  扩展  的定义是合理的，其中  的默认定义如下：

自己的  默认定义意味着每个  实例也会自动生成  和  实例。

== 附加规定 <additional-stipulations>

除了遵守与每个类型类相关的单独契约外，、 和  的组合实现应该与这些默认实现等效地工作。 换句话说，同时提供  和  实例的类型，其  实现不应与  实例生成的默认实现版本有不同的工作方式。 这一点很重要，因为多态函数可能会被重构，用等效的 `<*>` 替换 `>>=` 的使用，或者用等效的 `>>=` 替换 `<*>` 的使用。 这种重构不应改变使用此代码的程序的含义。

这条规则解释了为什么不应使用  在  实例中实现 。 就其本身而言，它遵守单子契约。 然而，当它被用来实现  时，其行为与  本身并不等效。 为了看看它们的区别，以两个都返回错误的计算为例。 首先看一个应该返回两个错误的例子，一个来自验证函数（这也可能源于函数的先前参数），另一个来自验证参数：

将它们与  的  实例中的 `<*>` 版本结合使用，会导致两个错误都报告给用户：

使用 `>>=` 实现的  版本（这里重写为 ），结果只有第一个错误可用：
