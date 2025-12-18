FROM golang:1.25.0

WORKDIR /app

COPY go.mod go.sum ./

COPY *.go ./

COPY tracker.db ./

RUN go mod download

RUN CGO_ENABLED=1 GOOS=linux go build -o tracker

CMD [ "./tracker" ]