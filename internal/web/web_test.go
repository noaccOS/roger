package web_test

import (
	"net/http"
	"testing"

	"github.com/labstack/echo/v5"
	"github.com/labstack/echo/v5/echotest"
	"github.com/secomind/roger/internal/web"
	"github.com/stretchr/testify/assert"
)

func TestAckRequest(t *testing.T) {
	c, rec := echotest.ContextConfig{
		Headers: map[string][]string{
			echo.HeaderContentType: {echo.MIMEApplicationJSON},
		},
		JSONBody: []byte(""),
	}.ToContextRecorder(t)

	err := web.Ack(c)

	assert.Equal(t, nil, err)
	assert.Equal(t, http.StatusOK, rec.Code)
	assert.Equal(t, "", rec.Body.String())
}
