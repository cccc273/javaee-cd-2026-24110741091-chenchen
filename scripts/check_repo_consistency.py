# -*- coding: utf-8 -*-
"""课程设计仓库文档—代码—数据库一致性自动检查（仅使用 Python 标准库）。

运行：python scripts/check_repo_consistency.py
检查项：必需文件、README 相对链接、重复文件、配置外置、/health、score 字段与外键、Git LFS 配置。
"""
from __future__ import annotations

import hashlib
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
results: list[tuple[bool, str]] = []


def check(condition: bool, message: str) -> None:
    results.append((bool(condition), message))


def read(rel: str) -> str:
    return (ROOT / rel).read_text(encoding="utf-8")


# 1. 必需文件与规范目录
required = [
    "README.md", "DEPLOY.md", "AI_LOG.md", "架构与数据库文档.md", "CONTRIBUTING.md",
    "pom.xml", "Dockerfile", "docker-compose.yml", ".dockerignore",
    ".github/workflows/docker-compose-smoke.yml", "db/init.sql", ".gitattributes",
    "src/main/resources/db.properties",
    "src/main/java/com/chenchen/banjiguanli/util/DBUtil.java",
    "src/main/java/com/chenchen/banjiguanli/controller/HealthServlet.java",
    "src/main/java/com/chenchen/banjiguanli/filter/LoginFilter.java",
    "src/main/java/com/chenchen/banjiguanli/service/ScoreService.java",
    "src/main/java/com/chenchen/banjiguanli/exception/ServiceException.java",
    "docs/需求/需求规格说明书.md",
    "docs/设计/架构设计说明书.md", "docs/设计/数据库设计说明书.md", "docs/设计/接口清单.md",
    "docs/测试/测试用例集.md", "docs/测试/测试报告.md",
    "docs/测试/缺陷登记与回归记录.md", "docs/测试/安全自查表.md",
    "docs/评审整改记录.md",
    "scripts/verify_deploy.py", "scripts/verify_core_rules.py",
]
missing = [rel for rel in required if not (ROOT / rel).is_file()]
check(not missing, "必需文件存在" + (f"；缺失={missing}" if missing else f"（{len(required)} 项）"))

# 2. 需求文档只保留 docs/ 下唯一规范版本
check(not (ROOT / "需求文档.md").exists(), "根目录无重复 需求文档.md，规范版本唯一位于 docs/需求/需求规格说明书.md")

# 3. README 本地相对链接全部可解析
readme = read("README.md")
links = re.findall(r"\[[^\]]+\]\(([^)]+)\)", readme)
local_links = []
bad_links = []
for link in links:
    target = link.strip().strip("<>")
    if target.startswith(("http://", "https://", "#", "mailto:")):
        continue
    target = target.split("#", 1)[0]
    if not target:
        continue
    local_links.append(target)
    if not (ROOT / target).exists():
        bad_links.append(target)
check(bool(local_links) and not bad_links, f"README 本地相对链接可解析（{len(local_links)} 个）" + (f"；失效={bad_links}" if bad_links else ""))

# 4. 完全相同内容文件检查（排除 .git/target 等运行产物）
SKIP_DIRS = {".git", "target", "node_modules", "__pycache__", ".idea", ".vscode"}
hashes: dict[str, list[str]] = defaultdict(list)
for p in ROOT.rglob("*"):
    if not p.is_file() or any(part in SKIP_DIRS for part in p.parts):
        continue
    # 已检出的 PDF 实际内容也纳入；Git LFS 指针/实体都不应出现两份完全相同副本
    h = hashlib.sha256(p.read_bytes()).hexdigest()
    hashes[h].append(p.relative_to(ROOT).as_posix())
duplicates = {h: paths for h, paths in hashes.items() if len(paths) > 1}
check(not duplicates, "无内容完全相同的重复文件" + (f"；重复={list(duplicates.values())}" if duplicates else ""))

# 5. DBUtil 配置外置真实实现
dbutil = read("src/main/java/com/chenchen/banjiguanli/util/DBUtil.java")
check('getResourceAsStream("db.properties")' in dbutil, "DBUtil 从类路径读取 db.properties")
check('System.getProperty("db.url"' in dbutil and 'System.getProperty("db.username"' in dbutil and 'System.getProperty("db.password"' in dbutil,
      "DBUtil 支持 -Ddb.url/-Ddb.username/-Ddb.password 系统属性覆盖")
