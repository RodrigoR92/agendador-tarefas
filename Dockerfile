FROM gradle:9.8.1-jdk21-alpine AS build
WORKDIR /app
COPY . .
WORKDIR /app/agendador-tarefas
RUN gradle build --no-daemon

FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

COPY --from=build /app/agendador-tarefas/build/libs/*.jar /app/agendador-tarefas.jar

EXPOSE 8081

CMD ["java", "-jar", "/app/agendador-tarefas.jar"]
