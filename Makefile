
up:
	python3 main.py
	
	echo "Server is running!"

post:
	@curl -X POST $(URL) \
	-H "Content-Type: application/json" \
	-d '{"message": "Curl post received!"}'

start:
	. ./start-ngrok.sh

kill:
	@rm ngrok.log
	@kill $(PID)
	@echo "Ngrok killed!"