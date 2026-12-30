# 班级学生成绩管理（banjiguanli）— AI 使用日志（AI_LOG）

| 项目 | 内容 |
| --- | --- |
| 系统名称 | 班级学生成绩管理（banjiguanli） |
| 仓库地址 | <https://github.com/cccc273/javaee-cd-2026-24110741091-chenchen> |
| 原选题仓库 | <https://github.com/cccc273/banjiguanli>（其 `javaee8` 分支最终 JavaEE8 实现迁入本课程设计仓库，保留提交历史） |
| 记录范围 | 最终 JavaEE8 实现（`javax.servlet.*` + Tomcat9 + JDK11 + Maven + MySQL8）；迁移后默认分支为 `main` |
| 代码基线提交 | `27ce3ed528ef04031428accc67de5370f42de5ba`（原选题 `javaee8` 最新提交，仅追加八份实验报告 PDF；代码定稿见 `06913f4`） |
| 课程 / 项目 | javaee及高级开发 — 班级学生成绩管理个人项目 |
| 学生信息 | 陈琛 / 24110741091 / 软件工程2班（取自仓库内实验报告落款） |
| AI 工具 | ① Trae CN 3.4.25（内置 DeepSeek 模型），实验四至实验七使用；② DeepSeek Harness（deepseek-flash 模型），2026-12-28 课程设计仓库整理与文档重写使用 |
| 记录依据 | 仓库内 `docs/实验报告/` 八份实验报告（重点实验四至实验八）、Git 提交记录、最终源码与部署文档、2026-12-28 课程设计整理会话记录 |
| 整理日期 | 2026-12-28 |

> **记录说明**
>
> 1. 本日志依据仓库中留档的实验报告、提交记录和最终代码整理，**不是 AI 平台导出的逐字聊天记录**。AI-01 的 prompt 为实验四报告保存的原文，本文照录；其余条目按任务、AI 建议/输出摘要、人工指示或修改、验证结果归纳，不补写未留档的逐字对话。AI-09 来自 2026-12-28 实际整理会话，按要求记录提示要点、产出摘要与人工指示，不冒充逐字导出。
> 2. 本日志对应最终 JavaEE8 实现：原选题仓库分支为 `javaee8`，迁移后的课程设计仓库默认分支为 `main`；原选题仓库旧 `main` 及 `banjiguanli(2).rar` 中的 Spring Boot 版本不属于本日志的记录对象。
> 3. 时间口径：AI-01～AI-08 日期取自实验报告落款（2026-10-30 至 2026-12-02）；原仓库 GitHub 提交时间集中在 2026-12-02，系最终集中推送；AI-09 为 2026-12-28 实际整理。提交哈希用于追踪落盘位置，不用于伪造开发时刻。

---

## 1. AI 工具、使用原则与工作流

- **工具与版本**：实验四至实验七使用 Trae CN 3.4.25（内置 DeepSeek 模型）；2026-12-28 课程设计仓库整理使用 DeepSeek Harness（deepseek-flash 模型）。
- **实验四测试的 AI 能力**：代码生成、报错解释、生成 SQL、生成 JSP 片段。
- **技术基线**：JavaEE8（`javax.servlet.*`、`javax.servlet.jsp.*`、`javax.servlet.http.*`）+ Tomcat9 + JDK11 + Maven 3.9.9 + MySQL8；不使用 Tomcat10+、`jakarta.*` 或 Spring Boot。
- **个人工作流（四步）**：**AI 生成 → 人工审查 → 运行验证 → 记录**。AI 输出先看包名、校验条件与分层，再编译运行并用真实数据验证，最后把 prompt、AI 输出、人工修改和验证结果记入报告。
- **核心原则**：AI 给草稿，人做判断；未经验证和未看懂的 AI 代码不进入最终仓库。

---

## 2. AI 使用总览

| 编号 | 阶段 / 日期 | AI 参与事项 | 人工处置 | 结果 |
| --- | --- | --- | --- | --- |
| AI-01 | 实验四 / 2026-10-30 | 生成学生列表 Servlet + JSP 片段 | 去脚本片段改 JSTL，JDBC 下沉到 DAO/Service | 修改后采纳 |
| AI-02 | 实验四 / 2026-10-30 | 建议改用 Spring Boot 3、升级 Tomcat10 | 违反 `javax.*` + Tomcat9 基线，拒绝 | 拒绝 |
| AI-03 | 实验五 / 2026-11-06 | 审查成绩分数校验代码 | 发现 `score>0` 不是 0~100 闭区间，修正为双侧边界校验 | 修正后采纳 |
| AI-04 | 实验五 / 2026-11-06 | 审查数据库配置 | 发现口令明文硬编码，增加 `-D` / 环境变量覆盖 | 加固后采纳 |
| AI-05 | 实验五 / 2026-11-06 | 给出部署方案建议 | 采纳 Docker Compose 编排；拒绝把 Docker 换成 K8s | 部分采纳 |
| AI-06 | 实验六 / 2026-11-13 | 辅助排查搭档项目的 Redis 启动报错 | 采纳纯英文路径判断并迁移；拒绝 `redis:6` 容器建议 | 部分采纳（非本项目代码） |
| AI-07 | 实验七 / 2026-11-20 | 生成 docker-compose 健康检查与依赖片段 | 采纳 `mysqladmin ping` 健康检查与 Compose v2 `service_healthy` 写法 | 采纳 |
| AI-08 | 实验八 / 2026-12-02 | AI 使用复盘与总结 | 无新增代码变更，结论写入实验八报告 | 复盘归档 |
| AI-09 | 课程设计仓库整理 / 2026-12-28 | 按四份课程设计文件核对要求，将旧 SDD 草稿按最终 JavaEE8 源码重写为需求/架构/数据库/接口/测试文档，补 README 与 AI 声明、整理仓库目录 | 用户明确仅完成前五步、不登录平台；纠正“先准备合规仓库文件再迁移”的顺序，要求文档以最终代码为准、答辩材料暂不做；AI 未修改业务代码，构建与静态核对结果如实记录 | 文档与仓库结构采纳；业务缺陷保持开放 |
| AI-10 | 课程设计评语整改 / 2026-12-29 | 核对平台评语，删除重复需求副本，补一致性检查脚本、整改记录与提交规范，配置 Git LFS 管理 PDF 实验报告 | 用户要求解决全部评语问题；AI 逐条用最终代码/文件核实真伪，只对真实问题改动，未实施评语中与实际代码不符的“补字段/补健康接口/补外键”建议 | 核实报告 + 真实整改已提交；未误改业务代码 |
| AI-11 | UI 与功能优化 / 2026-12-29 | 重做登录页、导航、卡片式表格/表单、教学概览仪表盘；新增搜索、行内直达录入并自动选中学生、课程联想、等级徽章、成功提示；列表改升序并去除 JSP 脚本片段 | 用户反馈界面简陋、ID 排列不符合直觉、给某学生加成绩操作不便；AI 在 JavaEE8 技术栈内完成代码与样式改造，实际部署后用 25 项 HTTP 自动化与浏览器逐页验证 | 初版已构建、部署、验证；交互细节由 AI-12 进一步优化 |
| AI-12 | UI 细节与成绩录入交互二次优化 / 2026-12-29 | 修复登录页特性图标乱码；取消学生列表每行新增“录入成绩”按钮，改为点击姓名进入学生成绩档案页，在档案页查看该生成绩小计并内嵌添加新课程成绩表单 | 用户指出登录页图标乱码，并认为给单个学生加成绩不应在列表多塞一排按钮；AI 新增 StudentDetailServlet/student_detail.jsp、ScoreSaveServlet 支持 from=detail 回跳与回显，移除行内按钮并更新文档 | 已重新构建、部署、测试并提交推送 |

