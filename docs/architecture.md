项目把玩法代码、校园地图逻辑与底层事件处理分开。当前可见源码属于数据包 + Java agent 路线；Fabric 源工程仍待接入。

```mermaid
flowchart TD
    A[物品使用 / 玩家与世界 tick] --> B[pvpshot 通用玩法]
    A --> C[Java agent 原生事件]
    D[ustc_pvp 校园逻辑] --> B
    B <--> C
    D --> E[点位 / 基地 / 补给 / 复活 / 恢复]
    B --> F[武器 / 弹药 / 计分 / 回血]
    C --> G[精确命中 / 弓弩 / 温雷 / 战斗机 / 重武器]
    H[Python 生成工具] --> B
    H --> D
```

数据包入口是 `data/minecraft/tags/function/load.json` 与 `tick.json`。校园包先调用通用函数，再调用地图函数，并覆盖 `pvpshot:cfg/override`、`pvpshot:player/spawn_location` 和 `pvpshot:protection/check`。因此仅改通用函数，不一定改变校园世界里的最终行为。

状态存储方式：

| 载体 | 内容 |
|---|---|
| scoreboard | 模式、比分、弹药、换弹、脱战时间、动作请求、恢复进度 |
| command storage | 宏参数、地图构建和版本迁移标记 |
| marker / entity tags | 点位、复活候选、弹体、结构、所有者 |
| item components | 武器 ID、外观、冷却、耐久、附魔 |
| Java 内存与实体标签 | 连射截止、温雷、炮击队列、箭发射位置等 |

Java 入口位于 `legacy/server_protection/src/pvpshot/`：`ProtectionAgent` 安装挂钩，`ProtectionRules` 处理区域保护，`GameplayBridge` 处理类加载器边界，`GameplayRules` 与 `GameplayV8` 实现玩法。主 JAR 与 runtime JAR 必须配套。

这套 agent 绑定官方 26.2 的类及方法，不能直接装入任意 Minecraft 版本或与后来的 Fabric 实现混装。`fabric/` 的来源确认与实际构建完成前，不提供“当前线上模组可复现”的保证。

占点和死斗分别计算胜负。地图复原从私有模板维度分批复制，再重建设施。世界和模板维度是外部运行数据，不包含在代码仓库中。详细数值见 [旧版平衡表](../legacy/武器平衡表.md)，其时间范围不代表后来的 Fabric 版本。
