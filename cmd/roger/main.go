package main

import (
	"log/slog"

	"github.com/labstack/echo/v5"
	"github.com/labstack/echo/v5/middleware"
	"github.com/secomind/roger/internal/web"
)

func main() {
	e := echo.New()

	e.Use(middleware.Recover()) // recover panics as errors

	e.Any("/ack", web.Ack)

	if err := e.Start(":8080"); err != nil {
		slog.Error("failed to start server", "error", err)
	}
}
