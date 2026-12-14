#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "插曲：命题、证明与索引", is-chapter: true)

#metadata(none) <props-proofs-indexing>

与许多语言一样，Lean 使用方括号对数组和列表进行索引。 例如，若  定义如下：

则可以提取各个组件：

然而，试图提取第四个元素会导致编译时错误，而非运行时错误：

此错误消息表明 Lean 尝试自动数学证明 （即 ）， 这意味着查找是安全的，但它无法做到。越界错误是一类常见的错误，而 Lean 会利用其作为编程语言和定理证明器的双重特性来排除尽可能多的错误。

要理解它是如何工作的，需要理解三个关键概念：命题、证明与策略。
