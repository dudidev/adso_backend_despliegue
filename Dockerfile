# ---- Etapa 1: Construcción ----
FROM eclipse-temurin:17-jdk AS build

# Set working directory
WORKDIR /app

# Copiamos el archivo de configuración y el código
COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .
COPY src src

# Damos permisos al wrapper
RUN chmod +x mvnw

# Construimos el jar
RUN ./mvnw -DskipTests clean package


# ---- Etapa 2: Ejecución ----
FROM eclipse-temurin:17-jre

# Directorio de trabajo
WORKDIR /app

# Copiamos el jar generado en la etapa anterior
COPY --from=build /app/target/*.jar app.jar

# Exponemos el puerto configurado
EXPOSE 3005

# Ejecutamos el proyecto
ENTRYPOINT ["java", "-jar", "app.jar"]
