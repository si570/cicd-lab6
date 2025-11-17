# Build stage (optional if you build jar on host; here we copy the jar only)
FROM eclipse-temurin:21-jre AS final

WORKDIR /app

# Copy the jar built by Maven (see step 4)
COPY target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
