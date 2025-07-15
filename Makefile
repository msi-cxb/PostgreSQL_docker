clean:
	docker container rm -f my-postgres
	docker container rm -f postgres:17.5
	docker container rm -f dpage/pgadmin:9.5.0

db-clean:
	rm -rf ./data/*.*
	rm -rf ./data/*
	rm -rf ./data/.*

clobber: clean
	docker image prune -a --force
	docker system prune --volumes --force

container:
	docker pull postgres:17.5
	docker pull dpage/pgadmin4:9.5.0

build:
	docker build -t my-postgres .

start: 
# 	docker container rm --force postgres:17.5
	./runPostgreSQL.sh
# 	docker container rm --force dpage//pgadmin4:9.5.0
	./runPgAdmin.sh

restart:
	docker restart my-postgres

stop:
	docker stop my-postgres
	docker stop pgadmin4

connect:
	docker exec -it my-postgres /bin/bash

psql:
	docker exec -it my-postgres psql -U postgres -d postgres -c "SELECT current_database(),current_user;"
	psql -h localhost -d postgres -U postgres -p 5432 -c "SELECT current_database(),current_user;"
	
all: clean container build start
