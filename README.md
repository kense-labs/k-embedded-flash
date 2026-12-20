# k-embedded-flash

K1143 · 闪存分页写入 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

NOR 闪存分页写入模型，强制写前页已擦除且长度对齐写字粒度，断电模拟时仅完整提交记录可读。

## 架构与安装

根门面 [`embedded_flash.k`](embedded_flash.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import embedded_flash;`：

```sh
k add kense-labs/k-embedded-flash --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](embedded_flash.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：页擦除态、写长度对齐、断电模拟标志与页号共 32 组闪存写入校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
