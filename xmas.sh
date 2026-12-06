#!/bin/bash
docker run \
    --volume gopkg:/go/pkg/mod \
    --volume gobuild:/root/.cache/go-build \
    --volume dotnet:/.dotnet \
    --rm -it $(docker build -q .)
