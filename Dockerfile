FROM alpine:latest

RUN apk add --no-cache curl unzip ca-certificates

RUN ARCH=$(uname -m) && \
    if [ "$ARCH" = "aarch64" ]; then FILE="Xray-linux-arm64-v8a.zip"; else FILE="Xray-linux-64.zip"; fi && \
    curl -fsSL -o /tmp/xray.zip "https://github.com/XTLS/Xray-core/releases/latest/download/${FILE}" && \
    unzip /tmp/xray.zip -d /usr/local/bin/ && \
    rm /tmp/xray.zip && \
    chmod +x /usr/local/bin/xray

COPY config.template.json /etc/xray/config.template.json
COPY start.sh /start.sh
RUN sed -i 's/\r$//' /start.sh && chmod +x /start.sh

CMD ["/start.sh"]
