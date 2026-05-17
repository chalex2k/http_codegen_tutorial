# Пример сервера с oapi-codegen

Небольшой пример HTTP-сервера на Go, где `oapi-codegen` генерирует только модели из OpenAPI, а роутинг и обработчики пишутся вручную.

## Эндпоинты
- `GET /health`
- `POST /users`

## Установка зависимостей
Требуется Go 1.22+.

```bash
go mod tidy
```

## Генерация моделей из OpenAPI
```bash
go run github.com/oapi-codegen/oapi-codegen/v2/cmd/oapi-codegen@v2.7.0 -config api/oapi-codegen.yaml api/openapi.yaml
```

Сгенерированный файл:
- `internal/api/api.gen.go`

## Запуск сервера
```bash
go run ./cmd/server
```

Сервер стартует на `:8080`.

## Проверка
```bash
curl -sS http://localhost:8080/health
# {"status":"ok"}

curl -sS -X POST http://localhost:8080/users \
  -H 'Content-Type: application/json' \
  -d '{"name":"Alice"}'
# {"id":"100","name":"Alice"}
```

## То же самое через Makefile
```bash
make deps
make generate
make run
```
