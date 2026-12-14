#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "Unicode字符")

#metadata(none) <unicode>

惯用的 Lean 代码会使用各种不属于 ASCII 的 Unicode 字符。例如，希腊字母（如 `α` 和 `β`） 和箭头（`→`）都出现在本书的第一章中。这使得 Lean 代码更接近于普通的数学记法。

在默认的 Lean 设置中，Visual Studio Code 和 Emacs 都允许使用反斜杠（`\`）后跟名称来输入这些字符。 例如，要输入 `α`，请键入 `\alpha`。要了解如何在 Visual Studio Code 中键入字符， 请将鼠标指向该字符并查看工具提示。在 Emacs 中，将光标置于相关字符上，然后使用 `C-c C-k` 即可查看提示。
