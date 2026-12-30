# 贡献与提交规范

本仓库为个人课程设计仓库，仍按可审查的团队规范维护，确保每次修改有清晰目的、可追溯、可验证。

## 1. 分支模型

- `main`：可运行、可提交评阅的主干版本；
- `dev`：集成分支，汇总已完成评审/自查的改动；
- `feature/<主题>`：功能或文档改动分支，例如 `feature/review-fixes`、`feature/lfs-reports`；
- 改动在功能分支完成并通过一致性检查后合并到 `dev`，节点验收后由 `dev` 合并到 `main`。

## 2. 提交信息规范（Conventional Commits）

提交标题统一使用：

```text
<type>(<scope>): <简短说明>
```

常用 `type`：

| 类型 | 用途 | 示例 |
| --- | --- | --- |
| `feat` | 新功能 | `feat(score): 增加成绩批量导入能力` |
| `fix` | 缺陷修复 | `fix(score): 修正成绩重复校验边界条件` |
| `docs` | 文档、README、AI_LOG | `docs(readme): 补充抽题编号 J.4A` |
| `test` | 测试用例、测试脚本 | `test(repo): 增加文档与代码一致性检查` |
| `refactor` | 重构且不改变外部行为 | `refactor(db): 迁移初始化脚本到 db 目录` |
| `chore` | 工程配置、依赖、忽略规则 | `chore(lfs): 使用 Git LFS 管理实验报告 PDF` |
| `merge` | 分支合并 | `merge(readme): 合并抽题编号补充到 dev` |

要求：

1. 标题简洁明确，不提交 `aa`、`fix`、`update`、`1` 等无意义信息；
2. 一次提交聚焦一件事，提交信息与改动内容一致；
3. 重大改动在正文说明“改了什么、为什么改、如何验证”；
4. 不再使用的功能分支可在合并后删除，合并历史保留在 `dev`/`main` 提交图中。

## 3. 提交前检查

```bash
python scripts/check_repo_consistency.py
mvn -B -ntp clean package
python scripts/verify_deploy.py <已部署应用地址>
# 已部署且数据库为 db/init.sql 干净基线时执行；脚本会清理自己的临时数据
python scripts/verify_core_rules.py <已部署应用地址>
# 具备 Docker 环境时（本机或 GitHub Actions）验证容器内构建与 Compose 启动
docker compose up -d --build && python scripts/verify_deploy.py http://127.0.0.1:8080/banjiguanli
```

- 文档链接必须指向真实存在的文件；
- 配置外置、`/health`、数据库字段与外键等文档承诺必须有代码/脚本证据；
- 本轮提交标题必须符合 Conventional Commits；不重写已发布历史来“美化”旧提交，保留哈希可追溯；
- `.github/workflows/docker-compose-smoke.yml` 必须在真实 Docker 中构建、启动、验证并清理；修改 Dockerfile、Compose 或数据库初始化脚本后需确认该工作流通过；
- 不再保留内容完全相同的重复文档副本，唯一规范版本见 `docs/需求/需求规格说明书.md`；
- PDF 等二进制文档由 Git LFS 管理，提交前确认 `git lfs ls-files` 包含预期文件。

## 4. 文档与代码一致性

- 需求变更同步更新 `docs/需求/需求规格说明书.md`；
- 架构/数据库/接口变更同步更新 `docs/设计/**` 与根目录综合文档 `架构与数据库文档.md`；
- 测试用例、测试报告、缺陷登记同步更新 `docs/测试/**`；
- AI 辅助的实质性协作按 `AI_LOG.md` 要求留痕；答辩、评语整改遵循课程学术诚信要求。
