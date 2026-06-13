# COPY target/*.jar broiler-chicken.jar

FROM tomcat:10.1

# Supprime les apps par défaut
RUN rm -rf /usr/local/tomcat/webapps/*

ARG WEB_NAME
ARG WEB_CONTAINER_PORT

# Copie ton WAR dans Tomcat
COPY target/chick.mg-0.0.1-SNAPSHOT.war \
    /usr/local/tomcat/webapps/${WEB_NAME}.war

EXPOSE ${WEB_CONTAINER_PORT}

# Lancer Tomcat
CMD ["catalina.sh", "run"]