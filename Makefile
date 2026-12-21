.PHONY: start stop populate

start:
	go build -o prolog cmd/server/main.go 
	./prolog &

stop:
	pkill -x prolog
	
populate:
	./scripts/send-requests.sh $(N)