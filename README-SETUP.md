# AttendancePortal

This project is a Maven-based Java web application (JSP + Servlets).

## Project Structure

```
AttendancePortal/
├─ pom.xml
├─ src/main/java/com/attendance/
│  ├─ model/
│  │  ├─ User.java
│  │  └─ AttendanceRecord.java
│  ├─ dao/
│  │  ├─ DBUtil.java
│  │  ├─ AdminDAO.java
│  │  └─ AttendanceDAO.java
│  └─ servlet/
│     ├─ AdminLoginServlet.java
│     ├─ AdminDashboardServlet.java
│     ├─ GenerateCodeServlet.java
│     ├─ MarkAttendanceServlet.java
│     └─ ViewAttendanceServlet.java
├─ src/main/webapp/
│  ├─ WEB-INF/
│  │  └─ web.xml
│  ├─ index.jsp
│  ├─ admin-login.jsp
│  ├─ admin-dashboard.jsp
│  ├─ generate-code.jsp
│  ├─ mark-attendance.jsp
│  └─ view-attendance.jsp
└─ README-SETUP.md
```

Note: You may also see `src/main/webapp/META-INF/context.xml` (for datasource) and an extra `index.html` created earlier. These are optional; `index.jsp` is the main entry page.

## Prerequisites
- JDK 8+ (preferably 11 or 17)
- Maven 3.6+
- MySQL 8.x
- A servlet container (Tomcat 9/10)

## Build
```bash
mvn clean package
```
This produces `target/AttendancePortal-1.0-SNAPSHOT.war`.

## Run (Tomcat)
- Copy the WAR to Tomcat's `webapps/` folder or deploy via Tomcat Manager.
- Alternatively, in IDEs like NetBeans/IntelliJ, add a Tomcat run configuration and deploy the exploded war.

## Database Configuration
- Update DB connection settings in `src/main/webapp/META-INF/context.xml` and/or `com.attendance.dao.DBUtil` to match your MySQL instance.
- Ensure required tables exist (users/admins, attendance records). If you have SQL scripts, place them under a `db/` folder (optional).

## Login
- Use `AdminDAO`/`CreateAdmin` utilities to seed an initial admin user if needed, then login via `admin-login.jsp`.

## Notes
- `WEB-INF/web.xml` defines servlet mappings. Ensure paths in JSPs and servlets align.
- Keep third-party jars managed via Maven dependencies in `pom.xml` (avoid manual `WEB-INF/lib` additions unless necessary).
