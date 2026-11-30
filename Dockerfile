# A multi stage build docker file for go application
# Build-stage -----------------
FROM golang:1.21 as base

WORKDIR /app

COPY go.mod ./

RUN go mod download

COPY . .

RUN go build -o newapp .

# Run-stage ---------------------

FROM gcr.io/distroless/base

COPY --from=base /app/newapp .

COPY --from=base /app/static ./static

EXPOSE 8080

CMD ["./newapp"]