| AI-13 | 改进动作清单复核 / 2026-12-30 | 逐项核验 10 项清单；补充显式外键删除规则；新增 ServiceException 统一异常转换并修复不存在学生 ID 的 500；新增 27 项核心业务规则 HTTP 集成验证；修正部署/接口/排序/计数文档 | 用户要求按清单一一处理；AI 区分“已在仓库实现但被误报缺失”和真实缺口，只对真实缺口改代码，未重复添加 last_modified_by 列或 HealthCheckServlet，未虚报 Docker 实测，未改写已发布历史 | 最终构建、部署、核心规则 27/27、冒烟 13/13、一致性 31/31；统一规范提交并推送 |
| AI-14 | Docker Compose 真实容器验证 / 2026-12-30 | 将 Dockerfile 改为 Maven+JDK11 构建阶段与 Tomcat9.0.99 运行阶段；新增 `.dockerignore` 与 GitHub Actions 工作流；真实运行发现容器中文初始化乱码并修复 | 用户要求 Docker 问题也必须解决，并选择 GitHub Actions 实测方案；AI 不修改本机系统、不虚报本机 Docker Desktop 实测，首轮 CI 失败后定位到 `init.sql` 字符集并修复、复跑成功 | 多阶段构建与 Compose 在真实 Docker 运行器成功；首轮 26/27 暴露 DEF-015，修复后 27/27；临时分支运行记录已留档 |

---

## 3. 逐条记录

### AI-01　实验四：学生列表 Servlet + JSP 代码生成

- **日期**：2026-10-30
- **任务目标**：用 AI 辅助完成核心实体列表 MVP（学生列表 + 新增、登录与过滤器的项目骨架）。
- **输入给 AI 的 prompt（报告原文）**：
  > “用 JavaEE8（javax.servlet）写一个学生列表 Servlet，转发到 JSP，JSP 用 JSTL 遍历”
- **AI 原始输出**：给出了 `StudentListServlet` + JSP 片段；但 JSP 里混用了 `<% %>` 脚本片段，且 Servlet 的 `doGet` 中直接写 JDBC。
- **人工审查与修改**：
  1. 删除 AI 原稿中用于遍历展示的脚本片段，改用 JSTL / EL；
  2. 把 JDBC 下沉到 DAO / Service，Servlet 只调用 Service，不直接碰数据库；
  3. 修改理由：脚本片段难维护，JDBC 写死在 Servlet 违反分层，也不符合实验二、三已建立的规范。
- **验证与最终形态**：
  - 最终 `StudentListServlet.doGet` 只做 `studentService.list()` → 放入 request → 转发 `/student_list.jsp`；
  - `StudentDao` 用 `PreparedStatement` 与 `try-with-resources` 访问数据库；
  - `student_list.jsp` 的列表使用 `<c:forEach>` 与 EL 渲染；
  - **如实核对**：最终 `student_list.jsp` 仍保留 1 处 `<% session.removeAttribute("flashError"); %>`，用于一次性清理错误提示；它不是 AI 原稿中的遍历脚本，其余展示逻辑已改为 JSTL / EL。
- **处置**：**修改后采纳**。
- **证据**：实验四报告 §2、§5；`StudentListServlet.java`、`StudentService.java`、`StudentDao.java`、`src/main/webapp/student_list.jsp`；相关提交 `f35e2a18a0`、`ee1b439afc`、`b4cd4ae2e5`。

### AI-02　实验四：AI 建议与 JavaEE8 基线冲突

- **日期**：2026-10-30
- **AI 建议**：
  1. 建议改用 Spring Boot 3 重写；
  2. 建议升级到 Tomcat 10。
- **冲突分析**：Spring Boot 3 默认使用 `jakarta.*`；Tomcat10 同样使用 `jakarta.*` 包名，与课程固定的 `javax.*` + Tomcat9 基线冲突。
- **人工处置**：两项均拒绝，坚持 `javax.*` + Tomcat9，不因“更新、更现代”改变技术栈。
- **验证**：
  - 最终 `pom.xml` 为 `war` 打包，依赖 `javax.servlet:javax.servlet-api:4.0.1`（provided）、`javax.servlet.jsp-api:2.3.3`、`jstl:1.2`；
  - 最终源码与 `pom.xml` 中无 `jakarta.*` 引用；
  - 项目按 JavaEE8 + Tomcat9 路径正常部署（实验五首次外部部署、实验七第二套独立环境复现均通过）。
- **处置**：**拒绝**。
- **证据**：实验四报告 §3；实验八报告 §3；`pom.xml`、`README.md`；提交 `f1a38431db` 固定 JavaEE8 骨架。

### AI-03　实验五：分数边界校验审查

- **日期**：2026-11-06
- **任务目标**：完成登录 → 查看成绩 → 修改成绩并记录修改人 → 看到结果的业务闭环，并补齐“分数 0~100、重复课程拦截”等业务规则。
- **AI 原始输出**：`ScoreService` 中的分数校验写成 `score>0`，属于边界错误，不等价于“分数必须在 0~100 之间”的闭区间规则。
- **人工审查与修改**：
  - 人工发现 AI 条件会把边界判断写错，改为同时检查下界和上界；
  - 最终 `ScoreService.validateScore` 的实现为：
    ```java
    if (score.compareTo(BigDecimal.ZERO) < 0
            || score.compareTo(new BigDecimal("100")) > 0) {
        throw new IllegalArgumentException("分数必须在 0 到 100 之间");
    }
    ```
  - 新增 `add` 与修改 `update` 都先调用 `validateScore`，通过后再落库。
- **验证**：
  - 实验五报告截图验证越界分数被业务规则拦截；
  - 最终代码允许 0 和 100 两个端点，只拒绝 `<0` 或 `>100`；同时保留“同一学生同一门课程不能重复录入”的校验。
- **口径备注**：实验八总结把该问题表述为“把 100 分也拦掉”，但 `score>0` 字面上实际会拒绝 0 分、不会拒绝 100 分；两种表述有出入，但都说明 AI 原条件不是 0~100 闭区间。本日志以最终 `ScoreService` 代码和业务规则为准。
- **处置**：**修正后采纳**。
- **证据**：实验五报告 §2；实验八报告 §3；`src/main/java/com/chenchen/banjiguanli/service/ScoreService.java`；提交 `07f9ffb810`。

### AI-04　实验五：数据库配置明文口令审查

