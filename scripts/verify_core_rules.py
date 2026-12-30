# -*- coding: utf-8 -*-
"""核心业务规则集成验证（仅使用 Python 标准库）。

运行前置：已按 DEPLOY.md 部署并执行 db/init.sql（2 用户 / 3 学生 / 4 成绩）。
运行方式：python scripts/verify_core_rules.py http://127.0.0.1:8080/banjiguanli
验证内容：学号唯一性与 trim、删除学生关联保护、成绩 0~100 闭区间与非法值、重复课程、
不存在学生提示，以及新增/删除后的清理。脚本会清理本脚本创建的临时数据，不修改演示数据。
"""
import http.cookiejar
import re
import sys
import urllib.parse
import urllib.request

BASE = (sys.argv[1] if len(sys.argv) > 1 else "http://localhost:8080/banjiguanli").rstrip("/")
results = []


def check(name, condition, extra=""):
    results.append((name, bool(condition), extra))


def make_session():
    jar = http.cookiejar.CookieJar()
    return urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))


def request(opener, path, data=None):
    body = urllib.parse.urlencode(data).encode("utf-8") if data is not None else None
    req = urllib.request.Request(BASE + path, data=body)
    with opener.open(req, timeout=15) as response:
        return response.status, response.geturl(), response.read().decode("utf-8")


def search_students(opener, keyword):
    query = urllib.parse.urlencode({"keyword": keyword})
    return request(opener, "/student/list?" + query)[2]


def search_scores(opener, keyword):
    query = urllib.parse.urlencode({"keyword": keyword})
    return request(opener, "/score/list?" + query)[2]


def row_count(html):
    return len(re.findall(r'<a class="person-cell person-link"', html))


def first_hidden_id(html):
    match = re.search(r'<input type="hidden" name="id" value="(\d+)">', html)
    return match.group(1) if match else None


def score_id_by_course(opener, course):
    html = search_scores(opener, course)
    if row_count(html) != 1:
        return None
    return first_hidden_id(html)


def delete_score(opener, score_id):
    return request(opener, "/score/delete", {"id": score_id})


def delete_student(opener, student_id):
    return request(opener, "/student/delete", {"id": student_id})


opener = make_session()
created_score_ids = set()
created_student_id = None

