# 模块 02: 容器与镜像基础操作

## 学习目标
1. 掌握 Docker 镜像的生命周期管理 (Pull, List, Remove)。
2. 掌握 Docker 容器的基本操作 (Run, Stop, Start, RM, PS, Logs)。
3. 理解容器的前后台运行模式。

---

## 理论讲解

### 镜像 (Image) 操作
- **拉取镜像**: `docker pull <image_name>:<tag>` (默认 tag 为 latest)。
- **查看镜像**: `docker images`。
- **删除镜像**: `docker rmi <image_id>`。

### 容器 (Container) 操作
- **运行容器**: `docker run [OPTIONS] <image_name>`。
  - `-d`: 后台运行 (detached mode)。
  - `-it`: 交互模式运行。
  - `--name`: 指定容器名称。
  - `-p`: 端口映射 (host:container)。
- **查看正在运行的容器**: `docker ps`。
- **查看所有容器 (含停止)**: `docker ps -a`。
- **停止容器**: `docker stop <container_id_or_name>`。
- **删除容器**: `docker rm <container_id_or_name>`。
- **查看日志**: `docker logs <container_id_or_name>`
- **进入正在运行的容器**: `docker exec -it <container_id_or_name> bash`

---

## 常见问题排查 (Troubleshooting)

### 容器名称冲突 (Conflict)
如果你看到类似 `Conflict. The container name "/my-nginx" is already in use` 的错误，这意味着你尝试创建一个名为 `my-nginx` 的新容器，但 Docker 中**已经存在一个同名容器**了。

**为什么会发生？**
- Docker 要求在同一台主机上，每个容器的 `--name` 必须是唯一的。
- 即使容器已经停止 (Exited 状态)，它的名字仍然被占用。

**解决方法：**
1. **删除旧容器**: 如果不再需要，先删除它：`docker rm my-nginx`。
2. **强制删除并重启**: `docker rm -f my-nginx && docker run ...`。
3. **换个名字**: 使用 `--name my-nginx-v2`。
4. **查看所有容器**: 运行 `docker ps -a` 确认那个“占位”的容器到底是谁。

---

## 实战操作演示

### 1. 拉取并运行 Nginx 容器
```bash
docker pull nginx:latest
docker run -d --name my-nginx -p 8080:80 nginx
```
**说明**:
- `nginx` 镜像默认监听 80 端口。
- `-p 8080:80` 将主机的 8080 端口映射到容器的 80 端口。
- 访问 `http://localhost:8080` 即可看到 Nginx 欢迎页面。

### 2. 管理容器
- **停止**: `docker stop my-nginx`
- **查看状态**: `docker ps -a` (显示 Exited)
- **启动**: `docker start my-nginx`
- **查看日志**: `docker logs my-nginx`

---

## 动手练习任务

### 任务: 部署并操作一个 Redis 容器
1. 拉取 `redis:latest` 镜像。
2. 运行一个名为 `my-redis` 的 Redis 容器，以后台模式运行。
3. 使用 `docker exec` 进入 `my-redis` 容器，并运行 `redis-cli ping` 命令，确保返回 `PONG`。
4. 退出容器后，停止并删除 `my-redis` 容器。

---

## 结果验证

运行模块根目录下的验证脚本：
```bash
bash verify-module-02.sh
```
如果输出 "Module 02 verification successful!", 说明你已掌握基本操作。
