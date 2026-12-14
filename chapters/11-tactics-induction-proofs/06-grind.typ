#import "/book.typ": book-page, cross-link, lean-output, example-file, callout
#show: book-page.with(title: "grind  策略")

#metadata(none) <grind>

`grind` 策略可以自动证明许多定理。 像 `simp` 一样，它接受一个可选的额外事实列表以供考虑或要展开的函数；与 `simp` 不同，它会自动考虑局部假设。 此外，`grind` 对特定数学领域的推理支持远强于 `simp` 的算术支持。  的证明可以重写为使用 `grind`：

因为本书中的证明相当温和，大多数证明都没有提供让 `grind` 展示其全部能力的机会。 然而，在本书后面的一些证明中，它非常方便。
