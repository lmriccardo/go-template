APP_NAME=app

.PHONY: build run test lint clean

build:
	go build -o bin/$(APP_NAME) ./cmd/app

run:
	go run ./cmd/app

test:
	go test ./... -v

lint:
	golangci-lint run ./...

clean:
	rm -rf bin

help:
	@echo "Available targets:"
	@echo "  build       - Build the application"
	@echo "  run	     - Build and run the application"
	@echo "  test        - Run tests"
	@echo "  lint        - Run linter"
	@echo "  clean       - Remove binaries"