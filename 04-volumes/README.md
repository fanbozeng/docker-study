# 模块 04: 数据持久化：数据卷 (Volumes) 与 绑定挂载 (Bind Mounts)

## 学习目标
1. 理解容器数据的生命周期。
2. 掌握 Docker 数据卷 (Volumes) 的管理与挂载。
3. 掌握 绑定挂载 (Bind Mounts) 的使用场景与区别。

---

## 理论讲解

### 为什么需要持久化？
容器的文件系统是临时的。当容器被删除时，容器内产生的所有数据也会随之消失。

### 数据持久化的两种方式
- **Volumes (数据卷)**: 由 Docker 管理。存储在 Docker 专用的存储区域 (Linux 上的 `/var/lib/docker/volumes/`)。
- **Bind Mounts (绑定挂载)**: 将主机的任意目录或文件挂载到容器中。

### 核心命令
- **创建卷**: `docker volume create my-vol`
- **查看卷**: `docker volume ls`
- **查看详细信息**: `docker volume inspect my-vol`
- **删除卷**: `docker volume rm my-vol`

---

## 实战操作演示

### 1. 使用命名卷 (Named Volumes)
我们将启动一个 MySQL 容器，并使用卷来保存数据库数据：
```bash
docker run -d \
  --name my-mysql \
  -e MYSQL_ROOT_PASSWORD=password \
  -v my-db-data:/var/lib/mysql \
  mysql:8.0
```
**说明**: `-v my-db-data:/var/lib/mysql` 将名为 `my-db-data` 的卷挂载到容器的数据库目录。

### 2. 使用绑定挂载 (Bind Mounts)
将当前目录下的 `html` 文件夹挂载到 Nginx 容器：
```bash
mkdir html
echo "<h1>Hello from Bind Mount</h1>" > html/index.html

docker run -d \
  --name nginx-bind \
  -p 8081:80 \
  -v $(pwd)/html:/usr/share/nginx/html \
  nginx
```
访问 `http://localhost:8081` 即可看到挂载的文件内容。

---

## 动手练习任务

### 任务: 验证卷的持久性
1. 运行 `my-mysql` 容器 (如上所示)。
2. 使用 `docker exec -it my-mysql mysql -uroot -ppassword` 进入数据库，创建一个名为 `test_db` 的数据库。
3. 停止并删除 `my-mysql` 容器。
4. 重新运行一个新的 `my-mysql` 容器，但使用同一个卷 `my-db-data`。
5. 验证 `test_db` 是否依然存在。

---

## 结果验证

运行模块根目录下的验证脚本：
```bash
bash verify-module-04.sh
```
如果输出 "Module 04 verification successful!", 说明你已掌握数据持久化。
