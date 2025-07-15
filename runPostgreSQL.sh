#!/bin/sh

POSTGRESQL_ROOT_PATH=`pwd`
POSTGRESQL_DATA_PATH="$POSTGRESQL_ROOT_PATH"/data
mkdir -p "$POSTGRESQL_DATA_PATH"
chmod u+x "$POSTGRESQL_DATA_PATH"

docker run \
    --name my-postgres \
    --rm \
    -i \
    -e POSTGRES_USER=postgres \
    -e POSTGRES_PASSWORD=postgres \
    -e POSTGRES_DB=postgres \
    --publish 5432:5432 \
    -v "$POSTGRESQL_DATA_PATH":/var/lib/postgresql/data \
    -v "$POSTGRESQL_ROOT_PATH"/my-postgres.conf:/etc/postgresql/postgresql.conf \
    -d \
    -t my-postgres
