#import "@preview/shiroa:0.4.0": *

#show: book

#book-meta(
  title: "Lean 函数式编程",
  authors: ("David Thrane Christiansen",),
  repository: "https://github.com/Lean-zh/fp-lean-zh",
  summary: [
    - #prefix-chapter("chapters/00-preface.typ")[Preface]
    = 简介
    - #prefix-chapter("chapters/01-introduction.typ")[简介]
    - #prefix-chapter("chapters/01-introduction/01-getting-lean.typ")[获取 Lean]
    - #prefix-chapter("chapters/01-introduction/02-typographical-conventions.typ")[排版约定]
    - #prefix-chapter("chapters/01-introduction/03-unicode.typ")[Unicode字符]
    - #prefix-chapter("chapters/01-introduction/04-release-history.typ")[发布历史]
    - #prefix-chapter("chapters/01-introduction/05-about-the-author.typ")[关于作者]
    - #prefix-chapter("chapters/01-introduction/06-license.typ")[许可证]
    = 致谢
    - #prefix-chapter("chapters/02-acknowledgments.typ")[致谢]
    = 1. 了解 Lean
    - #chapter("chapters/03-getting-to-know.typ")[1. 了解 Lean]
    - #chapter("chapters/03-getting-to-know/01-evaluating.typ")[1.1. 求值表达式]
    - #chapter("chapters/03-getting-to-know/02-getting-to-know-types.typ")[1.2. 类型]
    - #chapter("chapters/03-getting-to-know/03-functions-and-definitions.typ")[1.3. 函数和定义]
    - #chapter("chapters/03-getting-to-know/04-structures.typ")[1.4. 结构]
    - #chapter("chapters/03-getting-to-know/05-datatypes-and-patterns.typ")[1.5. 数据类型和模式匹配]
    - #chapter("chapters/03-getting-to-know/06-polymorphism.typ")[1.6. 多态性]
    - #chapter("chapters/03-getting-to-know/07-getting-to-know-conveniences.typ")[1.7. 附加语法]
    - #chapter("chapters/03-getting-to-know/08-getting-to-know-summary.typ")[1.8. 总结]
    = 2. Hello, World!
    - #chapter("chapters/04-hello-world.typ")[2. Hello, World!]
    - #chapter("chapters/04-hello-world/01-running-a-program.typ")[2.1. 运行程序]
    - #chapter("chapters/04-hello-world/02-step-by-step.typ")[2.2. 逐步执行]
    - #chapter("chapters/04-hello-world/03-starting-a-project.typ")[2.3. 创建项目]
    - #chapter("chapters/04-hello-world/04-example-cat.typ")[2.4. 实例： cat]
    - #chapter("chapters/04-hello-world/05-hello-world-conveniences.typ")[2.5. 额外的便利功能]
    - #chapter("chapters/04-hello-world/06-hello-world-summary.typ")[2.6. 总结]
    = 插曲：命题、证明与索引
    - #prefix-chapter("chapters/05-props-proofs-indexing.typ")[插曲：命题、证明与索引]
    - #prefix-chapter("chapters/05-props-proofs-indexing/01-propositions-and-proofs.typ")[命题与证明]
    - #prefix-chapter("chapters/05-props-proofs-indexing/02-tactics.typ")[策略]
    - #prefix-chapter("chapters/05-props-proofs-indexing/03-connectives.typ")[连词]
    - #prefix-chapter("chapters/05-props-proofs-indexing/04-evidence-passing.typ")[证据作为参数]
    - #prefix-chapter("chapters/05-props-proofs-indexing/05-indexing-without-evidence.typ")[无证据的索引]
    - #prefix-chapter("chapters/05-props-proofs-indexing/06-props-proofs-indexing-messages.typ")[可能遇到的消息]
    = 3. 重载与类型类
    - #chapter("chapters/06-type-classes.typ")[3. 重载与类型类]
    - #chapter("chapters/06-type-classes/01-positive-numbers.typ")[3.1. 正数]
    - #chapter("chapters/06-type-classes/02-tc-polymorphism.typ")[3.2. 类型类与多态]
    - #chapter("chapters/06-type-classes/03-out-params.typ")[3.3. 控制实例搜索]
    - #chapter("chapters/06-type-classes/04-indexing.typ")[3.4. 数组和索引]
    - #chapter("chapters/06-type-classes/05-standard-classes.typ")[3.5. 标准类]
    - #chapter("chapters/06-type-classes/06-coercions.typ")[3.6. 强制类型转换]
    - #chapter("chapters/06-type-classes/07-type-class-conveniences.typ")[3.7. 其他便利功能]
    - #chapter("chapters/06-type-classes/08-type-classes-summary.typ")[3.8. 总结]
    = 4. 单子
    - #chapter("chapters/07-monads.typ")[4. 单子]
    - #chapter("chapters/07-monads/01-monad-api-examples.typ")[4.1. 一个API，多种应用]
    - #chapter("chapters/07-monads/02-monad-type-class.typ")[4.2. Monad类型类]
    - #chapter("chapters/07-monads/03-monads-arithmetic-example.typ")[4.3. 例子：利用单子实现算术表达式求值]
    - #chapter("chapters/07-monads/04-monad-do-notation.typ")[4.4. 单子的  do -记法]
    - #chapter("chapters/07-monads/05-io-monad.typ")[4.5. IO 单子]
    - #chapter("chapters/07-monads/06-monads-conveniences.typ")[4.6. 其他便利功能]
    - #chapter("chapters/07-monads/07-monads-summary.typ")[4.7. 总结]
    = 5. 函子、应用函子和单子
    - #chapter("chapters/08-functor-applicative-monad.typ")[5. 函子、应用函子和单子]
    - #chapter("chapters/08-functor-applicative-monad/01-structure-inheritance.typ")[5.1. 结构体和继承]
    - #chapter("chapters/08-functor-applicative-monad/02-applicative.typ")[5.2. 应用函子]
    - #chapter("chapters/08-functor-applicative-monad/03-applicative-laws.typ")[5.3. 应用函子的契约]
    - #chapter("chapters/08-functor-applicative-monad/04-alternative.typ")[5.4. 选择子]
    - #chapter("chapters/08-functor-applicative-monad/05-universe-levels.typ")[5.5. 宇宙]
    - #chapter("chapters/08-functor-applicative-monad/06-complete-definitions.typ")[5.6. 完整定义]
    - #chapter("chapters/08-functor-applicative-monad/07-structure-applicative-monad-summary.typ")[5.7. 总结]
    = 6. 单子转换器
    - #chapter("chapters/09-monad-transformers.typ")[6. 单子转换器]
    - #chapter("chapters/09-monad-transformers/01-io-reader.typ")[6.1. 组合 IO 与 Reader]
    - #chapter("chapters/09-monad-transformers/02-construction-kit.typ")[6.2. 单子构建工具包]
    - #chapter("chapters/09-monad-transformers/03-monad-transformer-order.typ")[6.3. 对单子转换器排序]
    - #chapter("chapters/09-monad-transformers/04-more-do-features.typ")[6.4. 更多 do 的特性]
    - #chapter("chapters/09-monad-transformers/05-monad-transformer-conveniences.typ")[6.5. 其他便利功能]
    - #chapter("chapters/09-monad-transformers/06-monad-transformer-summary.typ")[6.6. 总结]
    = 7. 使用依值类型编程
    - #chapter("chapters/10-programming-with-dependent-types.typ")[7. 使用依值类型编程]
    - #chapter("chapters/10-programming-with-dependent-types/01-indexed-families.typ")[7.1. 索引族]
    - #chapter("chapters/10-programming-with-dependent-types/02-universe-pattern.typ")[7.2. 宇宙设计模式]
    - #chapter("chapters/10-programming-with-dependent-types/03-typed-queries.typ")[7.3. 实际案例：类型化查询]
    - #chapter("chapters/10-programming-with-dependent-types/04-indices-parameters-universe-levels.typ")[7.4. 索引、参量和宇宙层级]
    - #chapter("chapters/10-programming-with-dependent-types/05-dependent-type-pitfalls.typ")[7.5. 使用依值类型编程的陷阱]
    - #chapter("chapters/10-programming-with-dependent-types/06-dependent-types-summary.typ")[7.6. 总结]
    = 插曲：策略、归纳与证明
    - #prefix-chapter("chapters/11-tactics-induction-proofs.typ")[插曲：策略、归纳与证明]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/01-proofs-and-uis.typ")[一个关于证明与用户界面的说明]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/02-recursion-vs-induction.typ")[递归和归纳]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/03-induction-tactic.typ")[归纳策略]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/04-tactic-golf.typ")[策略高尔夫]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/05-induction-other-types.typ")[其他数据类型的归纳]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/06-grind.typ")[grind  策略]
    - #prefix-chapter("chapters/11-tactics-induction-proofs/07-tactics-induction-proofs-exercises.typ")[练习]
    = 8. 编程、证明与性能
    - #chapter("chapters/12-programs-proofs-performance.typ")[8. 编程、证明与性能]
    - #chapter("chapters/12-programs-proofs-performance/01-tail-recursion.typ")[8.1. 尾递归]
    - #chapter("chapters/12-programs-proofs-performance/02-proving-tail-rec-equiv.typ")[8.2. 证明等价]
    - #chapter("chapters/12-programs-proofs-performance/03-array-termination.typ")[8.3. 数组与停机性]
    - #chapter("chapters/12-programs-proofs-performance/04-more-inequalities.typ")[8.4. 更多不等式]
    - #chapter("chapters/12-programs-proofs-performance/05-fin.typ")[8.5. 安全数组索引]
    - #chapter("chapters/12-programs-proofs-performance/06-insertion-sort-mutation.typ")[8.6. 插入排序与数组可变性]
    - #chapter("chapters/12-programs-proofs-performance/07-runtime-special-types.typ")[8.7. 特殊类型]
    - #chapter("chapters/12-programs-proofs-performance/08-programs-proofs-summary.typ")[8.8. 总结]
    = 9. 继续学习
    - #chapter("chapters/13-next-steps.typ")[9. 继续学习]
    - #chapter("chapters/13-next-steps/01-learning-lean.typ")[9.1. "学习 Lean"]
    - #chapter("chapters/13-next-steps/02-nextsteps-mathematics-in-lean.typ")[9.2. Lean 形式化数学]
    - #chapter("chapters/13-next-steps/03-nextsteps-dependent-types-computer-science.typ")[9.3. 在计算机科学中使用依值类型]
    - #chapter("chapters/13-next-steps/04-nextsteps-programming-dependent-types.typ")[9.4. 使用依值类型编程]
    - #chapter("chapters/13-next-steps/05-nextsteps-understanding-dependent-types.typ")[9.5. 理解依值类型]
  ],
)

// re-export page template and helpers
#import "/templates/page.typ": project
#import "/templates/helpers.typ": lean-output, example-file, callout
#let book-page = project
#let cross-link = cross-link
