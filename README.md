# k-publish-braille

K1959 · 点字转写 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

六点制盲文 (Grade-1 Braille) 点字转写器，将英文小写/大写字母、空格与数字 (自动插入数符 0x3C) 映射为 6 位点阵码并拒绝控制字符。

## 架构与安装

根门面 [`publish_braille.k`](publish_braille.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import publish_braille;`：

```sh
k add kense-labs/k-publish-braille --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](publish_braille.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：字母、空格、数字前缀与非法控制字符共 16 组点字转写验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
