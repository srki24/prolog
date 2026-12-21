.PHONY: start stop populate compile

start:
	go build -o prolog cmd/server/main.go 
	./prolog &

stop:
	pkill -x prolog
	
populate:
	./scripts/send-requests.sh $(N)

compile:
	protoc api/v1/*.proto \
		--go_out=. \
		--go_opt=paths=source_relative \
		--proto_path=.