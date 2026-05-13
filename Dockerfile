# Estaágio 1: Compilação
FROM eclipse-temurin:17-jdk-alpine AS build
WORKDIR /app
COPY src/Main.java .
RUN javac Main.java

#Estagio 2: Execução (imagem menor)
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/Main.class .
CMD ["java", "Main"]