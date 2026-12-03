FROM golang:1.21-alpine AS builder

WORKDIR /src 
COPY go.mod ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-w -s" -o /bin/hello-api .

FROM scratch

COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/
COPY --from=builder /bin/hello-api /hello-api
USER 65532:65532

EXPOSE 8080

ENTRYPOINT [ "/hello-api" ]
