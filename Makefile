BIN := bin/go-yt-dlp
VERSION ?= 1.1.0
PKG := ./package.sh

.PHONY: build run tidy vet test clean deb appimage package

build:
	go build -trimpath -o $(BIN) .

run: build
	./$(BIN)

tidy:
	go mod tidy

vet:
	go vet ./...

test:
	go test ./...

deb:
	VERSION=$(VERSION) $(PKG) deb

appimage:
	VERSION=$(VERSION) $(PKG) appimage

package:
	VERSION=$(VERSION) $(PKG) all

clean:
	rm -rf bin dist
