#!/bin/bash

PORT=8080
NGROK_LOG="ngrok.log"

pkill -f "ngrok http" > /dev/null 2>&1

python3 main.py &
SERVER_PID=$!

ngrok http $PORT > "$NGROK_LOG" &
NGROK_PID=$!

sleep 2

NGROK_URL=$(curl -s http://127.0.0.1:4040/api/tunnels | \
  grep -o 'https://[a-zA-Z0-9\-]*\.ngrok-free\.app' | head -n 1)


wait $SERVER_PID

echo "NGROK URL: $NGROK_URL" >> "$NGROK_LOG"
echo "NGROK PID: $NGROK_PID" >> "$NGROK_LOG"

echo "Ngrok is running at: $NGROK_URL"