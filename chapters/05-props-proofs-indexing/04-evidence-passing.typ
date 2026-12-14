#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "证据作为参数")

#metadata(none) <evidence-passing>

要让索引记法正常工作的最简单的方式之一，就是让执行数据结构查找的函数将所需的安全性证据作为参数。 例如，返回列表中第三个条目的函数通常不安全，因为列表可能包含零、一或两个条目：

然而，通过添加一个参数来强制调用者证明列表至少有三个条目，该参数包含索引操作安全的证据：

在本例中， 并不是一个检查 *是否*  有 2 个以上条目的程序。 它是一个可能是真或假的命题，参数  必须是它为真的证据。

当函数在一个具体的列表上调用时，它的长度是已知的。在这些情况下，`by decide` 可以自动构造证据：
