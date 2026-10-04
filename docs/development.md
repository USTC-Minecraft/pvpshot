从仓库根目录运行下列命令。源码检查需要 Python 3.10+；agent 和官方引擎测试需要 JDK 25。工具不自动接受 EULA，不连接线上服务器。

```bash
python3 scripts/dev.py check
python3 scripts/dev.py datapacks
python3 scripts/dev.py agent --java-home /path/to/jdk-25 --server-jar /path/to/server.jar
python3 scripts/dev.py test --suite modes --java-home /path/to/jdk-25 --server-jar /path/to/server.jar
```

Java 和服务器路径也可用 `PVP_JAVA_HOME`、`PVP_SERVER_JAR` 环境变量提供。构建产物统一放在被 Git 忽略的 `build/` 下。官方 JAR 由开发者提供，构建器校验 SHA-1，并使用当前输出目录中的依赖缓存，不引用某台电脑的临时路径。

| 修改目标 | 主要入口 |
|---|---|
| 火焰弹、火箭路径与碰撞 | `legacy/tools/build_rifle.py`、`legacy/pvpshot/data/pvpshot/function/shot/` |
| 雪球区域与出生装备 | `legacy/tools/build_field.py`、`kit/`、`roll/` |
| 后续物品、药水、冷却 | `legacy/tools/build_balance_v7.py`、`build_balance_v8.py` |
| 弓弩、温雷、战斗机 | `GameplayRules.java` |
| SMG、霰弹枪、重武器 | `GameplayV8.java` |
| 点位、复活、恢复 | `legacy/tools/ustc_world/make_pack.py` 及 `balance_v*.py` |
| 炮台、炮与结构模板 | `legacy/tools/build_structures.py` |

当前生成器顺序是基础脚本 → v7 → v8，校园生成器也有版本覆盖。现有快照包含后续手工修改，尚未整理成单一配置的完整可重生成管线。因此统一入口只打包已核对的数据包快照，不在打包时偷偷运行全部生成器。修改生成器时，应在单独副本中生成并审查差异，将需要保留的手工变化补回生成来源。

新增武器时一起考虑：唯一物品标识、触发方式、伤害、冷却、弹量、遮挡、友伤、掉线/死亡/换局清理、补给入口与说明。伤害使用原生 API 或 `/damage`，保持来源、护甲和盾牌规则。

地图构建需自行提供原始世界，使用新输出目录：

```bash
cd legacy
python3 tools/ustc_world/build.py \
  --java-home /path/to/jdk-25 \
  --server-jar /path/to/server.jar \
  --source /path/to/authorized-campus-world \
  --work-dir ../build/map-work \
  --output ../build/map-export \
  --protection-agent ../build/agent/pvpshot-protection-26.2.jar
```

Java 改动需要重建并重启测试服。数据包 `/reload` 会执行 load，本工程会重新初始化比赛；物品组件变化还需重新领物品。不要在真实玩家正在玩的服上测试生成、恢复或模式切换。

格式化工具使用 [Black 26.5.1](https://github.com/psf/black/releases/tag/26.5.1) 与 [google-java-format 1.36.1](https://github.com/google/google-java-format/releases/tag/v1.36.1)。工具 JAR 放在本地 `runtime/`，不提交。

```bash
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements-dev.txt
.venv/bin/python -m black scripts legacy
/path/to/jdk-25/bin/java -jar runtime/google-java-format-1.36.1-all-deps.jar \
  --replace path/to/Changed.java
```
