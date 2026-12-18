FROM golang:1.19.4-alpine3.17@sha256:86d32cc0dfc04757fd8aeebb86308e6d1e3de60c73cb59e0f99c7b2ef77416b6 AS builder

WORKDIR /app

COPY go.mod /app
COPY go.sum /app

RUN go mod download

COPY main.go /app

RUN CGO_ENABLED=0 go build -o /app/ksc-employee-mock

FROM alpine:3.17@sha256:8fc3dacfb6d69da8d44e42390de777e48577085db99aa4e4af35f483eb08b989

WORKDIR /app
COPY --from=builder /app/ksc-employee-mock /app/ksc-employee-mock

EXPOSE 8080
ENTRYPOINT [ "/app/ksc-employee-mock" ]