- **日期**：2026-11-06（实验七继续验证加固效果）
- **AI 原始输出**：`db.properties` 中数据库口令以明文写死（实验报告记为 `root123`），属于敏感信息硬编码。
- **人工审查与加固**：
  - 修改 `DBUtil`，配置优先级改为：**系统属性 `-Ddb.*` > 环境变量 `DB_*` > `db.properties` 默认值**；
  - 部署时可用 `-Ddb.url` / `-Ddb.username` / `-Ddb.password` 或 `DB_URL` / `DB_USERNAME` / `DB_PASSWORD` 覆盖，不必改源码；
  - 说明：仓库的 `db.properties` 仍保留本地开发默认值，加固点是把“只能写死在配置里”改为“可外置覆盖”，Docker 方案通过环境变量注入。
- **验证**：
  - 实验七分别用默认 `db.properties` 与 `-Ddb.url` 指向新库 `banjiguanli2` 各启动一次，学生列表均正常加载；
  - 最终 `DBUtil.java` 确实按 `System.getProperty` → `System.getenv` → `props` 的顺序取值；`docker-compose.yml` 的 `app` 服务通过 `DB_URL` / `DB_USERNAME` / `DB_PASSWORD` 注入。
- **处置**：**加固后采纳**。
- **证据**：实验五报告 §2；实验七报告 §2；`DBUtil.java`、`src/main/resources/db.properties`、`docker-compose.yml`；提交 `80bb521985`、`57d4b84c77`。

### AI-05　实验五：部署方案建议（采纳与拒绝）

- **日期**：2026-11-06
- **有用建议（采纳）**：用 Docker Compose 把 MySQL 与 Tomcat 一键编排。人工采纳并写入 `docker-compose.yml`（MySQL 8.0 + 应用容器，含数据卷、初始化脚本挂载、网络与端口映射）；`Dockerfile` 同步保留为容器构建工件。
- **不适用建议（拒绝）**：AI 建议“直接把 Docker 换成 K8s”。对单机课程项目属于过度设计，未采纳。
- **验证与证据边界**：
  - 本机未安装 Docker Desktop、也无云服务器，因此实际验证走的是**独立 Tomcat9 手工部署 WAR**：`mvn clean package` 后把 `banjiguanli.war` 放入 `webapps`，启动后本机与局域网地址均访问正常；
  - 实验八 README 记录在第二套独立环境（新 Tomcat 实例 8090 + 新库 `banjiguanli2`）从 clone 复现部署通过；
  - 仓库留档没有实际执行 Docker Compose 启动的输出，因此本日志只记“Docker Compose 采纳为备选方案并提交工件”，不声称已完成容器实测。
- **处置**：**Compose 采纳；K8s 拒绝**。
- **证据**：实验五报告 §3、§4、§8；`docker-compose.yml`、`Dockerfile`、`DEPLOY.md`；提交 `57d4b84c77`。

### AI-06　实验六：搭档项目 Redis 启动报错排查（非本项目代码）

- **日期**：2026-11-13
- **范围说明**：本项是课程实验六中部署搭档刘东的“智客通（zhiketong）”时的 AI 辅助排障，**不涉及 banjiguanli 的代码变更**；仅因该使用记录已写入仓库内实验六报告而保留在日志中。
- **输入给 AI 的报错（报告记录）**：Redis for Windows 启动时报 `Can't chdir to 'd:/八个文件/deploy2/redis': 系统找不到指定的文件`，路径实际存在。
- **AI 判断与建议**：Windows 版 Redis 对非 ASCII 工作目录支持不完整，建议把工作目录换成纯英文路径；并解释了 `dir` 配置项与启动时 `chdir` 的关系。
- **人工处置与验证**：
  - 采纳路径建议，将目录迁到 `D:\zkredis`，`redis-cli -p 6380 ... PING` 返回 `PONG`，问题一次解决；
  - AI 另建议“直接用 Docker 起 `redis:6` 容器，一条命令解决”；因本机没有 Docker，且不愿给验收环境增加额外依赖，**拒绝**该建议。
- **结论**：属于“换环境适配”的正确判断，不涉及修改搭档代码逻辑。
- **处置**：**路径迁移建议采纳并验证成功；Docker 容器建议拒绝**。
- **证据**：`docs/实验报告/实验六 配对编程与搭档项目首次部署.pdf` §8。

### AI-07　实验七：部署加固中的 docker-compose 片段

- **日期**：2026-11-20
- **任务目标**：对个人项目做部署加固：数据库配置外置（AI-04 的延续）+ 增加健康检查接口与部署验证脚本 + 完善部署文档。
- **AI 输出与采纳**：
  1. 让 AI 生成 docker-compose 健康检查片段，AI 给出 `mysqladmin ping` 的 `healthcheck`，兼容 MySQL8，**采纳**；
  2. AI 建议使用 `depends_on: condition: service_healthy`（Compose v2 语法），人工核对后确认本机使用 Compose v2，**采纳**。
- **最终文件核对**：
  - `docker-compose.yml` 的 `mysql` 服务包含 `healthcheck`：`test: ["CMD", "mysqladmin", "ping", ...]`、`interval: 10s`、`timeout: 5s`、`retries: 5`、`start_period: 20s`；
  - `app` 服务包含 `depends_on: mysql: condition: service_healthy`，等待数据库健康后再启动。
- **验证与证据边界**：写法已在最终 Compose 文件中保留，报告记录已核对本机 Compose v2；实际运行验证的是手工 Tomcat 部署下 `/health` 返回 `app=UP` / `db=UP`，以及 `scripts/verify_deploy.py` 三步全部通过。仓库未记录 Compose 容器实际启动输出，本节不把语法采纳等同于容器实测。
- **处置**：**采纳**。
- **证据**：实验七报告 §5；`docker-compose.yml` 第 28–33、44–46 行；`HealthServlet.java`、`scripts/verify_deploy.py`；提交 `57d4b84c77`、`a2948d1533`、`f2b4edc2f7`。

### AI-09　课程设计仓库合规整理与文档重写

- **日期**：2026-12-28
- **工具**：DeepSeek Harness（deepseek-flash 模型），作为课程设计整理阶段的 AI 助手。
- **任务目标**：按老师微信群最新通知与四份课程设计文件（教学计划、考核大纲、考核内容及评分要点、设计方案）完成课程设计前五步：确认合规仓库名、保留最终 JavaEE8 代码、补齐并重写合规文档、按第九大点差距整改可处理项、推送到新仓库；**不登录课程平台、不填写令牌、不点“版本更新提醒”，暂不准备答辩材料**。
- **提示要点（按本次实际会话归纳，非逐字导出）**：
  1. 用户先要求检查旧仓库与压缩包是否缺少 `AI_LOG`、需求文档、架构与数据库文档，并要求在 D 盘保存产出；
  2. 用户随后提供四份课程设计 Word 文件，要求提取对本作业有用的要求；
  3. 用户指定年份 `2026`、学号 `24110741091`、姓名拼音 `chenchen`，要求“结合第九大点这些要求完成前五步，答辩材料不用管”；
  4. 用户纠正执行顺序：应先按要求把合规仓库及库内文件准备好，再迁移原选题仓库，不能一开始就把旧仓库克隆当成新仓库成果；
  5. 用户明确要求不执行课程平台登录、令牌填写、版本更新提醒等第 6、7 步。
