#!/usr/bin/env bash
# VoxelCraft 服务器 · 飞牛OS / NAS 一键安装（systemd 常驻，纯静态零依赖）
# 用法：sudo bash install-fnos.sh [端口]
set -e

PORT="${1:-8080}"
DIR=/opt/voxelcraft
SVC=voxelcraft

if [ "$(id -u)" != "0" ]; then
  echo "请用 root 运行：sudo bash $0 $PORT"
  exit 1
fi

echo "==> 安装目录 $DIR"
mkdir -p "$DIR/data"
cp -f voxelcraft-server-static "$DIR/voxelcraft-server"
chmod +x "$DIR/voxelcraft-server"

echo "==> 写入 systemd 服务"
cat > /etc/systemd/system/$SVC.service <<EOF
[Unit]
Description=VoxelCraft Game Server
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
WorkingDirectory=$DIR
ExecStart=$DIR/voxelcraft-server --port $PORT --datadir $DIR/data --cli
Restart=always
RestartSec=5
Environment=TZ=Asia/Shanghai

[Install]
WantedBy=multi-user.target
EOF

echo "==> 启动服务"
systemctl daemon-reload
systemctl enable --now $SVC

sleep 2
IP=$(hostname -I 2>/dev/null | awk '{print $1}')
echo
echo "==============================================="
echo " 安装完成！"
echo " 本机控制台 : http://$IP:$PORT/dashboard"
echo " 游戏服务器 : ws://$IP:$PORT"
echo " 数据目录   : $DIR/data  （账号/存档都在这里）"
echo
echo " 常用命令："
echo "   systemctl status $SVC     查看状态"
echo "   systemctl restart $SVC    重启"
echo "   journalctl -u $SVC -f     实时日志"
echo "==============================================="
echo " 外网联机：控制台 →「公网穿透」点『开启隧道』，"
echo " 得到 wss://xxx.trycloudflare.com 发给朋友即可。"
