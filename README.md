# 班级学生成绩管理（banjiguanli）

> Java EE及高级开发课程设计个人项目仓库：`javaee-cd-2026-24110741091-chenchen`
> 本仓库由原选题仓库 `cccc273/banjiguanli` 的最终 JavaEE8 版本迁移而来，保留原有提交历史。

## 课程设计基本信息

| 项目 | 内容 |
| --- | --- |
| 课程 | Java EE及高级开发课程设计 |
| 题目 | 班级学生成绩管理（原选题） |
| 题目编号 / 抽题编号 | J.4A |
| 姓名 / 学号 / 班级 | 陈琛 / 24110741091 / 软件工程2班 |
| 仓库名称 | `javaee-cd-2026-24110741091-chenchen` |
| 技术基线 | JavaEE8（`javax.servlet.*`）+ JDK11 + Tomcat9 + Maven WAR + MySQL8 |

## 文档导航

| 文档 | 说明 |
| --- | --- |
| [架构与数据库文档.md](./架构与数据库文档.md) | 架构设计、ADR、分层/模块/部署图、ER 与三表设计、接口、安全与已知限制 |
| [AI_LOG.md](./AI_LOG.md) | AI 工具、用途、提示要点、产出摘要、采纳/修改/拒绝及验证记录 |
| [DEPLOY.md](./DEPLOY.md) | 手工部署与 Docker 部署步骤、验收命令、故障排查 |
| [docs/需求/需求规格说明书.md](./docs/需求/需求规格说明书.md) | 需求规格说明书唯一规范版本：背景与边界、角色、用例图/用例描述、FR/BR/NFR、验收标准 AC-01～AC-22 |
| [docs/设计/架构设计说明书.md](./docs/设计/架构设计说明书.md) | 架构设计单册（分层、模块、部署、ADR） |
| [docs/设计/数据库设计说明书.md](./docs/设计/数据库设计说明书.md) | 数据库设计单册（ER、字段、约束索引、查询路径） |
| [docs/设计/接口清单.md](./docs/设计/接口清单.md) | HTTP 页面路由与表单接口清单 |
| [docs/测试/测试用例集.md](./docs/测试/测试用例集.md) | 功能、业务规则、异常、安全与部署测试用例 |
| [docs/测试/测试报告.md](./docs/测试/测试报告.md) | 已有验证记录、本轮构建/静态核对与未覆盖范围 |
| [docs/测试/缺陷登记与回归记录.md](./docs/测试/缺陷登记与回归记录.md) | 已知缺陷、严重级别、处置与回归状态 |
| [docs/测试/安全自查表.md](./docs/测试/安全自查表.md) | SQL注入、认证授权、密码存储、CSRF/XSS、敏感配置自查 |
| [docs/评审整改记录.md](./docs/评审整改记录.md) | 逐条记录评审意见的核实证据、整改内容与验证结果 |
| [CONTRIBUTING.md](./CONTRIBUTING.md) | 分支模型、Conventional Commits 提交规范与文档/代码一致性检查 |

## AI 工具使用声明

本课程为 AI 友好型课程，项目中实际使用的 AI 工具及用途如下：

