# 模块 03: Dockerfile 实战：构建自定义 Java 镜像

## 学习目标
1. 掌握 Dockerfile 的核心指令。
2. 学习如何针对 Java 应用编写高效的 Dockerfile。
3. 理解 **多阶段构建 (Multi-stage Build)** 的概念，优化镜像体积。

---

## 理论讲解

### Java 应用容器化的关键指令
- **FROM**: 指定基础镜像。开发阶段常用 `openjdk` 或 `maven/gradle`。
- **COPY**: 将 `.jar` 包或源码复制到容器。
- **WORKDIR**: 设置运行目录。
- **RUN**: 执行编译命令 (如 `mvn clean package`) 或安装工具。
- **CMD**: 运行 Java 应用 (`java -jar app.jar`)。

### 多阶段构建 (推荐)
多阶段构建允许你在一个 Dockerfile 中使用多个 `FROM`。例如：第一阶段使用 `maven` 编译源码，第二阶段只将生成的 `jar` 包复制到轻量级的 `jre` 镜像中，这样最终生成的镜像会非常小。

---

## 实战操作演示

### 1. 准备 Java 源代码
在本目录下已有 `Main.java`。它是一个简单的控制台程序，每隔 5 秒打印一条消息。

### 2. 编写 Dockerfile
在本目录下已为你准备好了 `Dockerfile` 示例。它使用了多阶段构建：
- **第一阶段 (Build Stage)**: 使用 OpenJDK 编译 Java 源码。
- **第二阶段 (Final Stage)**: 仅包含编译后的 `.class` 文件和最小运行时环境。

### 3. 构建并运行镜像
```bash
# 构建镜像
docker build -t my-java-app:1.0 .

# 运行镜像
docker run --name java-container my-java-app:1.0
```
你会看到控制台每隔 5 秒输出 "Hello from Java inside Docker!"。

---

## 动手练习任务

### 任务: 修改代码并更新镜像
1. 打开 `Main.java`，将输出信息修改为 "Hello Java Developer!"。
2. 重新执行构建：`docker build -t my-java-app:2.0 .`
3. 停止并删除旧容器，运行 2.0 版本的镜像。
4. 观察输出内容是否已更新。

---

## 结果验证

运行模块根目录下的验证脚本：
```bash
bash verify-module-03.sh
```
如果输出 "Module 03 verification successful!", 说明你已掌握 Java 镜像构建。
