#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "无证据的索引")

#metadata(none) <indexing-without-evidence>

在无法证明索引操作在边界内的情况下，还有其他选择。添加一个问号会产生一个 ， 如果索引在边界内，结果为 ，否则为 。例如：

还有一个版本，当索引超出边界时会使程序崩溃，而非返回一个 ：
