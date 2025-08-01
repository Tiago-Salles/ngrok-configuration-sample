FROM python:3.12-slim

RUN apt-get update && apt-get install -y curl unzip && \
    curl -s https://ngrok-agent.s3.amazonaws.com/ngrok.asc | tee /etc/apt/trusted.gpg.d/ngrok.asc >/dev/null && \
    echo "deb https://ngrok-agent.s3.amazonaws.com buster main" | tee /etc/apt/sources.list.d/ngrok.list && \
    apt-get update && apt-get install ngrok -y && \
    apt-get clean

WORKDIR /app

COPY app/ .

RUN chmod +x start-ngrok.sh

EXPOSE 8080

CMD ["./start-ngrok.sh"]