- **AI 产出摘要**：
  - 核对四份课程文件与老师通知的冲突：仓库命名按最新通知 `javaee-cd-年份-学号-姓名拼音`，年份 2026；正式结构要求 `docs/需求`、`docs/设计`、`docs/测试`、`db/`、根目录 `README.md`、`AI_LOG.md` 等；
  - 按最终 JavaEE8 源码重写需求规格说明书（背景边界、角色、用例图/描述、FR/BR/NFR、AC-01～AC-22），移除旧 SDD 中未实现的 Spring Boot/统计/班级学期等功能；初稿曾同时在根目录与 `docs/需求/` 保存相同副本，2026-12-29 评语整改后已删除根目录副本，统一保留 `docs/需求/需求规格说明书.md`；
  - 按真实代码重写 `架构与数据库文档.md`：技术选型与 ADR、总体分层/模块/部署图、登录/CRUD/删除保护调用链、MySQL 三表 ER/字段/约束/索引、表单接口清单、安全设计、已知限制与追踪；
  - 生成 `docs/需求/需求规格说明书.md`、`docs/设计/{架构设计说明书,数据库设计说明书,接口清单}.md`，与根目录综合文档同源，防止多版本口径不一致；
  - 更新 `README.md`：补课程设计基本信息、题目编号 `J.4A`、文档导航、AI 工具使用声明、分层项目结构、数据库初始化、运行/部署步骤、历史验证与已知限制；
  - 按正式目录将数据库脚本 `sql/init.sql` 迁为 `db/init.sql`，同步 README、DEPLOY、docker-compose 挂载路径；完善 `.gitignore` 对 `.env*`、`*.local*`、证书密钥、`data/` 的忽略；
  - 新增 `docs/测试/{测试用例集,测试报告,缺陷登记与回归记录,安全自查表}.md`，如实记录本轮构建通过、静态核对结果、历史运行留档、DEF-001～DEF-014 已知缺陷/限制与待回归计划；
  - 实际执行构建验证：隔离副本上用 JDK11 + Maven 3.9.9 运行 `mvn -B -ntp clean package`，`BUILD SUCCESS`，23 个源文件编译，产出 `banjiguanli.war` 4,326,397 字节；静态核对 `jakarta.*`=0、11 Servlet、2 Filter、15 处 `prepareStatement`、0 处 `createStatement`、7 JSP 中仅 1 处脚本片段 `student_list.jsp:13`、自动化测试 `No tests to run`。
- **人工指示 / 审查与修改**：
  - 用户纠正了“先迁移/先克隆、后整理文件”的执行顺序，最终方案调整为在合规仓库先准备代码与文档内容、按规范提交后再推进远端；
  - 用户限定范围仅前五步，排除课程平台操作与答辩材料；AI 未生成答辩 PPT/演示脚本/工程总结报告；
  - 本轮 AI 未改动业务 Java/JSP 逻辑（保留原最终实现以便与实验报告/历史验证一致），只迁移数据库脚本目录、更新文档与忽略规则；已知安全/测试缺陷不由 AI 擅自宣称修复，保持开放登记；
  - **待本人复核**：生成文档中的需求表述、测试用例状态、安全自查与答辩口径需由本人阅读核对并在后续迭代/答辩前内化；AI 输出作为经用户指示采纳的整理稿纳入仓库，不冒充学生本人逐字撰写。
- **处置 / 验证**：**文档与仓库结构采纳**；构建与静态核对通过；功能性/部署运行动态回归本轮未执行（历史留档另行说明）。文档正文引用的原始实验报告、提交记录与代码均可追溯。
- **证据**：根目录 `README.md`、`架构与数据库文档.md`、`AI_LOG.md`、`.gitignore`、`db/init.sql`、`Dockerfile`、`docker-compose.yml`、`DEPLOY.md`、`docs/需求/**`、`docs/设计/**`、`docs/测试/**`；本仓库课程设计文档系列提交（`docs(...)`/`refactor(db)`/`chore(git)` 等，见 `git log`）。

> **后续补充（2026-12-28）**：用户/学生本人确认抽题编号为 `J.4A`，已补入 `README.md` 基本信息并更新测试整理记录中的待补录说明；不属于 AI 生成的编号，不虚构来源。

### AI-10　课程设计评语整改：一致性核实、去重与 Git LFS

- **日期**：2026-12-29
- **工具**：DeepSeek Harness（deepseek-flash 模型）。
- **任务目标**：逐条核实课程平台提出的“文档与代码一致性、架构设计、数据库、提交规范”问题，解决真实存在的问题并给出可复验证据。
- **提示要点（按本次实际会话归纳）**：
  1. 用户粘贴评语，声称 `DEPLOY.md` 与 `docs/测试/测试用例集.md`、`缺陷登记与回归记录.md` 缺失，要求补充或移除无效链接；
  2. 评语指出 `需求文档.md` 与 `docs/需求/需求规格说明书.md` 完全重复，要求保留 `docs` 规范版本、移除根目录冗余；
  3. 评语质疑 DBUtil 配置外置、`/health` 接口、`last_modified_by` 字段、`student_id` 外键与文档不符；
  4. 评语指出存在 `aa`、`fix` 等过短提交信息，并建议将实验报告 PDF 交由 Git LFS 管理；用户要求解决上述问题。
- **核实结论（基于远端 `main` 提交 `ae33e88` 与全部远端分支）**：
  - `DEPLOY.md`（9505 字节）、`docs/测试/测试用例集.md`（16100 字节）、`docs/测试/缺陷登记与回归记录.md`（11122 字节）均已在远端 `main` 存在，README 相对链接可解析，评语中的“未找到”未复现；新增自动一致性检查脚本防止回归；
  - `DBUtil.java` 确实调用 `getResourceAsStream("db.properties")` 并支持 `System.getProperty` / `System.getenv` 覆盖，`src/main/resources/db.properties` 存在，配置外置为真实实现；
  - `HealthServlet.java` 含 `@WebServlet("/health")`，`LoginFilter` 放行 `/health`，实现存在；
  - `db/init.sql` 的 `score` 表实际字段为 `modifier`，全部文档/代码均无 `last_modified_by`；`FOREIGN KEY (student_id) REFERENCES student(id)` 与唯一键 `uk_student_course` 均已存在；
  - 当前所有远端分支的提交历史中未发现标题为 `aa` 或 `fix` 的提交；旧 `legacy/spring-boot-main`、旧 `javaee8` 等已合并/过时远端分支在本次清理，后续按 Conventional Commits 执行；
  - PDF 属实为直接入库的二进制文件（8 份合计 3,961,631 字节），需要迁移到 Git LFS。
- **AI 产出与人工处置**：
  - 删除根目录重复 `需求文档.md`，唯一规范版本为 `docs/需求/需求规格说明书.md`；同步更新 README、AI_LOG、架构文档、测试用例集、缺陷登记中的引用；
  - 新增 `scripts/check_repo_consistency.py`：自动检查必需文件、README 本地链接、重复文件、DBUtil 配置读取、`/health` 实现、`modifier` 字段与 `FOREIGN KEY`；输出 PASS/FAIL；
  - 新增 `docs/评审整改记录.md` 与 `CONTRIBUTING.md`（分支模型、提交格式、检查命令）；
  - 对数据库字段/外键与架构实现未做无依据改动：实际代码已符合文档，保留 `modifier` 并在数据库设计文档增加命名对照说明，避免为迎合错误评语而破坏既有接口；
  - 使用 `git lfs install --local`、`git lfs track "*.pdf"` 生成 `.gitattributes`，并通过 `git add --renormalize -A` 将 8 份实验报告转换为 LFS 指针提交；历史旧提交为保持哈希可追溯不做重写，`main` 最新树由 LFS 管理 PDF。
