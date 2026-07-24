package web

import (
	"net/http"

	"github.com/labstack/echo/v5"
)

func Ack(c *echo.Context) error {
	return c.NoContent(http.StatusOK)
}
