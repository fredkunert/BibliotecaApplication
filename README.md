# Biblioteca Pessoal

API Spring Boot (H2) + Docker + CI/CD (GitHub Actions).

## Rodar local
```bash
mvn spring-boot:run
# ou
mvn package && java -jar target/biblioteca-pessoal-0.0.1-SNAPSHOT.jar
```

H2 console: http://localhost:8080/h2-console

## Docker
```bash
docker build -t biblioteca-pessoal:local .
docker run --rm -p 8080:8080 biblioteca-pessoal:local
```

## CI/CD
Workflow em `.github/workflows/ci-biblioteca.yml`.
Crie os ambientes `development` e `production` em **Settings > Environments**,
configurando `production` com **Required reviewers**.
