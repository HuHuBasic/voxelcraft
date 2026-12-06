//go:build notray

package main

// 无托盘构建（notray）：用于 NAS / 服务器 / Docker 等无图形环境。
// 编译：CGO_ENABLED=0 go build -tags notray -ldflags="-s -w"

var trayNoOpen bool

func systrayAvailable() bool { return false }

func runTray(noOpen bool) { trayNoOpen = noOpen }
