package main

import (
	_ "embed"
	"net/http"
)

//go:embed web/play.html
var playHTML []byte

// servePlay 提供浏览器直接游玩的单机版 H5 页面（内网/直连速度最快）
func (s *GameServer) servePlay(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "text/html; charset=utf-8")
	w.Header().Set("Cache-Control", "max-age=300")
	_, _ = w.Write(playHTML)
}
