# ==========================================
# BƯỚC 1: Build file WAR bằng Maven (JDK 21)
# ==========================================
FROM maven:3.9.6-eclipse-temurin-21 AS builder
WORKDIR /app

# Copy pom.xml và source code vào container
COPY pom.xml .
COPY src ./src

# Tiến hành biên dịch dự án ra file .war
RUN mvn clean package -DskipTests

# ==========================================
# BƯỚC 2: Chạy ứng dụng bằng Tomcat 10
# ==========================================
FROM tomcat:10.1-jdk21-temurin

# Xóa các ứng dụng mặc định của Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy file .war vừa build ở Bước 1 vào Tomcat và đổi tên thành ROOT.war
# (ROOT.war giúp bạn truy cập trực tiếp trang web bằng URL gốc / mà không cần gõ tên project)
COPY --from=builder /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Mở cổng 8080
EXPOSE 8080

# Lệnh khởi động Tomcat
CMD ["catalina.sh", "run"]