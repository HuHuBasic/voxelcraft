package main

import (
	"os/exec"
	"runtime"
)

// dashboardURL 返回本机控制台地址。
func dashboardURL() string {
	return "http://localhost:" + itoa(gs.port) + "/dashboard"
}

// openBrowser 用系统默认浏览器打开 URL（无需第三方依赖）
func openBrowser(url string) {
	var cmd string
	var args []string
	switch runtime.GOOS {
	case "windows":
		cmd = "rundll32"
		args = []string{"url.dll,FileProtocolHandler", url}
	case "darwin":
		cmd = "open"
		args = []string{url}
	default:
		cmd = "xdg-open"
		args = []string{url}
	}
	_ = exec.Command(cmd, args...).Start()
}

// openFile 用系统默认程序打开文件/文件夹
func openFile(path string) {
	var cmd string
	var args []string
	switch runtime.GOOS {
	case "windows":
		cmd = "rundll32"
		args = []string{"url.dll,FileProtocolHandler", path}
	case "darwin":
		cmd = "open"
		args = []string{path}
	default:
		cmd = "xdg-open"
		args = []string{path}
	}
	_ = exec.Command(cmd, args...).Start()
}
