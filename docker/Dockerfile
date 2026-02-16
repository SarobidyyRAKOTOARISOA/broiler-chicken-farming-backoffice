
FROM eclipse-temurin:17-jdk-alpine

WORKDIR /app

# Modifier le nom du jar builder par broiler-chicken.jar, puis copier
COPY target/*.jar broiler-chicken.jar

EXPOSE 8080
ENTRYPOINT ["java","-jar","broiler-chicken.jar"]