check('System.getenv("DB_URL")' in dbutil and 'System.getenv("DB_USERNAME")' in dbutil and 'System.getenv("DB_PASSWORD")' in dbutil,
      "DBUtil 支持 DB_URL/DB_USERNAME/DB_PASSWORD 环境变量覆盖")

# 6. /health 实现与过滤器放行
health = read("src/main/java/com/chenchen/banjiguanli/controller/HealthServlet.java")
login_filter = read("src/main/java/com/chenchen/banjiguanli/filter/LoginFilter.java")
check('@WebServlet("/health")' in health, "HealthServlet 映射 @WebServlet(\"/health\")")
check('out.println("app=UP")' in health and 'out.println("db=UP")' in health, "HealthServlet 输出 app=UP / db=UP")
check('path.equals("/health")' in login_filter, "LoginFilter 对 /health 匿名放行")

# 7. 数据库字段与外键
sql = read("db/init.sql")
check(bool(re.search(r"CREATE\s+TABLE\s+score\s*\(", sql, re.I)), "db/init.sql 包含 score 表定义")
check(bool(re.search(r"\bmodifier\s+VARCHAR\s*\(\s*50\s*\)", sql, re.I)), "score 表含最后修改人字段 modifier VARCHAR(50)")
check("last_modified_by" not in sql, "db/init.sql 不存在与 modifier 重复的 last_modified_by 字段")
check(bool(re.search(r"UNIQUE\s+KEY\s+uk_student_course\s*\(\s*student_id\s*,\s*course_name\s*\)", sql, re.I)), "score 表含唯一键 uk_student_course(student_id, course_name)")
check(bool(re.search(r"FOREIGN\s+KEY\s*\(\s*student_id\s*\)\s+REFERENCES\s+student\s*\(\s*id\s*\)\s+ON\s+DELETE\s+RESTRICT", sql, re.I)),
      "score 表含外键 FOREIGN KEY(student_id) REFERENCES student(id) ON DELETE RESTRICT")

java_files = list((ROOT / "src/main/java").rglob("*.java"))
java_last_modify = [p.name for p in java_files if "last_modified_by" in p.read_text(encoding="utf-8", errors="ignore")]
check(not java_last_modify, "Java 源码统一使用 modifier 语义，无 last_modified_by 引用" + (f"；发现={java_last_modify}" if java_last_modify else ""))

# 8. 文档与实现一致：需求/数据库文档明确 modifier；架构文档明确 DBUtil、/health、DEPLOY 与测试材料
req = read("docs/需求/需求规格说明书.md")
db_doc = read("docs/设计/数据库设计说明书.md")
arch_doc = read("docs/设计/架构设计说明书.md")
check("modifier" in req and "最后修改人" in req, "需求规格说明书使用实际字段 modifier 描述最后修改人")
check("modifier" in db_doc and "fk_score_student" in db_doc and "REFERENCES" in db_doc and "ON DELETE RESTRICT" in db_doc,
      "数据库设计说明书包含 modifier 与 fk_score_student 外键及 ON DELETE RESTRICT")
check("DBUtil" in arch_doc and "db.properties" in arch_doc and "系统属性" in arch_doc, "架构设计说明书描述 DBUtil/db.properties/配置覆盖")
check("HealthServlet" in arch_doc and "/health" in arch_doc, "架构设计说明书描述 HealthServlet 与 /health")
check("DEPLOY.md" in readme and (ROOT / "DEPLOY.md").is_file(), "README 引用的 DEPLOY.md 真实存在")
check("docs/测试/测试用例集.md" in readme and "docs/测试/缺陷登记与回归记录.md" in readme
      and (ROOT / "docs/测试/测试用例集.md").is_file() and (ROOT / "docs/测试/缺陷登记与回归记录.md").is_file(),
      "README 引用的测试用例集/缺陷登记与回归记录真实存在")

