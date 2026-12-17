# Quizora Exam Portal

Quizora is the Part 2 edition of the Online Examination System mini project. It uses Java 17, Java Servlets/JSP, JDBC, MySQL, and Tomcat 9.0. The refreshed frontend adds a teal and slate theme, a light-first appearance with a dark mode toggle, updated typography, and refined cards and navigation.

## Features

- Separate student and administrator sign in
- Student registration and secure password storage
- Timed multiple choice exams with automatic scoring
- Answer review and saved result history
- Admin exam and question management
- Student attempt and results overview

## Requirements

- JDK 17 or newer
- Maven 3.8 or newer
- MySQL 8 or newer
- Tomcat 9.0 (Java Servlet 4.0)

## Local setup

1. Create the Part 2 database and tables:
   ```sql
   CREATE DATABASE IF NOT EXISTS online_exam_part2 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   USE online_exam_part2;
   ```
   Run `sql/schema.sql` after selecting the database.
2. Set `EXAM_DB_URL`, `EXAM_DB_USER`, and `EXAM_DB_PASSWORD` if your database credentials differ from the defaults. The default URL uses `online_exam_part2`.
3. Set `EXAM_ADMIN_PASSWORD` to a strong password. `EXAM_ADMIN_USERNAME` defaults to `admin`; the admin account is initialized on startup.
4. Build with `mvn clean package`, then deploy `target/quizora-exam-portal.war` to Tomcat 9.0.
5. Open `http://localhost:8080/quizora-exam-portal/`. Students can register from the sign in screen; admins can use the Admin sign in link.

### Windows local runner

Copy `.env.example` to `.env`, then set `TOMCAT_HOME`, `MAVEN_HOME`, `JAVA_HOME`, your database settings, and a strong admin password. Run `./run-local.ps1` from PowerShell. The script builds and deploys Quizora to Tomcat.

## Deployment

The included Dockerfile builds the WAR and runs it with Tomcat. For a hosted deployment, provide `EXAM_DB_URL`, `EXAM_DB_USER`, `EXAM_DB_PASSWORD`, and `EXAM_ADMIN_PASSWORD` through the hosting platform's environment settings, and import `sql/schema.sql` into the selected MySQL database first. Keep actual credentials in environment settings or a local `.env`; do not commit them.

## Project structure

```text
src/main/java/com/example/exam/   Servlets, DAO, models, filters, utilities
src/main/webapp/                  JSP views, frontend assets, Bootstrap styling
sql/schema.sql                    MySQL tables and constraints
```
