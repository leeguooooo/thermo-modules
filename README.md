# Thermo Modules

Third-party WebAssembly modules for [Thermo](https://github.com/leeguooooo/thermo). Contributors submit source code. CI builds and signs the packages after review.

## 提交模块

在 `modules/<模块 id>/` 下提交以下三个部分。具体格式见 [Thermo 模块文档](https://github.com/leeguooooo/thermo/blob/main/docs/module-market.md)。

| 文件 | 审查内容 |
| --- | --- |
| `source/` | 模块实现 |
| `module.json` | 模块信息与声明的能力 |
| `build.sh` | 如何从源码构建模块 |

## 审核与发布

- 合入后 CI 从源码重新构建，用流水线私钥签名，发布安装包，并重新生成 `registry.json`（不要手改）。
- App 只安装能用内置公钥（key id `837732e103c46dad`）验证的安装包。
