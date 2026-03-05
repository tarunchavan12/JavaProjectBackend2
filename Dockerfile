#Use Java 17 base image (matches Spring Boot 3)

# -------- Build stage --------
FROM eclipse-temurin:17-jdk-alpine AS builder
WORKDIR /build

# Copy project files
COPY . .

# Build the application
RUN ./mvnw clean package -DskipTests

# -------- Runtime stage --------
FROM eclipse-temurin:17-jre-alpine

# Create non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

# Copy only the jar from builder
COPY --from=builder /build/target/*jar app.jar

RUN chown -R appuser:appgroup /app
USER appuser

EXPOSE 8081

ENTRYPOINT ["java","-jar","app.jar"]
