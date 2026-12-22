# Stage 1: Build (Компиляция и сборка артефакта)
FROM maven:3.9.6-eclipse-temurin-21-alpine AS builder

WORKDIR /build

COPY pom.xml .

RUN mvn dependency:go-offline -B

COPY src ./src

RUN mvn package -DskipTests dependency:copy-dependencies \
    -DincludeScope=runtime \
    -DoutputDirectory=/build/target/lib

# Stage 2: Runtime (Запуск приложения)
FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

COPY --from=builder /build/target/*.jar app.jar
COPY --from=builder /build/target/lib ./lib

ENTRYPOINT ["java", "-cp", "app.jar:lib/*", "com.urlshortener.Main"]