try:
    status, url, html = request(opener, "/login", {"username": "admin", "password": "123456"})
    check("admin 登录成功", status == 200 and url.endswith("/student/list"))

    # 1. 学号唯一性：新增重复、含首尾空格重复、编辑为他人学号。
    _, url, html = request(opener, "/student/add", {
        "studentNo": "2024001", "name": "核心规则重复学号", "className": "自动化校验"
    })
    check("新增重复学号被拒绝并显示业务提示",
          url.endswith("/student/add") and "学号已存在：2024001" in html)
    check("新增重复学号未写入数据库", row_count(search_students(opener, "核心规则重复学号")) == 0)

    _, url, html = request(opener, "/student/add", {
        "studentNo": "  2024001  ", "name": "核心规则空格学号", "className": "自动化校验"
    })
    check("学号 trim 后仍识别为重复", url.endswith("/student/add") and "学号已存在：2024001" in html)
    check("带空格重复学号未写入数据库", row_count(search_students(opener, "核心规则空格学号")) == 0)

    _, url, html = request(opener, "/student/edit", {
        "id": "2", "studentNo": "2024001", "name": "王芳", "className": "软件工程2班"
    })
    check("编辑学号与其他学生冲突时被拒绝",
          url.endswith("/student/edit") and "学号已被其他学生占用：2024001" in html)
    check("冲突编辑后原学生学号保持 2024002", row_count(search_students(opener, "2024002")) == 1)

    # 2. 删除学生关联保护（王芳最初有 1 条成绩）。
    _, url, html = request(opener, "/student/delete", {"id": "2"})
    check("删除有成绩学生被业务保护并提示条数",
          url.endswith("/student/list") and "该学生存在 1 条成绩记录" in html)
    check("被保护学生仍存在", row_count(search_students(opener, "王芳")) == 1)

    # 3. 新增学生与删除无成绩学生（验证后再清理）。
    _, url, html = request(opener, "/student/add", {
        "studentNo": "CORE-20261230", "name": "核心规则临时学生", "className": "自动化校验"
    })
    check("新增合法学生成功并跳转列表",
          url.endswith("/student/list") and "新增成功" in html)
    temp_student_html = search_students(opener, "CORE-20261230")
    if row_count(temp_student_html) == 1:
        created_student_id = first_hidden_id(temp_student_html)
    check("临时学生可在列表中检索到", row_count(temp_student_html) == 1 and created_student_id is not None)
    if created_student_id:
        _, url, html = delete_student(opener, created_student_id)
        check("删除无成绩的临时学生成功", url.endswith("/student/list") and "学生已删除" in html)
        check("临时学生删除后不可检索", row_count(search_students(opener, "CORE-20261230")) == 0)
        created_student_id = None

    # 4. 成绩范围：负数、大于 100、不存在的学生均被拒绝，不产生脏数据。
    _, url, html = request(opener, "/score/add", {
        "studentId": "2", "courseName": "核心规则-负数", "score": "-0.01"
    })
    check("负数成绩被拒绝且保留表单错误",
          url.endswith("/score/add") and "分数必须在 0 到 100 之间" in html)
    check("负数成绩未写入数据库", row_count(search_scores(opener, "核心规则-负数")) == 0)

    _, url, html = request(opener, "/score/add", {
        "studentId": "2", "courseName": "核心规则-超限", "score": "100.01"
    })
    check("超过 100 的成绩被拒绝且保留表单错误",
          url.endswith("/score/add") and "分数必须在 0 到 100 之间" in html)
    check("超过 100 的成绩未写入数据库", row_count(search_scores(opener, "核心规则-超限")) == 0)

    _, url, html = request(opener, "/score/add", {
        "studentId": "99999", "courseName": "核心规则-无效学生", "score": "80"
    })
    check("不存在的学生 ID 返回业务提示而非 500",
          url.endswith("/score/add") and "所选学生不存在或已被删除" in html)
    check("不存在学生的成绩未写入数据库", row_count(search_scores(opener, "核心规则-无效学生")) == 0)

    # 5. 0 分与 100 分是合法闭区间端点。
    _, url, html = request(opener, "/score/add", {
        "studentId": "2", "courseName": "核心规则-零分", "score": "0"
    })
    check("0 分录入成功并显示成功提示", url.endswith("/score/list") and "成绩录入成功" in html)
    zero_html = search_scores(opener, "核心规则-零分")
    check("0 分已保存并显示为 0.00", row_count(zero_html) == 1 and "0.00" in zero_html)
    zero_id = first_hidden_id(zero_html)
    if zero_id:
        created_score_ids.add(zero_id)

    _, url, html = request(opener, "/score/add", {
        "studentId": "2", "courseName": "核心规则-满分", "score": "100"
    })
    check("100 分录入成功并显示成功提示", url.endswith("/score/list") and "成绩录入成功" in html)
    full_html = search_scores(opener, "核心规则-满分")
    check("100 分已保存并显示为 100.00", row_count(full_html) == 1 and "100.00" in full_html)
    full_id = first_hidden_id(full_html)
    if full_id:
        created_score_ids.add(full_id)

    # 6. 同一学生同一课程去空格后不可重复，原分数不被覆盖。
    _, url, html = request(opener, "/score/add", {
        "studentId": "2", "courseName": "核心规则-查重", "score": "70"
    })
    check("首次录入课程成功", url.endswith("/score/list"))
    duplicate_id = score_id_by_course(opener, "核心规则-查重")
    if duplicate_id:
        created_score_ids.add(duplicate_id)
    _, url, html = request(opener, "/score/add", {
        "studentId": "2", "courseName": "  核心规则-查重  ", "score": "80"
    })
    check("同学生同课程（含首尾空格）重复录入被拒绝",
          url.endswith("/score/add") and "该学生此门课程的成绩已录入，不能重复" in html)
    duplicate_html = search_scores(opener, "核心规则-查重")
    check("重复录入未覆盖原成绩且仅保留一条记录",
          row_count(duplicate_html) == 1 and "70.00" in duplicate_html and "80.00" not in duplicate_html)
finally:
    # 清理本脚本新增的数据；即使中途断言失败也尽力执行。
    try:
        for score_id in sorted(created_score_ids):
            delete_score(opener, score_id)
        score_cleanup_html = search_scores(opener, "核心规则-")
        check("临时成绩全部清理", row_count(score_cleanup_html) == 0)
    except Exception as exc:  # noqa: BLE001 - 清理失败要如实作为验证失败输出
        check("临时成绩清理成功", False, str(exc))
    try:
        if created_student_id:
            delete_student(opener, created_student_id)
            check("临时学生已清理", row_count(search_students(opener, "CORE-20261230")) == 0)
    except Exception as exc:  # noqa: BLE001
        check("临时学生清理成功", False, str(exc))

passed = sum(1 for _, ok, _ in results if ok)
for name, ok, extra in results:
    print(("[PASS] " if ok else "[FAIL] ") + name + (f"  ({extra})" if extra and not ok else ""))
print(f"\n核心业务规则验证：{passed}/{len(results)} 通过")
sys.exit(0 if passed == len(results) else 1)
