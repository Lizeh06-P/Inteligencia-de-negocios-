
# PGADMIN Y POSTGRES

## Docker Hun images 

[postgres](https://hub.docker.com/ _/postgre)

[pgmin] (https://hub docker.com)

1. Crear un volumne para almacenar la informacion de la base de datos 

`docker volume create postgres-db3`

2. Crear el contenedor de postgres 

`docker container run `
--name postgres-dbbi`
-d`
-e POSTGRES_PASSWORD=123456 `
-p 5434:5432 `
-v postgres-db3:/var/lib/postgresql/data `
postgres:15.1

docker container run -d --name postgres-dbbi -e POSTGRES_PASSWORD=123456 -p 5434:5432 -v postgres-db3:/var/lib/postgresql/data postgres:15.1

3. Crear el contenedor  de pgAdmin

docker container run`
--name pgadmin2`
-e PGADMIN_DEFAULT_PASSWORD=123456`
-e PGADMIN_DEFAULT_EMAIL=liz@google.com`
-dp 8089:8080`
 dpage/pgadmin4:6.17

docker container run --name pgadmin2 -e PGADMIN_DEFAULT_PASSWORD=123456 -e PGADMIN_DEFAULT_EMAIL=liz@google.com -p 8089:80 -d dpage/pgadmin4:6.17


eliminar docker container rm -f pgadmin2


4. crear red 


eliminar una red 
docker network rm  nombre 


`docker network create postgres-net `


5. vamos a conectar  ambos contenedores  a la red 

`docker  network connect nombrecontenedor`

"Mipassword123!"

