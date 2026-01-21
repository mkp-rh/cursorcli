#!/bin/bash

DEFAULT_DIR="$(pwd)/workspace"

if [ -d "$1" ]; then
    HOST_DIR=$(realpath "$1")
    shift 
else
    HOST_DIR=$(realpath "$DEFAULT_DIR")
fi

if [ ! -d $HOST_DIR ]; then
    mkdir -p $HOST_DIR 2>/dev/null
fi

if podman container exists cursorcli; then
    IS_RUNNING=$(podman container inspect -f '{{.State.Running}}' cursorcli)
    if [ "$IS_RUNNING" == "true" ]; then
        podman attach cursorcli
    else
        podman start -a -i cursorcli
    fi
else
    podman run -it --name cursorcli --user=0 -v "$HOST_DIR:/app:Z" --env-file="${HOME}/.config/cursorcli.env" localhost/cursor-cli "$@"
fi
