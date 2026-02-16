# Getting Started

## 1. REQUIREMENTS

- mvn (spring-boot compilator)
- docker et docker compose (si build under docker)
- java 17 et postgreSQL 15 (if you build the app in your OS or local)

## 2. BEFORE BUILD

- Rename [application.exemple.properties](./src/main/resources/application.exemple.properties) and edit the content.
- Rename [.env.exemple](./.env.exemple) and edit the content.

## 3. BUILD

1. BUILD jar FILE `mvn clean package -DskipTests`
2. FIRST BUILD `docker compose -f docker/docker-compose.yml --env-file .env  up --build` (this command build or rebuild all the container).
3. AFTER FIRST BUILD (IF YOU DO NOT WANT TO REBUILD THE IMAGES)
    - STOP THE CONTAINER `docker compose -f docker/docker-compose.yml --env-file .env  down`
    - START ONLY THE CONTAINER `docker compose -f docker/docker-compose.yml --env-file .env  up -d`.

## 4. DATABASE CONFIGURATON

```bash
    # CLEAN REPOSITORY `/tmp/*.sql` IN DOCKER
    docker exec -it broiler-chicken-db bash -c "rm -f /tmp/*.sql"
    # COPY ALL FILE IN THE REPOSITORY `database`
    docker cp database/. broiler-chicken-db:/tmp/

    # EXECUTE THE IMPORTAION
    docker exec -it broiler-chicken-db bash -c '\
    echo "=== Début de l import - $(date) ===" > /tmp/import_log.txt; \
    for f in /tmp/*.sql; do \
        echo "*************************** ************Import du fichier $f ..." >> /tmp/import_log.txt; \
        psql -U broiler_chicken -d broiler_chicken_db -f $f >> /tmp/import_log.txt 2>&1; \
    done; \
    echo "=== Fin de l import - $(date) ===" >> /tmp/import_log.txt'

    # VERIFICATION OF THE LOGS
    docker exec -it broiler-chicken-db cat /tmp/import_log.txt

```

## 5. [TEST](http://localhost:8080/teste)
