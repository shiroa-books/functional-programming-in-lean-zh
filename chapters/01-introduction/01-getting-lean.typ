#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "获取 Lean")

#metadata(none) <getting-lean>

在编写并运行 Lean 所编写的程序之前，你需要在自己的计算机上设置 Lean。Lean 工具包括以下内容：

- `elan`：用于管理 Lean 编译器工具链，类似于 `rustup` 或 `ghcup`。
- `lake`：用于构建 Lean 包及其依赖项，类似于 `cargo`、`make` 或 Gradle。
- `lean`：用于对 Lean 文件进行类型检查和编译，并向程序员工具提供当前正在编写的文件的相关信息。   通常，`lean` 是由其他工具而非用户直接调用的。
- 编辑器插件，如 Visual Studio Code 或 Emacs，可与 `lean` 通信并方便地显示其信息。

有关安装 Lean 的最新说明，请参阅 #link("https://lean-lang.org/lean4/doc/quickstart.html")[Lean manual]。
