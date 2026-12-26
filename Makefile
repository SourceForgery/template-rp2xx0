TARGET ?= pico
VERSION ?= dev
REVISION := $(shell git rev-parse --short=7 HEAD)
.PHONY: build flash test lint check clean version
build:
	mkdir -p build
	tinygo build -target=$(TARGET) -ldflags="-X main.version=$(VERSION) -X main.revision=$(REVISION)" -o build/firmware-$(TARGET).uf2 .
flash:
	tinygo flash -target=$(TARGET) -ldflags="-X main.version=$(VERSION) -X main.revision=$(REVISION)" .
test:
	go test ./...
lint:
	test -z "$$(gofmt -l .)"
	go vet ./...
check: lint test build
clean:
	rm -rf build
version:
	@echo $(REVISION)
