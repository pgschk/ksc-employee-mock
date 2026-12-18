FROM golang:1.21.5-alpine3.17@sha256:92cb87af996ec6befc85f0aec27e12ead2fab396695fa8a7abff79e021e58195 AS builder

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