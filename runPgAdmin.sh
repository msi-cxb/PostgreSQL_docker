#!/bin/sh

docker run \
    --name pgadmin \
    --rm \
    -i \
    -p 8080:80 \
    -e "PGADMIN_DEFAULT_EMAIL=bucweat@rushpost.com" \
    -e "PGADMIN_DEFAULT_PASSWORD=charlie" \
    -d \
    -t dpage/pgadmin4:9.5.0
