# 第一阶段：编译阶段
FROM eclipse-temurin:11-jdk AS build
WORKDIR /app
COPY Main.java .
RUN javac Main.java

# 第二阶段：运行阶段
FROM eclipse-temurin:11-jre
WORKDIR /app
# 仅从编译阶段复制生成的 .class 文件
COPY --from=build /app/Main.class .

# 运行 Java 应用
CMD ["java", "Main"]