# 9. Git LFS 配置（PDF 报告）
gitattributes = read(".gitattributes")
check("*.pdf filter=lfs diff=lfs merge=lfs -text" in gitattributes, ".gitattributes 配置 *.pdf 由 Git LFS 管理")
review = read("docs/评审整改记录.md")
check("J.4A" in readme and "J.4A" in review, "README 与评语整改记录包含已确认的抽题编号 J.4A")

# 10. Service 异常转换与部署/验证材料
service_exception = read("src/main/java/com/chenchen/banjiguanli/exception/ServiceException.java")
check("class ServiceException extends RuntimeException" in service_exception,
      "ServiceException 为运行时业务异常")
service_files = sorted((ROOT / "src/main/java/com/chenchen/banjiguanli/service").glob("*.java"))
service_texts = {p.name: p.read_text(encoding="utf-8") for p in service_files}
bad_throws = [name for name, text in service_texts.items() if re.search(r"throws\s+SQLException", text)]
check(not bad_throws, "Service 层方法不再向上层声明 SQLException" + (f"；发现={bad_throws}" if bad_throws else ""))
bad_wrap = [name for name, text in service_texts.items()
            if "catch (SQLException" not in text or "new ServiceException" not in text]
check(not bad_wrap, "Service 层捕获 SQLException 并转换为 ServiceException" + (f"；发现={bad_wrap}" if bad_wrap else ""))
controller_files = sorted((ROOT / "src/main/java/com/chenchen/banjiguanli/controller").glob("*.java"))
bad_controllers = [p.name for p in controller_files
                   if "java.sql.SQLException" in p.read_text(encoding="utf-8") or "throws SQLException" in p.read_text(encoding="utf-8")]
check(not bad_controllers, "Controller 不直接依赖 SQLException" + (f"；发现={bad_controllers}" if bad_controllers else ""))
check("catch (ServiceException" in read("src/main/java/com/chenchen/banjiguanli/controller/ScoreSaveServlet.java"),
      "Controller 捕获 ServiceException 且不向用户传递 SQL 细节")
check("FROM tomcat:9" in read("Dockerfile") and "mysql:8.0" in read("docker-compose.yml"),
      "Dockerfile/docker-compose.yml 保持 Tomcat9 + MySQL8 基线")
check("verify_core_rules.py" in readme and "verify_core_rules.py" in read("DEPLOY.md"),
      "README 与 DEPLOY 引用核心业务规则验证脚本")

# 11. Docker 多阶段构建、Compose 实测工作流与容器初始化字符集
dockerfile = read("Dockerfile")
compose = read("docker-compose.yml")
workflow = read(".github/workflows/docker-compose-smoke.yml")
check("FROM maven:3.9.9-eclipse-temurin-11 AS build" in dockerfile
      and "FROM tomcat:9.0.99-jdk11-temurin" in dockerfile
      and "COPY --from=build /build/target/banjiguanli.war" in dockerfile,
      "Dockerfile 为 Maven 构建 + Tomcat 9.0.99 运行的多阶段构建")
check("build:" in compose and "service_healthy" in compose and "DB_URL" in compose and "mysql-data" in compose,
      "Compose 定义应用构建、MySQL 健康依赖、数据库连接环境变量与持久化卷")
check("docker compose config --quiet" in workflow
      and "docker compose up -d --build" in workflow
      and "verify_core_rules.py" in workflow
      and "docker compose down -v" in workflow,
      "GitHub Actions 真实构建/启动/部署验证/核心规则回归/清理 Compose 环境")
check(re.search(r"^\s*SET\s+NAMES\s+utf8mb4\s*;", sql, re.I | re.M) is not None,
      "db/init.sql 显式 SET NAMES utf8mb4，保证容器首次初始化中文不乱码")
check((ROOT / ".dockerignore").is_file() and "target" in read(".dockerignore"),
      ".dockerignore 存在且排除 target 等宿主构建产物")

# 输出
passed = sum(1 for ok, _ in results if ok)
failed = len(results) - passed
for ok, message in results:
    print(("[PASS] " if ok else "[FAIL] ") + message)
print(f"\n一致性检查结果：{passed}/{len(results)} 通过" + ("" if failed == 0 else f"，{failed} 项失败"))
sys.exit(0 if failed == 0 else 1)
