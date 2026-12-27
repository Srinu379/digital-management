FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml ./
COPY src ./src
RUN mvn -B clean package
FROM tomcat:10.1-jdk17-temurin-noble
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/Medical-KLH.war /usr/local/tomcat/webapps/ROOT.war
ENV CATALINA_OPTS="-Xms64m -Xmx224m -XX:MaxMetaspaceSize=128m -XX:MaxDirectMemorySize=32m -XX:+ExitOnOutOfMemoryError -Djava.awt.headless=true"
EXPOSE 8080
CMD ["catalina.sh","run"]