- **验证**：`python scripts/check_repo_consistency.py` 全部检查 PASS；`git lfs ls-files` 列出 8 个 PDF；提交信息均为 `docs(...)`/`chore(lfs)` 等规范格式；远端最终核对见评语整改记录。
- **证据**：`README.md`、`AI_LOG.md`、`架构与数据库文档.md`、`docs/需求/需求规格说明书.md`、`docs/设计/**`、`docs/测试/**`、`docs/评审整改记录.md`、`CONTRIBUTING.md`、`scripts/check_repo_consistency.py`、`.gitattributes` 及其管理的 `docs/实验报告/*.pdf`；本次 `feature/review-fixes`、`feature/lfs-reports` 等相关提交（见 `git log`）。

### AI-11　UI/UX 优化与教学管理功能增强

- **日期**：2026-12-29
- **工具**：DeepSeek Harness（deepseek-flash 模型）。
- **任务目标**：在不改变 JavaEE8（`javax.servlet.*`）+ Tomcat9 + JDK11 + JSP/JSTL + MySQL8 基线、不改动数据库表结构的前提下，解决用户反馈的界面简陋、ID 从下到上、给某学生添加课程成绩操作不便等问题，并增加实用教学管理功能，完成后重新部署并打开验证。
- **提示要点（按本次实际会话归纳）**：用户指出“UI 界面很简陋，要优化并添加新功能；一般排 1、2、3 应从上到下，而界面里从下到上；想给某个同学添加一门课成绩这点也做得不好，不符合常理的也要优化；优化完成后部署成功打开给我看”。
- **AI 产出摘要**：
  - 重写 `src/main/webapp/css/style.css`：深色渐变导航、登录页左右分栏品牌展示、统计卡片、圆角卡片、现代化表格/表单/按钮/徽章/提示、空状态与移动端响应式断点；无外部 CDN 依赖；
  - 重写 `login.jsp`、`nav.jsp`、`student_list.jsp`、`student_form.jsp`、`score_list.jsp`、`score_form.jsp`、`score_edit.jsp`；新增 `dashboard.jsp` 与公共提示片段 `messages.jsp`；
  - 新增 `DashboardServlet`（`/dashboard`）：内存统计学生数、成绩数、课程数、平均分、及格率、最高/最低分、优良率、五档分数段分布、课程统计与最近 5 条成绩；
  - `StudentDao.findAll`/`ScoreDao.findAll` 由 `ORDER BY id DESC` 改为 `ORDER BY ... ASC`，列表自上而下按 ID 1、2、3…排列；搜索查询同样升序；
  - 新增 `StudentDao.search`、`ScoreDao.search`、`ScoreDao.findDistinctCourseNames` 及 Service 对应方法；学生/成绩列表支持关键字搜索与清除筛选；
  - `StudentListServlet` / `ScoreListServlet` 传递 `keyword`；`ScoreSaveServlet` 支持 `/score/add?studentId=` 预选学生，回显已选学生、课程、分数，加载课程 datalist；学生列表每行新增“录入成绩”直达操作；
  - `ScoreSaveServlet`、`ScoreEditServlet`、`ScoreDeleteServlet`、`StudentSaveServlet`、`StudentEditServlet`、`StudentDeleteServlet` 新增成功后一次性 `flashSuccess` 提示；成绩列表按分数显示优秀/良好/中等/及格/不及格徽章；
  - 用 JSTL `<c:out>`、`fn:escapeXml` 与 `<c:remove>` 替换原学生列表的 1 处 `session.removeAttribute` 脚本片段，全部 JSP 不再包含 Java scriptlet；登录页不再预填默认密码。
- **人工指示 / 验证**：
  - `mvn -B -ntp clean package`：BUILD SUCCESS，24 个 Java 源文件编译通过，WAR 4,345,609 字节；
  - 重新部署到 D 盘独立 Tomcat9.0.99（8080）+ 便携 MySQL8.0.29（3307，重新执行 `db/init.sql`）；
  - 项目原 `scripts/verify_deploy.py` 三步全部 `[PASS]`；
  - 编写并执行 25 项 HTTP 自动化检查，覆盖新版登录页、admin/teacher 登录、学生/成绩 ID 升序位置、搜索、学生行预选、课程 datalist、101/105 非法分数拒绝与回显、重复课程拒绝、新增成功提示、修改后修改人/分数更新、删除成功、删除有成绩学生保护、flash 只显示一次、空搜索结果，结果 **25/25 通过**；
  - 测试新增的临时成绩验证后已删除并重新执行 `db/init.sql` 恢复 2 用户/3 学生/4 成绩演示基线；随后在 Edge 实际打开新版页面检查。
- **处置**：采纳并已完成部署；后续课程设计要求下仍需补充自动化单元测试、边界与安全增强等已知开放项。
- **证据**：`src/main/java/com/chenchen/banjiguanli/controller/DashboardServlet.java`、`ScoreSaveServlet.java`、`StudentListServlet.java`、`ScoreListServlet.java`、`dao/StudentDao.java`、`dao/ScoreDao.java`、`service/**`、`src/main/webapp/{css/style.css,login.jsp,nav.jsp,messages.jsp,dashboard.jsp,student_list.jsp,student_form.jsp,score_list.jsp,score_form.jsp,score_edit.jsp}`；部署目录 `D:\dsh-output\banjiguanli-deploy\tomcat9`；测试记录见 `docs/测试/测试报告.md` 的 v1.1 小节。

### AI-12　登录图标乱码修复与学生成绩档案交互优化

- **日期**：2026-12-29
- **工具**：DeepSeek Harness（deepseek-flash 模型）。
- **用户反馈（提示要点归纳）**：登录页特性列表前的圆形图标出现乱码（截图为非 ASCII 字符 `✓` 被错误解码）；给某个学生添加一门新成绩应换一种更自然的优化方式，而不是在学生列表里重新单独弄一排按钮；优化完成后重新打开展示。
- **原因定位与修改**：
  - 登录页 `.feature-list li::before` 的 `content: "✓"` 直接写入了非 ASCII 字符，样式表在部分静态响应解码路径下显示为乱码。修复：`style.css` 首行加 `@charset "UTF-8"`，图标改为纯 ASCII CSS Unicode 转义 `content: "\2713"`，并将全部 JSP 的样式链接升级为 `style.css?v=2.1` 强制刷新缓存；
  - 从学生列表每行移除“录入成绩”按钮，学生管理操作列恢复为更常规的“编辑 / 删除”；学生姓名改为可点击链接进入 `/student/detail?id=` 的成绩档案；
  - 新增 `StudentDetailServlet`（`/student/detail`）与 `student_detail.jsp`：显示学生头像/姓名/学号/班级/建档时间，已录课程数、平均分、及格率，最高/最低分；下方展示该生已有成绩及等级徽章/修改人/更新时间/修改成绩入口；无成绩时显示引导空状态；
  - 档案页右侧内嵌“为 [学生姓名] 添加新成绩”表单，包含隐藏的 `studentId` 与 `from=detail`，只需填写课程名（datalist 联想）与分数；`ScoreSaveServlet` 成功时重定向回该生 `/student/detail?id=…`，失败时通过 Session 保存 `flashError`、`inlineCourseName`、`inlineScore` 再回跳档案页，保留输入并在顶部提示错误；
  - `ScoreSaveServlet` 成功提示、重复课程、分数 0～100、修改人逻辑保持不变；全局成绩管理页的“录入成绩”仍可用于不指定学生时先打开表单再下拉选择；
  - 成绩列表中的学生姓名同样可点击进入该生成绩档案，实现从成绩记录反查学生档案。
