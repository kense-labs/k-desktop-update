# k-desktop-update

K1333 · 桌面更新清单 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

桌面应用更新清单校验器，严格防范版本降级攻击并校验签名有效性与通道匹配。

## 架构与安装

根门面 [`desktop_update.k`](desktop_update.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import desktop_update;`：

```sh
k add kense-labs/k-desktop-update --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](desktop_update.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前版本、目标版本、签名校验结果与更新通道共 48 组更新清单验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
