FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace

COPY pom.xml .
COPY src ./src
RUN mvn --batch-mode --no-transfer-progress -DskipTests package

FROM eclipse-temurin:17-jre AS app
WORKDIR /app

COPY --from=build /workspace/target/ci-cd-uebung-*.jar /app/app.jar

ENTRYPOINT ["java", "-cp", "/app/app.jar", "com.example.cicd.App"]

FROM app AS ue04
# Scanner fixture only. The application does not load this JAR.
ADD --checksum=sha256:d0ec8014ebbb0749f471803122b21796afddf2e98e194e4374622e5fbaf69f49 \
    https://repo.maven.apache.org/maven2/org/apache/commons/commons-compress/1.25.0/commons-compress-1.25.0.jar \
    /app/fixtures/commons-compress-1.25.0.jar

FROM app AS runtime
