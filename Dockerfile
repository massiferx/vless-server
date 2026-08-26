FROM alpine:latest

RUN apk add --no-cache curl unzip
RUN LATEST_VERSION=$(curl -s https://api.github.com/repos/XTLS/Xray-core/releases/latest | grep "tag_name" | cut -d '"' -f 4) && \
    curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/${LATEST_VERSION}/Xray-linux-64.zip && \
    unzip /tmp/xray.zip -d /usr/local/bin/ && \
    rm /tmp/xray.zip

COPY config.json /etc/xray/config.json

EXPOSE 10000
CMD ["/usr/local/bin/xray", "-config", "/etc/xray/config.json"]
