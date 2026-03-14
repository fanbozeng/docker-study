# 模块 05: Docker 网络：容器间通信与网络模式

## 学习目标
1. 理解 Docker 默认网络模式 (Bridge, Host, None)。
2. 掌握 自定义桥接网络 (User-defined Bridge) 的创建与使用。
3. 学习 容器间如何通过名称进行通信 (DNS)。

---

## 理论讲解

### 默认网络模式
- **Bridge (默认)**: 容器通过虚拟网桥 `docker0` 进行通信。
- **Host**: 容器共享主机的网络栈，不进行网络隔离。
- **None**: 容器只有回环网口 (lo)，不具备外部连接。

### 自定义桥接网络 (推荐)
默认的 `bridge` 网络不支持容器名 DNS 解析，而**自定义网络**支持。这意味着你可以通过容器名直接通信，而无需关注 IP 地址。

### 核心命令
- **创建网络**: `docker network create my-net`
- **查看网络**: `docker network ls`
- **连接容器到网络**: `docker network connect my-net <container>`
- **断开连接**: `docker network disconnect my-net <container>`

---

## 实战操作演示

### 1. 创建自定义网络
```bash
docker network create app-network
```

### 2. 运行两个容器并进行通信
我们将运行一个 Nginx 容器和一个 Alpine 容器，尝试通过容器名相互访问。

```bash
# 运行 Nginx
docker run -d --name web-server --network app-network nginx

# 运行 Alpine 并测试 ping
docker run --rm --network app-network alpine ping -c 4 web-server
```
**说明**: 你会发现 `ping web-server` 成功了！这就是自定义网络的内置 DNS 功能。

---

## 动手练习任务

### 任务: 跨网络通信
1. 创建两个自定义网络：`net-frontend` 和 `net-backend`。
2. 运行一个 `backend-app` 容器在 `net-backend` 中。
3. 运行一个 `frontend-app` 容器在 `net-frontend` 中。
4. 尝试让 `frontend-app` 访问 `backend-app`。你会发现失败了。
5. 将 `frontend-app` 也连接到 `net-backend` 中。
6. 再次尝试访问，验证是否成功。

---

## 结果验证

运行模块根目录下的验证脚本：
```bash
bash verify-module-05.sh
```
如果输出 "Module 05 verification successful!", 说明你已掌握网络配置。
