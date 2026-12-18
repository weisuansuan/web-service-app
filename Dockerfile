FROM ghcr.io/xtls/xray-core:latest AS core
FROM alpine:latest
RUN apk add --no-cache ca-certificates tzdata python3
COPY --from=core /usr/local/bin/xray /usr/local/bin/app-core
COPY --from=core /usr/local/share/xray /usr/local/share/app
COPY start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh
ENV XRAY_LOCATION_ASSET=/usr/local/share/app
CMD ["sh", "/usr/local/bin/start.sh"]
