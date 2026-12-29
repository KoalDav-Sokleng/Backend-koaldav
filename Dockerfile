FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY gradlew build.gradle ./
COPY gradle ./gradle
COPY src ./src
RUN sh ./gradlew bootJar --no-daemon

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/build/libs/*-SNAPSHOT.jar /app/koaldav.jar
USER 10001:10001
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "/app/koaldav.jar"]
