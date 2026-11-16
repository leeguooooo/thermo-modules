# thermo-modules

Thermo 第三方模块（WebAssembly）的仓库。格式和流程见 [Thermo 文档](https://github.com/leeguooooo/thermo/blob/main/docs/module-market.md)。

- 提交模块：PR 加 `modules/<模块 id>/`（`source/`、`module.json`、`build.sh`）。审核看源码和清单里声明的能力。
- 合入后 CI 从源码重新构建，用流水线私钥签名，发布安装包，并重新生成 `registry.json`（不要手改）。
- App 只安装能用内置公钥（key id `837732e103c46dad`）验证的安装包。
