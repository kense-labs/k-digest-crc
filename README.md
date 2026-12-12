# k-digest-crc

K 语言的循环冗余校验库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

IEEE CRC-32，支持分段续算与预期校验和比对。

## 使用

```k
import digest_crc from "kense-labs/k-digest-crc@main";
```

[实际接口](digest_crc.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为标准测试串每个切分点及每个单比特错误。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
