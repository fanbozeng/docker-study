# 第一阶段：编译阶段
FROM eclipse-temurin:11-jdk AS build
WORKDIR /app
COPY Main.java .
RUN javac Main.java

# 第二阶段：运行阶段
FROM eclipse-temurin:11-jre
WORKDIR /app
COPY --from=build /app/Main.class .

# 设置默认环境变量
ENV DB_HOST=db
ENV DB_PORT=3306
ENV DB_USER=root
ENV DB_PASS=password

# 运行 Java 应用
CMD ["java", "Main"]
