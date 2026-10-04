这里用于接入实际 Fabric 模组的原始工程，目前尚未收录。

已检查到的部署包仅含编译产物，版本、依赖与类列表见 [Fabric 部署包清单](../docs/fabric-inventory.md)。

需要从开发机取得完整目录，至少包括：

```text
fabric/
├── build.gradle 或 build.gradle.kts
├── settings.gradle 或 settings.gradle.kts
├── gradle.properties
├── gradlew / gradlew.bat
├── gradle/wrapper/
└── src/main/
    ├── java/
    └── resources/
        ├── fabric.mod.json
        └── 各 mixin 配置与数据资源
```

如有独立的 wind agent、mixin、资源包构建或嵌套模组设置，也需一并收录源码与依赖声明。`mods/*.jar` 和反编译结果不能代替原始源工程及其构建配置。

导入后先确认 Gradle 能构建，再记录产物与运行中的模组是否对应。未知的发布版本不得标为已验证。此目录没有伪造的 Fabric 入口或空实现。
