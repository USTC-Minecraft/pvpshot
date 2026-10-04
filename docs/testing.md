仓库检查、编译和玩法验收分别回答不同问题，不能互相替代。

| 检查 | 入口 | 能说明什么 |
|---|---|---|
| 静态仓库检查 | `python3 scripts/dev.py check` | Python / JSON 可解析，公开仓库内容与文档链接完整 |
| agent 编译 | `python3 scripts/dev.py agent ...` | 当前 Java 源码可针对指定官方引擎编译 |
| 官方引擎专项 | `python3 scripts/dev.py test --suite NAME ...` | 对应玩法在临时官方 GameTest 世界中的行为 |
| 客户端验收 | 连接独立测试服 | 视觉、操作、网络延迟下的手感 |
| Fabric 构建与回归 | 原始 Fabric 工程接入后提供 | 当前尚不能验证 |

可选专项：`weapons`、`rifle`、`field`、`modes`、`protection`、`balance`、`revision8`。恢复与地图构建由 `legacy/tools/ustc_world/build.py` 单独验证，依赖外部校园世界。

```bash
python3 scripts/dev.py test \
  --suite modes \
  --java-home /path/to/jdk-25 \
  --server-jar /path/to/server.jar
```

每个专项在 `build/tests/NAME/` 下运行，避免旧包残留污染另一项测试。日志及 XML 是本地结果，不提交。新增或修改断言应针对实际行为，例如同一 tick 两队同时到达胜利线、最后一发扣弹、切手不能绕过射速、墙体遮挡和死亡后清理。

以前发布的测试记录只证明对应时间的版本。本次源快照包含其后的修改，不能把历史 1131 条 PASS 直接当成本次或 Fabric 版本的验收结果。当前整理的实际检查结果写在 [整理记录](provenance.md)。
