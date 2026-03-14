# 模块 06: Docker Compose：多容器应用编排实战

## 学习目标
1. 掌握 Docker Compose 的基本语法 (YAML)。
2. 学习如何使用 Compose 同时管理多个相互依赖的容器。
3. 理解 Compose 中的服务 (Services)、网络 (Networks) 和卷 (Volumes)。

---

## 理论讲解

### 为什么需要 Docker Compose？
在实际应用中，一个项目通常包含多个容器 (如 Java 应用 + MySQL 数据库 + Redis 缓存)。手动逐个运行容器并配置网络非常繁琐。Docker Compose 允许你通过一个 YAML 文件定义所有服务，并使用一条命令一键启动。

### YAML 核心配置项
- **version**: Compose 文件的版本。
- **services**: 定义各个容器服务。
  - **image/build**: 指定镜像或构建路径。
  - **ports**: 端口映射。
  - **environment**: 设置环境变量。
  - **depends_on**: 指定启动顺序。
  - **networks/volumes**: 引用全局定义的网络和卷。

### 常用命令
- **启动所有服务**: `docker-compose up -d`
- **查看服务状态**: `docker-compose ps`
- **停止并删除所有服务**: `docker-compose down`
- **查看日志**: `docker-compose logs -f`

---

## 实战操作演示

### 1. 场景：Java 应用 + MySQL 数据库
我们将部署一个简单的 Java 程序，它会尝试连接到同一个网络下的 MySQL 数据库并打印连接状态。

### 2. 查看 docker-compose.yml
在本目录下查看 `docker-compose.yml`。注意它是如何定义 `db` (MySQL) 和 `app` (Java) 服务的，以及如何通过 `MYSQL_HOST=db` 让 Java 应用找到数据库。

### 3. 一键部署
```bash
docker-compose up -d
```

---

## 深入理解：`docker-compose up -d` 背后发生了什么？

当你运行这条命令时，Docker Compose 会按照 `docker-compose.yml` 的定义执行以下步骤：

1. **解析配置**: 读取 YAML 文件，确定需要哪些服务、网络和卷。
2. **构建/拉取镜像**:
   - 发现 `app` 服务有 `build` 指令，于是调用 `app/Dockerfile` 进行镜像构建。
   - 发现 `db` 服务指定了 `image: mysql:8.0`，于是从 Docker Hub 拉取镜像。
3. **创建网络 (Network)**: 创建 `app-network`，让容器间可以通过名称（如 `db`）互相访问。
4. **创建数据卷 (Volume)**: 创建 `mysql-data`，确保数据库重启后数据不丢失。
5. **启动容器 (Containers)**:
   - 根据 `depends_on` 顺序，先启动 `mysql-db`。
   - 接着启动 `java-app`，并将配置好的环境变量注入到容器中。

**结果**: 你只需一条命令，就搭建起了一个完整的“Java + 数据库”分布式环境！

---

## 动手练习任务

### 任务: 扩展服务并观察行为
1. 在 `docker-compose.yml` 中，尝试将 MySQL 的版本改为 `8.0`。
2. 添加一个新的服务 `redis`，使用镜像 `redis:alpine`。
3. 运行 `docker-compose up -d` 并观察 Compose 是如何只更新已更改的服务而保留其他的。
4. 使用 `docker-compose logs app` 查看 Java 应用是否成功连接到数据库。

---

## 结果验证

运行模块根目录下的验证脚本：
```bash
bash verify-module-06.sh
```
如果输出 "Module 06 verification successful!", 说明你已掌握多容器编排！
