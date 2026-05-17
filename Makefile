.PHONY: deps generate run build

deps:
	go mod tidy

generate:
	go run github.com/oapi-codegen/oapi-codegen/v2/cmd/oapi-codegen@v2.7.0 -config api/oapi-codegen.yaml api/openapi.yaml

run:
	go run ./cmd/server

build:
	go build ./...
