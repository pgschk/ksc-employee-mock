FROM golang:1.21.5-alpine3.17@sha256:92cb87af996ec6befc85f0aec27e12ead2fab396695fa8a7abff79e021e58195 AS builder

WORKDIR /app

COPY go.mod /app
COPY go.sum /app

RUN go mod download

COPY main.go /app

RUN CGO_ENABLED=0 go build -o /app/ksc-employee-mock

FROM alpine:3.24@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf

WORKDIR /app
COPY --from=builder /app/ksc-employee-mock /app/ksc-employee-mock

EXPOSE 8080
ENTRYPOINT [ "/app/ksc-employee-mock" ]