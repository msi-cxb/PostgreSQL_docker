# PostgreSQL with Docker Setup

[toc]

Now working with psql command on windows command line

```
C:\Users\charlie>psql -h charlies-MacBook-Pro.local -d postgres -U postgres -p 5432 -c "SELECT current_database(),current_user;"

Password for user postgres:

 current_database | current_user
------------------+--------------
 postgres         | postgres
(1 row)
```





## Fix For Connectivity Issue

edit pg_hba.conf

```
vim /var/lib/postgresql/data/pg_hba.conf
```

add the following

```
host all all 0.0.0.0/0 md5
```

set a password for user postgres

```
sudo -u postgres psql postgres
\password postgres
```

restart the database server

```
sudo /etc/init.d/postgresql restart
systemctl restart postgresql
```


Getting the following error now

```
ExecuteQuery OdbcException: ODBC_DuckDB->SingleExecuteStmt
INTERNAL Error: Type not supported for GetCatalogSet
This error signals an assertion failure within DuckDB. This usually occurs due to unexpected conditions or errors in the program's logic.
For more information, see https://duckdb.org/docs/stable/dev/internal_errors    (source: DuckDB)
```

According to this [issue](https://github.com/duckdb/duckdb-postgres/issues/315) it is fixed but I can't build the extension in windows and not sure how to get updated version of extension.

## References

* [docs/postgres/README.md at master · docker-library/docs](https://github.com/docker-library/docs/blob/master/postgres/README.md)
* [How to Use the Postgres Docker Official Image | Docker](https://www.docker.com/blog/how-to-use-the-postgres-docker-official-image/)
* [postgres - Official Image | Docker Hub](https://hub.docker.com/_/postgres)
  * includes pg_hba.conf config info

* [PostgreSQL in Docker: A Step-by-Step Guide for Beginners | DataCamp](https://www.datacamp.com/tutorial/postgresql-docker)
  * Explains how to mount external pg_hba.conf file which connectivity fix changes

* [PostgreSQL Tutorial](https://neon.com/postgresql/tutorial)
  * includes [PostgreSQL C#](https://neon.com/postgresql/postgresql-csharp) and [Linux Setup](https://neon.com/postgresql/postgresql-getting-started/install-postgresql-linux)

* [PostgreSQL: Documentation: 14: 21.1. The pg\_hba.conf File](https://www.postgresql.org/docs/14/auth-pg-hba-conf.html)

* [Setting up PostgreSQL Server in Docker Container on Ubuntu: A Step-by-Step Guide](https://medium.com/@maheshshelke/setting-up-postgresql-server-in-docker-container-on-ubuntu-a-step-by-step-guide-f21f8973d6d7)
  * includes pg_hba.conf config info 