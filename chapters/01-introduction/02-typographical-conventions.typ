#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "排版约定")

#metadata(none) <typographical-conventions>

作为 *输入* 提供给 Lean 的代码示例格式如下：

上面最后一行（以 `#eval` 开头）是指示 Lean 计算答案的命令。Lean 的回复格式如下：

#lean-output("info")[
```text
8
```
]

Lean 返回的错误消息格式如下：

警告格式如下：

#lean-output("warning")[
```text
declaration uses 'sorry'
```
]