| 阶段 | AI 工具 | 用途 | 留痕 |
| --- | --- | --- | --- |
| 实验四至实验八（原选题过程） | Trae CN 3.4.25（内置 DeepSeek 模型） | 代码生成草稿与审查、报错解释、SQL/JSP 片段、部署建议与排障；具体采纳、修改、拒绝见记录 | `AI_LOG.md` AI-01～AI-08 与 `docs/实验报告/` |
| 2026-12-28 课程设计仓库整理 | DeepSeek Harness（deepseek-flash 模型） | 按四份课程设计文件核对要求；将旧 SDD 草稿按最终 JavaEE8 实现重写为需求/架构/数据库/接口/测试文档；整理目录与 README | `AI_LOG.md` AI-09 |
| 2026-12-29 评语整改 | DeepSeek Harness（deepseek-flash 模型） | 逐条核实评语；删除重复需求副本；补充一致性自动检查脚本、整改记录与提交规范；配置 Git LFS 管理 PDF 报告 | `AI_LOG.md` AI-10、`docs/评审整改记录.md` |
| 2026-12-29 UI 与功能优化 | DeepSeek Harness（deepseek-flash 模型） | 重做登录页、导航、表格/表单/仪表盘界面；新增教学概览统计、学生/成绩搜索、学生行直接录入并预选、课程联想、等级徽章、成功提示；将学生/成绩列表由 ID 倒序改为 ID 升序 | `AI_LOG.md` AI-11 |
| 2026-12-29 UI 细节二次优化 | DeepSeek Harness（deepseek-flash 模型） | 修复登录页特性图标乱码；按用户反馈取消学生列表每行新增按钮，改为点击学生姓名进入“成绩档案”，在档案页查看已有成绩并直接添加新课程成绩 | `AI_LOG.md` AI-12、`docs/测试/测试报告.md` v1.2 |
| 2026-12-30 改进动作清单复核 | DeepSeek Harness（deepseek-flash 模型） | 逐项复核评审清单；补显式 `ON DELETE RESTRICT`、更新字段与部署文档、Service 层统一异常转换、新增核心业务规则集成验证脚本并更新测试记录 | `AI_LOG.md` AI-13、`docs/评审整改记录.md` §4、`docs/测试/测试报告.md` v1.3 |
| 2026-12-30 Docker 实测 | DeepSeek Harness（deepseek-flash 模型） | Dockerfile 改多阶段容器内构建；新增 GitHub Actions Compose 工作流；真实容器运行发现并修复 `init.sql` 中文初始化乱码（新增 `SET NAMES utf8mb4`） | `AI_LOG.md` AI-14、`docs/测试/测试报告.md` §10、`docs/测试/缺陷登记与回归记录.md` DEF-015 |

AI 输出均作为草稿处理：涉及版本基线、业务边界、安全与评分口径的内容均依据最终源码、`db/init.sql`、实验报告和课程文件核对；未实现的功能不写入需求，不把旧 Spring Boot 草稿当作最终实现。具体提示要点、产出摘要、人工指示/修正与未采纳建议见 [AI_LOG.md](./AI_LOG.md)。

## 技术栈

| 层级 | 技术 | 说明 |
| --- | --- | --- |
| Web 容器 | Apache Tomcat 9.0.x | 严格使用 `javax.servlet.*`，**不使用 Tomcat10+ / `jakarta.*`** |
| 语言/运行时 | JDK 11 | Maven 编译 source/target 11 |
| 构建 | Maven 3.8+（实测 3.9.9） | `war` 打包，产物 `target/banjiguanli.war` |
| 数据库 | MySQL 8.0 | 库 `banjiguanli`，字符集 `utf8mb4`，InnoDB |
| 持久层 | 纯 JDBC + `PreparedStatement` | 无 ORM、无连接池，便于理解底层与防注入 |
| 视图 | JSP + JSTL 1.2 + EL | 服务端渲染；全部页面已去除 Java 脚本片段，提示消息使用 JSTL `<c:remove>`，用户数据使用 `<c:out>` / `fn:escapeXml` 转义输出 |
| 会话/权限 | `HttpSession` + Filter | 登录拦截（认证）、注销失效、统一 UTF-8 编码；无角色授权 |
| 运维 | `/health`、Dockerfile、docker-compose、Python 验证脚本 | 探活 + 登录 + 学生列表验收；核心业务规则集成验证 |

> 项目坚持 JavaEE8 基线：`javax.servlet.*`、`javax.servlet.jsp.*`、`javax.servlet.http.*`，未引入 `jakarta.*`，未使用 Spring Boot/Spring MVC/MyBatis-Plus。

## 核心功能

