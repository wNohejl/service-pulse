FROM golang:1.23-alpine AS build
WORKDIR /src
COPY go.mod ./
COPY cmd/ cmd/
COPY internal/ internal/
RUN CGO_ENABLED=0 go build -trimpath -o /pulse ./cmd/pulse

FROM alpine:3.20
COPY --from=build /pulse /usr/local/bin/pulse
EXPOSE 8080
USER nobody
ENTRYPOINT ["pulse"]
CMD ["serve", "-addr", ":8080"]
