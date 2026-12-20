# k-graph-cut

K0771 · 最小割 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

s-t 最小割求解器，基于最大流饱和残留网络 BFS 划分源侧可达集 S，返回精确最小割容量与源侧节点数。

## 架构与安装

根门面 [`graph_cut.k`](graph_cut.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import graph_cut;`：

```sh
k add kense-labs/k-graph-cut --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](graph_cut.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 节点串联/并联容量组合与源汇边界共 32 组最小割划分。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
