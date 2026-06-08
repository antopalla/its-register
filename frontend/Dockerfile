FROM ghcr.io/cirruslabs/flutter:stable AS builder
WORKDIR /app

COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get

ARG API_BASE_URL=http://localhost:8080
ARG WS_URL=ws://localhost:8080/ws

COPY . .
RUN flutter build web \
    --dart-define=API_BASE_URL=$API_BASE_URL \
    --dart-define=WS_URL=$WS_URL \
    --release

FROM nginx:alpine
COPY --from=builder /app/build/web /usr/share/nginx/html
EXPOSE 80
