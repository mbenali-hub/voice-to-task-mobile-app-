# Voice-to-Tasks Backend (Spring Boot, Microservices-ready)

Multi-module Maven project prepared for microservices.

Modules:
- services/discovery-service: Eureka Server for service discovery (port 8761)
- services/config-server: Spring Cloud Config Server (native filesystem, port 8888)
- services/api-gateway: Spring Cloud Gateway (port 8080)
- services/task-service: Sample tasks API (port 8081)
- services/auth-service: Placeholder auth API (port 8082)

Requirements:
- Java 17+
- Maven 3.9+

Build all:
```
mvn -f backend/pom.xml clean package -DskipTests
```

Run order (separate terminals):
1) Discovery Server:
```
mvn -f backend/services/discovery-service/pom.xml spring-boot:run
```
2) Config Server:
```
mvn -f backend/services/config-server/pom.xml spring-boot:run
```
3) API Gateway:
```
mvn -f backend/services/api-gateway/pom.xml spring-boot:run
```
4) Task Service:
```
mvn -f backend/services/task-service/pom.xml spring-boot:run
```
5) Auth Service (optional placeholder):
```
mvn -f backend/services/auth-service/pom.xml spring-boot:run
```

Verify:
- Discovery UI: `http://localhost:8761`
- Config Server health: `http://localhost:8888/actuator/health`
- Task service direct: `http://localhost:8081/tasks`
- Through Gateway (discovery-locator): `http://localhost:8080/task-service/tasks`

Notes:
- Discovery locator is enabled, so routes are available at `/{serviceId}/**` via Gateway.
- Services are configured to register with Eureka and optionally import config from the Config Server.