- **登录 / 注销**：`HttpSession` 会话（30 分钟超时），密码以 MD5 摘要比对；注销 `invalidate()`。
- **新版现代化界面**：深色渐变导航、卡片式布局、响应式表格/表单、统一按钮/徽章/提示样式，支持窄屏自适应；登录页去除预填密码，仅保留演示账号提示。
- **教学概览（新增）**：`/dashboard` 统计卡片显示学生总数、成绩记录数、平均分、及格率；展示优秀/良好/中等/及格/不及格五档分布进度条、最高/最低分、优良率、各课程平均分与及格率、最近 5 条成绩。
- **学生管理**：列表按 ID **从小到大自上而下**排列；支持按学号、姓名、班级模糊搜索；新增、修改、删除；姓名与学号必填，学号唯一；删除前检查关联成绩，有成绩则拒绝并提示条数。**点击学生姓名进入该生的“成绩档案”页**，查看档案、已有成绩、平均分/及格率并直接为这位同学添加一门新课程成绩（无需在列表里多塞一排按钮）。
- **学生成绩档案（新增）**：`/student/detail?id=` 展示学生头像/姓名/学号/班级/建档时间、已录课程数/平均分/及格率、该生已有成绩列表与等级徽章；右侧内嵌“添加新成绩”表单只需填课程名和分数，学生自动锁定为当前档案，失败时保留输入并回显错误，成功后返回该生档案并刷新统计。
- **成绩管理**：列表按 ID **从小到大自上而下**排列，联表显示学号/姓名并带等级徽章，点击学生姓名也可进入成绩档案；支持按学号/姓名/课程搜索；可按学生下拉录入课程与分数，课程名提供已录入课程 datalist 联想；可修改分数、删除成绩；修改时记录当前登录人为“最后修改人”并刷新更新时间。
- **操作反馈**：新增/修改/删除成功后显示一次性成功提示，业务失败显示具体错误并保留已填表单内容；提示使用 JSTL 清理，控制台/源码不再出现脚本片段。
- **业务规则**：
  - 学生姓名、学号不能为空，学号唯一；
  - 分数必须在 0～100（含 0 与 100，支持 `DECIMAL(5,2)` 两位小数）；
  - 同一学生同一课程不能重复录入（Service 查重 + `uk_student_course` 唯一键）；
  - 成绩修改记录最后修改人（登录用户真实姓名）；
  - 删除有成绩的学生时给出关联保护提示；
  - 所有 SQL 参数化，登录后才可访问业务页面。
- **部署与运维**：`/health` 检查应用和数据库；`scripts/verify_deploy.py` 串起健康检查→登录→学生列表；支持独立 Tomcat9 手工部署与 Docker Compose（应用在容器内多阶段构建）。
- **异常边界**：Service 捕获 `SQLException`、写入服务端日志并转换为运行时 `ServiceException`，Controller 只向页面传递通用提示；`db/init.sql` 外键显式声明 `ON DELETE RESTRICT`。
- **已有测试材料**：需求验收标准、测试用例集、测试报告、缺陷登记、安全自查见 `docs/测试/`；`scripts/verify_core_rules.py` 可重复验证学号唯一性、成绩范围和重复课程等核心规则。当前没有 JUnit 自动化测试代码，运行验证与未覆盖范围在测试报告与 AI_LOG 中如实说明。

## 项目结构

