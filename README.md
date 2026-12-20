# k-storage-bitmap

K0672 · 位图索引 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

位图索引按位逻辑计算器，支持 AND/OR/AND_NOT 组合并计算精确命中行数(popcount)与首个命中行号。

## 架构与安装

根门面 [`storage_bitmap.k`](storage_bitmap.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import storage_bitmap;`：

```sh
k add kense-labs/k-storage-bitmap --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](storage_bitmap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：操作码 0..3 与 4 位位图掩码组合共 64 组位图查询。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
