# syntax=docker/dockerfile:1
# ========================================================
# 班级学生成绩管理 - 多阶段 Dockerfile
# 阶段一：JDK11 + Maven 在容器内构建 WAR，无需宿主机预装 Maven
# 阶段二：Tomcat9 + JDK11 运行，严格保持 javax.* / JavaEE8 基线
# ========================================================
FROM maven:3.9.9-eclipse-temurin-11 AS build

WORKDIR /build
COPY pom.xml ./
COPY src ./src
RUN mvn -B -ntp clean package

FROM tomcat:9.0.99-jdk11-temurin

LABEL org.opencontainers.image.title="banjiguanli" \
      org.opencontainers.image.description="班级学生成绩管理系统 - JavaEE8 + Tomcat9" \
      org.opencontainers.image.version="1.1.0"

ENV TZ=Asia/Shanghai \
    CATALINA_OPTS="-Dfile.encoding=UTF-8 -Duser.timezone=Asia/Shanghai"

WORKDIR /usr/local/tomcat

# 关闭不需要的示例与管理应用，减小默认攻击面
RUN rm -rf webapps/ROOT webapps/docs webapps/examples webapps/host-manager webapps/manager

COPY --from=build /build/target/banjiguanli.war /usr/local/tomcat/webapps/banjiguanli.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
