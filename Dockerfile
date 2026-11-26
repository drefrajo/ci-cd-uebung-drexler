FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace

COPY pom.xml .
COPY src ./src
RUN mvn --batch-mode --no-transfer-progress -DskipTests package

FROM eclipse-temurin:17-jre
WORKDIR /app

COPY --from=build /workspace/target/ci-cd-uebung-*.jar /app/app.jar

ENTRYPOINT ["java", "-cp", "/app/app.jar", "com.example.cicd.App"]
