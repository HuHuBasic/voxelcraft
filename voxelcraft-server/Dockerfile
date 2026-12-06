# syntax=docker/dockerfile:1
# VoxelCraft 服务器 · NAS/飞牛OS 镜像（纯静态二进制，零依赖）
FROM debian:12-slim
LABEL org.opencontainers.image.title="VoxelCraft Server"
LABEL org.opencontainers.image.description="体素世界服务器（账号 + 无限地图 + 隧道）"

WORKDIR /app
# 只保留 curl（cloudflared 隧道下载需要），其余全部零依赖
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

COPY voxelcraft-server-static /app/voxelcraft-server
RUN chmod +x /app/voxelcraft-server

# 数据目录：账号、存档、日志、服务器列表都在这里，挂载出去即可
VOLUME ["/data"]
ENV TZ=Asia/Shanghai

EXPOSE 8080 25565
# 8080 = 游戏 WS + HTTP API + 网页控制台（同一端口）
CMD ["/app/voxelcraft-server", "--port", "8080", "--datadir", "/data", "--cli"]
