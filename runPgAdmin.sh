#!/bin/sh

docker run \
    -itd \
    -p 8080:80 \
    -e "PGADMIN_DEFAULT_EMAIL=bucweat@rushpost.com" \
    -e "PGADMIN_DEFAULT_PASSWORD=charlie" \
    --name pgadmin \
    -d dpage/pgadmin4:9.5.0
