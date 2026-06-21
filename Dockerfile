FROM ubuntu:22.04

RUN apt-get update && apt-get install -y curl unzip && \
    curl -L https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip -o xray.zip && \
    unzip xray.zip -d /xray && \
    chmod +x /xray/xray

COPY config.json /xray/config.json

EXPOSE 443

CMD ["/xray/xray", "run", "-c", "/xray/config.json"]
