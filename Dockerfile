# ===== Stage 1: Build =====
FROM eclipse-temurin:17-jdk AS build
WORKDIR /app
COPY pom.xml .
RUN apt-get update && apt-get install -y maven && rm -rf /var/lib/apt/lists/*
RUN mvn -B -q -e -DskipTests dependency:go-offline || true
COPY src ./src
RUN mvn -B -q -e package -DskipTests

# ===== Stage 2: Runtime =====
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/target/biblioteca-pessoal-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