```text
javaee-cd-2026-24110741091-chenchen/
├── README.md
├── AI_LOG.md
├── 架构与数据库文档.md
├── DEPLOY.md
├── CONTRIBUTING.md
├── .gitattributes                # PDF 由 Git LFS 管理
├── docker-compose.yml
├── Dockerfile
├── .dockerignore
├── .github/workflows/docker-compose-smoke.yml
├── pom.xml
├── db/
│   └── init.sql                  # 建库、sys_user/student/score 三表、演示数据
├── docs/
│   ├── 需求/需求规格说明书.md
│   ├── 设计/{架构设计说明书,数据库设计说明书,接口清单}.md
│   ├── 测试/{测试用例集,测试报告,缺陷登记与回归记录,安全自查表}.md
│   ├── 评审整改记录.md            # 评语逐条回应、核实证据与回归结果
│   └── 实验报告/                  # 实验一～八过程报告 PDF（Git LFS 指针）
├── scripts/
│   ├── verify_deploy.py          # 探活、登录、学生列表三步验证
│   ├── verify_core_rules.py      # 学号唯一性、成绩范围、重复课程、关联删除保护与清理
│   └── check_repo_consistency.py # 文档链接、配置外置、/health、异常转换、外键与字段一致性检查
└── src/main/
    ├── java/com/chenchen/banjiguanli/
    │   ├── controller/           # 13 个 Servlet：登录/注销/学生CRUD/学生成绩档案/成绩CRUD/教学概览/健康检查
    │   ├── service/              # UserService / StudentService / ScoreService（业务校验）
    │   ├── exception/            # ServiceException（SQLException → 统一运行时业务异常）
    │   ├── dao/                  # UserDao / StudentDao / ScoreDao（纯 JDBC）
    │   ├── entity/               # User / Student / Score
    │   ├── filter/               # EncodingFilter / LoginFilter
    │   └── util/                 # DBUtil（统一连接与配置外置）
    ├── resources/
    │   └── db.properties         # 本地演示默认配置（可被 -D / 环境变量覆盖）
    └── webapp/
        ├── WEB-INF/web.xml       # 欢迎页 login.jsp，Session 30 分钟
        ├── login.jsp / nav.jsp / messages.jsp
        ├── dashboard.jsp
        ├── student_list.jsp / student_form.jsp / student_detail.jsp
        ├── score_list.jsp / score_form.jsp / score_edit.jsp
        └── css/style.css
```

## 数据库初始化说明

1. 确认 MySQL8 已启动；默认配置使用本机端口 `3307`、库 `banjiguanli`、用户 `root`，密码见 `src/main/resources/db.properties`（仅课程演示默认值，可用 `-Ddb.*` 或环境变量覆盖）。
2. 在仓库根目录执行（会先删除并重建 `banjiguanli` 库，请确认没有需要保留的数据）：

```bash
mysql -uroot -p < db/init.sql
```

3. 脚本会创建 `sys_user`、`student`、`score` 三张表，并插入：
   - 2 个账号：`admin`、`teacher`，初始密码均为 `123456`（数据库保存 MD5 摘要）；
   - 3 条学生数据：`2024001` 李明、`2024002` 王芳、`2024003` 赵强；
   - 4 条成绩数据：Java程序设计 88.5/75.0/66.5，数据库原理 92.0。
4. 验证行数期望：`sys_user=2`、`student=3`、`score=4`。完整表结构见 [架构与数据库文档.md](./架构与数据库文档.md) §7。

> 安全提示：`db/init.sql` 为开发/演示初始化脚本，包含破坏性的 `DROP DATABASE`；默认演示口令、MD5 摘要与 `db.properties` 本地默认值不得用于生产或公网环境。见 [docs/测试/安全自查表.md](./docs/测试/安全自查表.md)。

## 本地运行步骤

1. **准备环境**：JDK 11（`JAVA_HOME` 指向 JDK11）、Maven 3.8+、Tomcat 9.0.x、MySQL 8.0.x。
2. **初始化数据库**：见上一节 `mysql -uroot -p < db/init.sql`。
3. **配置连接**（按需）：默认读取 `src/main/resources/db.properties`；不改源码可用 JVM 参数或环境变量覆盖：

   ```bash
   -Ddb.url=jdbc:mysql://localhost:3306/banjiguanli?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true
   -Ddb.username=root
   -Ddb.password=你的密码
   ```

   环境变量为 `DB_URL`、`DB_USERNAME`、`DB_PASSWORD`，优先级：`-Ddb.*` > 环境变量 > `db.properties`。
4. **构建**：

   ```bash
   mvn clean package
   ```

   成功得到 `target/banjiguanli.war`。
5. **部署到 Tomcat9**：将 WAR 复制到 `$CATALINA_HOME/webapps/`（Windows 为 `%CATALINA_HOME%\webapps\`），启动 Tomcat（`startup.sh` / `startup.bat` 或 `catalina.bat run`）。
6. **访问**：`http://localhost:8080/banjiguanli/`，默认账号 `admin / 123456`（登录页仅显示演示账号提示，不再预填密码）。
7. **验证**：访问 `http://localhost:8080/banjiguanli/health` 应为 `app=UP`、`db=UP`；或运行：

   ```bash
   python scripts/verify_deploy.py http://localhost:8080/banjiguanli
   ```

   输出三行 `[PASS]` 且“部署验证结果：全部通过”即表示健康检查、登录跳转、学生列表三步正常。