- **构建与验证**：
  - `mvn -B -ntp clean package`：`BUILD SUCCESS`，Java 源文件由 24 增为 **25** 个（新增 StudentDetailServlet），WAR 重新生成；
  - 重新部署到 D 盘独立 Tomcat9.0.99 + MySQL8.0.29，`/health` HTTP 200 `app=UP/db=UP`；
  - 执行 v1.2 HTTP 自动化检查 **22/22 通过**（见测试报告 §8）：学生列表不再含每行录入按钮；点击姓名链接 `/student/detail?id=1`；档案页显示李明已有2条成绩、平均分90.3、及格率100.0%；从档案页为该生内嵌新增成功并统计更新；重复课程和非法分数错误回显、保留输入；教师修改人记录仍正确；删除测试记录后恢复演示基线；同时在最终构建上重跑 v1.1 的 25 项回归，**25/25 通过**；
  - 浏览器实际打开检查：登录页乱码消失，显示规范对勾图标；学生列表仅编辑/删除，点击姓名进入新版成绩档案；教学概览与成绩管理新版样式正常。
- **处置**：采纳；代码以 `feat(profile): 新增学生成绩档案并修复界面图标乱码` 提交，文档以 `docs(profile): 更新成绩档案交互说明与验证记录` 提交，沿用 `feature/student-profile → dev → main` 流程并推送 GitHub。
- **证据**：`DashboardServlet.java`、`StudentDetailServlet.java`、`ScoreSaveServlet.java`、`StudentListServlet.java`、`ScoreListServlet.java`、`StudentDao.java`、`ScoreDao.java`、`StudentService.java`、`ScoreService.java`、`style.css`、`login.jsp`、`nav.jsp`、`messages.jsp`、`dashboard.jsp`、`student_list.jsp`、`student_detail.jsp`、`student_form.jsp`、`score_list.jsp`、`score_form.jsp`、`score_edit.jsp`、`README.md`、`docs/需求/需求规格说明书.md`、`docs/设计/**`、`docs/测试/测试报告.md`、`docs/测试/缺陷登记与回归记录.md`；本次 `feature/ui-ux`、`feature/student-profile` 相关提交（见 `git log`）。

### AI-13　改进动作清单复核与核心业务验证补齐

- **日期**：2026-12-30
- **工具**：DeepSeek Harness（deepseek-flash 模型）。
- **用户反馈（提示要点归纳）**：给出 10 项“仍存在的问题”，涉及 README 的 DEPLOY 链接、数据库配置外置、last_modified_by 字段、外键、/health、Service 层 SQLException、提交规范、PDF 的 Git LFS、Docker/部署验证材料，以及测试报告缺核心业务规则验证。
- **核实与判断**：
  - DEPLOY.md、src/main/resources/db.properties、HealthServlet（不是 HealthCheckServlet）、外键主体、8 份 PDF 的 LFS 跟踪都已存在；`modifier` 是最终统一字段而非 `last_modified_by`，不添加同义列；
  - 真实缺口是：Service 层仍声明并抛出 SQLException、Controller 直接捕获 SQLException；外键没有显式写 `ON DELETE RESTRICT`；不存在的学生 ID 仍靠外键异常返回 500；DEPLOY 目录/数量过时；测试报告缺可重复的核心规则集成验证；
  - 因此只改真实缺口，不用重复造功能来迎合误报。
- **修改**：
  - 新增 `exception/ServiceException`（运行时业务异常）；`UserService`/`StudentService`/`ScoreService` 捕获 `SQLException`、写入 `java.util.logging` 日志并抛出通用提示 `ServiceException`；Controller 改捕获 `ServiceException`，不将 SQL 原因作为用户提示；
  - `ScoreSaveServlet` 录入前调用 `StudentService.findById`，不存在的学生 ID 返回“所选学生不存在或已被删除”，修复 DEF-007；
  - `db/init.sql` 外键补 `ON DELETE RESTRICT`，数据库设计文档同步；
  - 新增 `scripts/verify_core_rules.py`（27 项真实 HTTP 断言，自动清理）；`check_repo_consistency.py` 扩为 31 项；
  - 修正 DEPLOY/README/需求/架构/数据库/接口/测试用例/安全/缺陷/整改记录中的计数、排序、异常描述；新增 `docs/评审整改记录.md` §4。
- **构建与验证**：
  - `mvn -B -ntp clean package`：`BUILD SUCCESS`，Java **26** 个、JSP **10** 个，WAR 4,355,175 字节，SHA-256 `45D446A4C45BD7AD51F24B818BA77C3C68C48C7A160E4BF386F2339ACF046E86`；
  - D 盘独立 Tomcat9.0.99 + MySQL8.0.29 重新部署，`/health` HTTP 200 `app=UP db=UP`；
  - `verify_deploy.py` 3/3、`verify_core_rules.py` **27/27**、页面冒烟 **13/13**、一致性 **31/31**；
  - MySQL 元数据 `DELETE_RULE=RESTRICT`；直接插孤儿成绩 ERROR 1452、重复学号 ERROR 1062，拒绝后仍为 2 用户/3 学生/4 成绩；
  - 临时 Java 探针验证默认 `db.properties` 连接正常，`-Ddb.url` 与 `DB_URL` 可覆盖默认，错误库下 `StudentService.list()` 抛 `ServiceException`（cause 为 `SQLSyntaxErrorException`），message 不含 SQL/驱动细节；
  - 测试后恢复演示基线并再次执行 `verify_deploy.py` 全部 PASS。
- **未做/仍开放**：DEF-006 非数字 `id` 未统一捕获；DEF-002/003/004/005/008/013/014 等仍开放；仍无 JUnit 源码；本机无 Docker，未运行 Compose（只保留工件与静态核对；该实测缺口随后由 AI-14 在 GitHub Actions 补齐）；不重写已发布的历史提交。
- **处置**：采纳真实缺口并完成；本轮提交按 Conventional Commits 规范统一提交，保留已有历史哈希。
- **证据**：`src/main/java/com/chenchen/banjiguanli/exception/ServiceException.java`、三个 Service、相关 Controller、`ScoreSaveServlet.java`、`db/init.sql`、`scripts/verify_core_rules.py`、`scripts/check_repo_consistency.py`、`DEPLOY.md`、`README.md`、`docs/评审整改记录.md` §4、`docs/测试/测试报告.md` §9、`docs/测试/缺陷登记与回归记录.md` §7。

---

### AI-14　Docker Compose 真实容器验证与容器中文字符集修复

