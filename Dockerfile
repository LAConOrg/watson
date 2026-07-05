FROM gradle:jdk-21-and-22 AS build

COPY --chown=gradle:gradle . /home/build
WORKDIR /home/build

RUN ["./gradlew",  "--no-daemon", "clean", "shadowJar"]

FROM eclipse-temurin:24-jre

RUN groupadd -r watson && useradd -r -g watson watson

COPY --from=build /home/build/build/libs/watson.jar /usr/local/share/watson.jar

VOLUME /data

USER watson
WORKDIR /usr/local/share

ENTRYPOINT ["java", "-jar", "watson.jar"]
CMD ["/config/secrets.yaml", "/config/config.yaml"]