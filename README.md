# k-distributed-twophase

K0796 · 两阶段提交 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

两阶段提交(2PC)协调器，仅当全部参与者均投 YES(1) 时决议 COMMIT，任一 NO(2) 或失联(0) 强制全局 ABORT。

## 架构与安装

根门面 [`distributed_twophase.k`](distributed_twophase.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import distributed_twophase;`：

```sh
k add kense-labs/k-distributed-twophase --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](distributed_twophase.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 参与者投票状态(0=失联/1=YES/2=NO)全部 27 种组合与零参与者边界共 30 组 2PC 决议。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
