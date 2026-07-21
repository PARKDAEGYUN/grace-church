FROM eclipse-temurin:17-jdk-alpine AS build
WORKDIR /app
COPY gradlew .
COPY gradle gradle
COPY build.gradle.kts settings.gradle.kts ./
COPY src src
RUN chmod +x gradlew && ./gradlew bootJar -x test --no-daemon

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
RUN addgroup -S spring && adduser -S spring -G spring \
    && mkdir -p /app/uploads/posts \
    && chown -R spring:spring /app/uploads
USER spring:spring
COPY --from=build /app/build/libs/*.jar app.jar
ENV SPRING_PROFILES_ACTIVE=cloud
ENV PORT=8080
EXPOSE 8080
# JDBC_* 또는 SPRING_DATASOURCE_* 환경변수를 JVM에 명시 전달 (미설정 시 치환 실패 방지)
ENTRYPOINT ["sh", "-c", "DS_URL=\"${JDBC_URL:-$SPRING_DATASOURCE_URL}\"; DS_USER=\"${JDBC_USER:-$SPRING_DATASOURCE_USERNAME}\"; DS_PASS=\"${JDBC_PASSWORD:-$SPRING_DATASOURCE_PASSWORD}\"; exec java -Dserver.port=${PORT:-8080} -Dspring.profiles.active=${SPRING_PROFILES_ACTIVE:-cloud} ${DS_URL:+-Dspring.datasource.url=$DS_URL} ${DS_USER:+-Dspring.datasource.username=$DS_USER} ${DS_PASS:+-Dspring.datasource.password=$DS_PASS} -jar app.jar"]
