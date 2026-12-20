# k-vcs-commit

K0926 · 提交对象读取 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Git 提交对象解析器，解析 tree、parent 计数、author 与空行后的非空提交说明，拒绝缺失 tree 或无提交信息的损坏对象。

## 架构与安装

根门面 [`vcs_commit.k`](vcs_commit.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vcs_commit;`：

```sh
k add kense-labs/k-vcs-commit --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vcs_commit.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖根提交/普通提交/合并提交/缺 tree/缺 author/空提交信息共 24 组对象解析。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
