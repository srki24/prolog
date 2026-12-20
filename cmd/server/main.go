package main

import (
	"log"

	"github.com/srki24/prolog/internal/server"
)

func main() {
	srv := server.NewHttpServer(":8080")
	log.Fatal(srv.ListenAndServe())
}