- **日期**：2026-12-30
- **工具**：DeepSeek Harness（deepseek-flash 模型）。
- **用户要求**：Docker 问题也必须解决；本机为 Windows 11 家庭版，没有 Docker/WSL 且当前会话无管理员权限。用户选择“GitHub Actions 实测（推荐）”方案，允许推送临时验证分支运行真实 Docker。
- **实施**：
  - Dockerfile 改为多阶段：`maven:3.9.9-eclipse-temurin-11 AS build` 在容器内 `mvn -B -ntp clean package`；运行阶段为 `tomcat:9.0.99-jdk11-temurin`，复制 `/build/target/banjiguanli.war`，无需宿主机预装 Maven/JDK 或预构建 WAR；
  - docker-compose 去除过时 `version`，保留 MySQL8 + Tomcat9 编排、健康依赖、数据卷与环境变量连接，并给含 `&` 的 `DB_URL` 加 YAML 引号；
  - 新增 `.dockerignore` 缩小上下文；新增 `.github/workflows/docker-compose-smoke.yml`，在真实 Docker 环境执行 `docker compose config --quiet`、`docker compose up -d --build`、健康等待、`verify_deploy.py`、`verify_core_rules.py`、状态查看和 `docker compose down -v`；
  - 由于当前 Git 的 Windows Schannel 后端无法完成 TLS 握手，临时验证分支通过 GitHub Git Data API 创建，Git 树与本地验证树一致；这是推送方式差异，不改变提交内容。
- **真实失败与修复**：
  - 首次运行 52670177522：Docker 镜像构建、Compose 启动、`/health` 与部署验证 3/3 全部通过；核心规则 26/27，仅“被保护学生仍存在”失败；
  - 根因：`mysql:8.0` 容器首次自动执行 `db/init.sql` 时客户端字符集未显式固定，UTF-8 中文种子被按 latin1 解读；本地用 `--default-character-set=utf8mb4` 导入所以此前未暴露；
  - 修复：`db/init.sql` 顶部加 `SET NAMES utf8mb4;`；工作流新增种子学生查询，核对学生姓名/班级 UTF-8；没有把测试改成只用 ASCII 来掩盖问题，DEF-015 登记为已修复；
  - 第二次运行 **52670788373**：所有步骤 success。Docker 29.4.2、Compose v5.1.3、runner `ubuntu-26.04`；容器内 Maven 编译 26 个 Java 源文件并生成 WAR；MySQL healthy、app started、健康检查 `app=UP/db=UP`、部署验证 3/3、种子数据“李明/王芳/赵强/软件工程2班”正确、核心规则 **27/27**、容器/卷/网络清理完成。
- **验证边界**：Docker 实测在 GitHub 托管运行器完成；当前 Windows 笔记本仍未安装 Docker/WSL，因此不称为“本机 Docker Desktop 实测”。本机独立 Tomcat9 + MySQL8 部署与核心规则 27/27 仍见测试报告 §9。
- **证据**：`Dockerfile`、`.dockerignore`、`docker-compose.yml`、`.github/workflows/docker-compose-smoke.yml`、`db/init.sql`、`docs/测试/测试报告.md` §10、`docs/测试/缺陷登记与回归记录.md` §8、运行地址 <https://github.com/cccc273/javaee-cd-2026-24110741091-chenchen/actions/runs/52670788373>。

---

## 4. 实验八：AI 使用复盘

- **最信任 AI 的地方**：格式化的机械代码，例如 SQL 建表语句、`pom.xml` 依赖、`docker-compose` 配置、JSP 的 JSTL 循环模板。这类内容规范明确、出错容易一眼看出，AI 生成后稍作检查即可使用。
- **最不信任 AI 的地方**：涉及版本兼容的业务代码。AI 多次建议把项目改成 Spring Boot 3 或 Tomcat10，一旦照做就会引入 `jakarta.*`，直接违背课程基线；其次是业务规则边界，例如把“分数 0~100”生成成不等价的条件。
- **典型错误识别**：AI 以“更现代”为由建议升级到 Tomcat10 / Spring Boot 3。识别方法是看到 `jakarta.servlet` 或 Tomcat10 就立即对照基线 `javax.servlet` + Tomcat9，不一致就拒绝并改回。
- **给下一届的提醒**：AI 默认按“最新最流行”给答案，但课程要求固定的旧版本基线；永远先让 AI 说清它用的是 `javax` 还是 `jakarta`、Tomcat9 还是 Tomcat10，再决定是否采信。
- **结论**：AI 是加速器，但方向盘必须握在自己手里——“AI 给草稿，人做判断”。
- **处置**：无新增代码变更，复盘写入实验八报告并随最终提交 `27ce3ed528` 归档。
- **证据**：`docs/实验报告/实验八 GitHub最终提交与课程总结.pdf` §3、§6。

---

## 5. 人工验证与最终仓库核对

### 5.1 最终代码静态核对（对照 `javaee8` 最新提交）

| 核对项 | 结果 | 仓库证据 |
| --- | --- | --- |
| 技术基线保持 JavaEE8 / Tomcat9 | 通过：`war` 打包，JDK11 编译目标；依赖 `javax.servlet-api:4.0.1`（provided）、`javax.servlet.jsp-api:2.3.3`、`jstl:1.2`；源码与 `pom.xml` 无 `jakarta.*` | `pom.xml`、`src/main/java/**` |
| 学生列表分层 | 通过：`StudentListServlet` 只调用 `StudentService`；JDBC 在 `StudentDao`，使用 `PreparedStatement` | `StudentListServlet.java`、`StudentService.java`、`StudentDao.java` |
| 视图使用 JSTL / EL | 基本落实：学生列表使用 `<c:forEach>` 与 EL；保留 1 处清理 `flashError` 的 `session.removeAttribute` 脚本片段 | `src/main/webapp/student_list.jsp` |
| 分数 0~100 闭区间 | 通过：最终 `validateScore` 拒绝 `<0` 或 `>100`，新增与修改共用 | `ScoreService.java` |
| 数据库配置外置 | 通过：`-Ddb.*` > `DB_*` 环境变量 > `db.properties` 默认值 | `DBUtil.java`、`docker-compose.yml` |
| 健康检查接口 | 通过：`/health` 返回 `app=UP`、`db=UP`；数据库连不上返回 503 与 `db=DOWN`；已放行登录拦截 | `HealthServlet.java`、`LoginFilter.java` |
| 部署验证脚本 | 通过：探活 → `admin` 登录跳转到学生列表 → 列表页标题渲染，三步全部通过才退出 0 | `scripts/verify_deploy.py` |
| 视图代码片段如实说明 | 最终仓库并非“零 `<% %>`”，但仅剩上述 1 处一次性清理；AI 原稿中的遍历脚本已改为 JSTL / EL | `student_list.jsp` 第 13 行 |

### 5.2 仓库留档的实测记录

- **实验七本机部署验证**（报告记录的输出）：
  ```text
  $ python scripts/verify_deploy.py http://localhost:8080/banjiguanli
  [PASS] 健康检查  /health -> app=UP  db=UP
  [PASS] 登录  admin/****** -> http://localhost:8080/banjiguanli/student/list
  [PASS] 学生列表  /student/list -> 标题与表格渲染正常
  部署验证结果：全部通过
  ```