> 当前运行环境说明：JDK11 + Tomcat9 + MySQL8 是课程基线；若本机 8080/3306 被占用，按 [DEPLOY.md](./DEPLOY.md) 改 Tomcat Connector 端口或通过 `-Ddb.url` 改数据库端口，无需改源码。

## 部署方式

详见 [DEPLOY.md](./DEPLOY.md)：方式一为独立 Tomcat9 + 手工 WAR 部署，方式二为 Docker Compose（MySQL8 + Tomcat9，一键构建并启动）。

- `Dockerfile` 为多阶段构建：`maven:3.9.9-eclipse-temurin-11` 阶段在容器内编译 WAR，`tomcat:9.0.99-jdk11-temurin` 阶段部署运行；宿主机只需 Docker，无需预装 Maven/JDK。
- `docker-compose.yml` 中 `mysql` 使用 `mysql:8.0`，挂载 `db/init.sql` 首次初始化，带 `mysqladmin ping` 健康检查；`app` 等待 `service_healthy` 后启动，并通过 `DB_URL/DB_USERNAME/DB_PASSWORD` 连接 `mysql:3306`。
- `.github/workflows/docker-compose-smoke.yml` 会在 GitHub Actions 的真实 Docker 环境中执行 `docker compose up -d --build`，等待 `/health` 后运行部署验证与核心业务规则回归。首次真实运行发现并修复 `mysql:8.0` 容器导入中文种子数据按 latin1 解读的问题（`db/init.sql` 顶部显式 `SET NAMES utf8mb4;`），最终运行见 [Actions run 52670788373](https://github.com/cccc273/javaee-cd-2026-24110741091-chenchen/actions/runs/52670788373)：Docker 29.4.2 + Compose v5.1.3，容器内编译 26 个 Java 源文件，部署验证 3/3、核心规则 27/27；当前 Windows 笔记本本身仍未安装 Docker/WSL，容器实测在 GitHub 托管运行器完成。

## 独立部署验证（仓库留档）

本项目曾在**第二套独立环境**中，仅依据 `DEPLOY.md` 从 `git clone` 开始完整复现部署并验证通过：

- 环境：Windows 11 + JDK 11.0.33.1 + Maven 3.9.9 + Tomcat 9.0.99（新实例，HTTP 8090）+ MySQL 8.0.29（新库 `banjiguanli2`）
- 结果：登录页、学生列表、`/health` 健康检查全部正常，库内 3 名学生 / 4 条成绩初始化正确
- 可复现验证命令：`python scripts/verify_deploy.py http://localhost:8090/banjiguanli`
- 实验七本机留档输出：`/health`、`admin` 登录、`/student/list` 三步均为 `[PASS]`

> 以上为原选题仓库实验六/七报告与 README 留档的历史实测事实；本次课程设计文档重写与目录迁移未重新安装 Tomcat/MySQL 做部署，详细证据边界见 [docs/测试/测试报告.md](./docs/测试/测试报告.md) 与 [AI_LOG.md](./AI_LOG.md)。

## 已知限制与改进方向

- 密码使用无盐 MD5，所有登录用户权限相同（无角色/权限矩阵）；表单无 CSRF Token、无 CSP 安全响应头；用户数据输出已统一使用 `<c:out>` / `fn:escapeXml` 转义；默认演示凭据随配置提供。详见 [docs/测试/安全自查表.md](./docs/测试/安全自查表.md) 与 [docs/测试/缺陷登记与回归记录.md](./docs/测试/缺陷登记与回归记录.md)。
- 无自动化单元/集成测试；部署验证脚本仅覆盖健康检查、登录、学生列表三步，其他业务规则用例需后续补充执行与回归。
- 无事务、无连接池；学生删除保护为“先计数后删除”两步，高并发存在竞态风险。
- 课程设计后续每轮平台评语整改后，应及时更新代码、需求/设计/测试文档与 `AI_LOG.md`，并按规范提交信息提交、推送、在平台点“版本更新提醒”。
