此目录是拟提交仓库根目录。原来的发布包、部署记录、玩家存档和原始地图都在仓库外，不要从上一级工作目录执行 `git add .`。

代码许可证为 Apache-2.0。上传前确认 Fabric 源工程是否补齐。需要的是可构建的原始工程及依赖声明，不能把线上模组 JAR 当作模组源码。

```bash
python3 scripts/dev.py check
# 要发布“包含 Fabric 源码的完整工程”时，这项检查也必须通过：
python3 scripts/check_repository.py --require-fabric

git status --short
git add README.md CONTRIBUTING.md LICENSE NOTICE .gitignore .gitattributes .editorconfig \
  pyproject.toml requirements-dev.txt docs scripts legacy fabric .github
git diff --cached --stat
git diff --cached --check
```

确认暂存内容后自行提交，创建 GitHub 空仓库并连接实际地址：

```bash
git commit -m "Organize PVP Shot source and development workflow"
git remote add origin https://github.com/OWNER/REPOSITORY.git
git push -u origin main
```

`OWNER/REPOSITORY` 必须换成你创建的仓库，仓库公开或私有由你选择。

源码仓库不放服务器程序、依赖 JAR、世界及玩家记录。构建产物放 `build/`；需要分发时另行制作 Release。Gradle wrapper JAR 是唯一预留的 JAR 例外，Fabric 导入时还应核对 wrapper 来源。校园地图如需分享，单独说明来源与授权。

GitHub Actions 只做静态检查和 Python 格式检查，不持有 SSH 密钥，也不自动部署。配置采用 [checkout](https://github.com/actions/checkout) 和 [setup-python](https://github.com/actions/setup-python) 的官方用法。
