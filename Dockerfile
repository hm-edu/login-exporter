FROM golang:1.27.5@sha256:3e9fdd830830e9c6005d172aefd8a14aa1fd193c9975c6cb244b7810173f6d1a 
WORKDIR /app
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o exporter .
FROM chromedp/headless-shell@sha256:4e0b5aa7371da0f37d5aec4287254ee074753ad220a25206332a11459ae2e0b0
COPY --from=0 /app/exporter /app/exporter
ENTRYPOINT ["/app/exporter"]