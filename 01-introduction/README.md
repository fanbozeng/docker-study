# 模块 01: Docker 核心概念与环境验证

## 学习目标
1. 理解 Docker 容器与传统虚拟机的区别。
2. 了解 Docker 的核心组件：Client, Host, Registry。
3. 掌握 Docker 环境的验证命令。

---

## 理论讲解

### 什么是 Docker？
Docker 是一种开源的应用容器引擎，让开发者可以打包他们的应用以及依赖包到一个可移植的镜像中，然后发布到任何流行的 Linux 或 Windows 操作系统的机器上，也可以实现虚拟化。

### 核心概念
- **Image (镜像)**: 静态的模板，包含运行程序所需的所有代码、运行库、环境变量。
- **Container (容器)**: 镜像的运行实例。你可以把容器看作是一个简易版的 Linux 系统。
- **Dockerfile**: 自动化构建镜像的文本脚本。
- **Docker Hub**: 存放和分发镜像的官方仓库。

### 容器 vs 虚拟机
- **虚拟机**: 完整的操作系统，启动慢，占用资源多。
- **容器**: 共享主机内核，极速启动，轻量级，性能接近原生。

---

## 实战操作：环境验证

### 1. 检查 Docker 版本
运行以下命令查看已安装的 Docker 版本信息：
```bash
docker --version
docker info
```

### 2. 运行第一个容器
我们将运行官方提供的 `hello-world` 镜像：
```bash
docker run hello-world
```
**这条命令做了什么？**
- 1. Docker 客户端连接到 Docker 守护进程。
- 2. 守护进程在本地查找 `hello-world` 镜像。
- 3. 如果本地没有，则从 Docker Hub 拉取。
- 4. 创建一个新容器并运行，输出欢迎信息。
- 5. 容器运行结束后自动退出。

---

## 常见问题排查 (Troubleshooting)

如果在执行 `docker run hello-world` 时遇到 `context deadline exceeded` 错误，通常是由于网络连接超时引起的。

### 为什么会发生？
- **网络限制**: 在某些地区，直接连接 Docker Hub (docker.io) 可能会被防火墙拦截或限速。
- **DNS 解析缓慢**: 无法快速将 `registry-1.docker.io` 解析为 IP 地址。
- **代理设置问题**: 如果你使用了代理服务器，Docker 可能尚未配置该代理。

### 解决方法
1. **检查网络**: 确保你的电脑可以访问外网。
2. **配置镜像加速器**: 在 Docker Desktop 设置中添加国内的镜像加速地址（如果还有效）。
3. **设置代理 (推荐)**: 
   - 如果你有可用的科学上网工具，需要在 Docker 设置中的 "Resources" -> "Proxies" 中配置 HTTP 和 HTTPS 代理地址（通常是 `http://127.0.0.1:端口`）。
4. **手动重试**: 有时这只是暂时的网络抖动，多次尝试可能会成功。

---

## 动手练习任务

### 任务: 验证并记录 Docker 信息
1. 执行 `docker info`。
2. 找出当前系统中有多少个镜像 (Images) 和多少个容器 (Containers)。
3. 运行 `docker images` 查看 `hello-world` 是否已下载。

---

## 结果验证

运行模块根目录下的验证脚本：
```bash
bash verify-env.sh
```
如果输出 "All checks passed!", 说明你的环境已准备就绪。