- **最终 README 记录的独立环境复现**：Windows 11 + JDK 11.0.33.1 + Maven 3.9.9 + Tomcat 9.0.99（新实例，HTTP 8090）+ MySQL 8.0.29（新库 `banjiguanli2`）；仅依据 `DEPLOY.md` 从 clone 复现，登录页、学生列表、`/health` 均正常，库内 3 名学生 / 4 条成绩初始化正确；复现命令 `python scripts/verify_deploy.py http://localhost:8090/banjiguanli`。
- **Git 提交记录**：默认分支 `javaee8` 共 25 次提交（GitHub 实际记录），最终提交 `27ce3ed528ef04031428accc67de5370f42de5ba`；此前 `06913f4c76` 为 README 定稿，`27ce3ed` 仅追加八份实验报告 PDF。实验八报告正文记录的“24 次”是追加报告 PDF 之前的数量。
- **迁移后的课程设计仓库**：保留原 `javaee8` 完整提交历史，代码基线仍为 `27ce3ed528`；2026-12-28 新增课程设计文档、README/目录规范整理与测试材料提交（见 `git log`）。
- **局限如实说明**：本日志 AI-01～AI-08 的验证记录来自仓库留档报告与 README；AI-09 本轮实际执行了隔离副本 Maven 构建与源码静态核对，未在本地重新安装/启动 Tomcat、MySQL 做全量运行部署；Docker Compose 与第二套独立环境的运行结论均为仓库已有留档，不冒充本次新执行的实测。

---

## 6. 记录边界与差异说明

1. **非逐字原始聊天导出**：仅 AI-01 有报告留档的 prompt 原文，其余为报告归纳；不虚构未留档的 prompt、模型回复原文或耗时。
2. **证据口径以最终代码为准**：实验八总结对 `score>0` 的文字描述（“100 分也拦掉”）与实际表达式行为不一致，已在 AI-03 注明；最终代码为 0~100 闭区间。
3. **脚本片段表述以实际文件为准**：实验四报告说“删掉脚本片段改用 JSTL”，最终仓库仍保留 1 处 `session.removeAttribute("flashError")`；AI_LOG 按最终文件如实记录，不写成完全零脚本。
4. **Compose 方案证据边界**：最终仓库保留 Compose 文件及 AI 建议的健康检查 / 依赖写法；留档实测的是独立 Tomcat9 手工部署与验证脚本，未记录 Compose 容器实际启动结果。
5. **实验六为搭档项目**：Redis 排障针对 `zhiketong` 部署环境，不改变 `banjiguanli` 源码，单列为 AI-06 并明确标注。
6. **AI-09 为课程设计整理阶段实际会话**：只记录本次实际请求与产出，不伪造原始 prompt 逐字稿；AI 生成的需求/设计/测试文档需本人最终复核并内化，测试报告明确区分本轮实测、静态核对与历史留档，不把历史通过写成当前重新执行。
7. **旧 SDD 拆分稿与最终提交稿的区别**：此前从旧 Spring Boot SDD 拆出的需求/架构草稿仅用于抽取结构；本次课程设计仓库提交的是按最终 JavaEE8 代码重写的 v1.0，旧草稿不进入最终文档验收口径。

---

## 7. 证据追踪表

| 编号 | 报告 / 留档证据 | 最终代码或工件 | 关联提交（短哈希） |
| --- | --- | --- | --- |
| AI-01 | 实验四报告 §2、§5 | `StudentListServlet.java`、`StudentService.java`、`StudentDao.java`、`student_list.jsp` | `f35e2a18a0`、`ee1b439afc`、`b4cd4ae2e5` |
| AI-02 | 实验四报告 §3；实验八报告 §3 | `pom.xml`、`README.md`、全部 `javax.servlet` 源码 | `f1a38431db` |
| AI-03 | 实验五报告 §2；实验八报告 §3 | `ScoreService.java` | `07f9ffb810` |
| AI-04 | 实验五报告 §2；实验七报告 §2 | `DBUtil.java`、`db.properties`、`docker-compose.yml` | `80bb521985`、`57d4b84c77` |
| AI-05 | 实验五报告 §3、§4、§8 | `docker-compose.yml`、`Dockerfile`、`DEPLOY.md` | `57d4b84c77` |
| AI-06 | 实验六报告 §8 | 仅报告留档，无 banjiguanli 代码变更 | — |
| AI-07 | 实验七报告 §5 | `docker-compose.yml`、`HealthServlet.java`、`scripts/verify_deploy.py` | `57d4b84c77`、`a2948d1533`、`f2b4edc2f7` |
| AI-08 | 实验八报告 §3、§6 | `docs/实验报告/**`（八份 PDF） | `27ce3ed528`（最终提交） |
| AI-09 | 2026-12-28 整理会话；四份课程设计文件；最终源码与构建实测 | `README.md`、`架构与数据库文档.md`、`AI_LOG.md`、`docs/需求/**`、`docs/设计/**`、`docs/测试/**`、`db/init.sql`、`.gitignore` | 本仓库课程设计文档系列提交（见 `git log`） |
| AI-10 | 2026-12-29 平台评语与本次整改会话；远端 `main ae33e88` 文件/代码核实；Git LFS 迁移验证 | `README.md`、`AI_LOG.md`、`docs/需求/需求规格说明书.md`、`docs/设计/**`、`docs/测试/**`、`docs/评审整改记录.md`、`CONTRIBUTING.md`、`scripts/check_repo_consistency.py`、`.gitattributes`、`docs/实验报告/*.pdf`（LFS） | 本次整改提交（见 `git log`） |
| AI-11 | 2026-12-29 UI/UX 反馈与优化部署会话；Maven 构建与 25 项 HTTP 自动化检查 | `DashboardServlet.java`、`StudentDao.java`、`ScoreDao.java`、`StudentService.java`、`ScoreService.java`、相关 Servlet、`style.css`、全部 JSP、`README.md`、`docs/测试/测试报告.md` | 本仓库 `feature/ui-ux` 与合并到 `dev`/`main` 的提交（见 `git log`） |
| AI-12 | 2026-12-29 用户二次 UI 反馈、构建与新功能验证会话；v1.2 HTTP 自动化检查 | `StudentDetailServlet.java`、`student_detail.jsp`、`student_list.jsp`、`score_list.jsp`、`ScoreSaveServlet.java`、`style.css`、`login.jsp`、`README.md`、`docs/测试/测试报告.md` | 本仓库 `feature/student-profile` 与合并到 `dev`/`main` 的提交（见 `git log`） |

---

**日志结论**：AI 在模板化代码生成、SQL/依赖草稿、部署辅助、报错解释以及课程设计文档整理与核对上提高了效率；实验阶段的版本基线、业务规则边界、安全配置和分层结构输出经过人工审查、修改或拒绝，并通过构建、部署和仓库留档验证；AI-09 的课程设计文档按最终代码与课程文件重写，已实际执行构建与静态核对；AI-10 对平台评语逐条核实，只修复真实问题，对误报用文件/代码证据说明并加入自动一致性检查与 Git LFS 管理；运行回归与业务安全缺陷如实登记为后续迭代任务，所有 AI 辅助内容均已在 README 与日志中声明。
