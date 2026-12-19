#!/usr/bin/env bash
# Roda o Maven num container, para quem não tem JDK 21 instalado. Basta Docker.
#
#   scripts/mvn.sh verify                 # build e testes de todos os módulos
#   scripts/mvn.sh -pl catalog-service -am verify
#
# - O repositório local do Maven fica no volume "microcommerce-java-m2": as dependências baixam uma vez.
# - O socket do Docker é montado para o Testcontainers subir PostgreSQL e RabbitMQ nos testes. Os
#   containers dos testes nascem no host, então o Testcontainers os alcança por host.docker.internal.
# - Com JDK 21 instalado, ./mvnw faz o mesmo sem container.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IMAGE="${MAVEN_IMAGE:-maven:3.9-eclipse-temurin-21}"

exec docker run --rm \
  -v "$ROOT":/workspace \
  -v microcommerce-java-m2:/root/.m2 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  --add-host=host.docker.internal:host-gateway \
  -e TESTCONTAINERS_HOST_OVERRIDE=host.docker.internal \
  -w /workspace \
  "$IMAGE" mvn -B "$@"
