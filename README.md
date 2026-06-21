# Xtreme Fitness Gym Management System

A web-based gym management application built in 2016 using JSP and Oracle Database.

## Features

- Admin login with session management
- Member registration (name, address, mobile, joining date, gym plan)
- Gym plan options: 1 Month, 3 Months, 6 Months, 1 Year
- View and manage registration records
- Member due date alerts
- Account management (add/delete admin accounts, change password)
- Revenue/money calculation reports
- Search members by name
- Custom 404 error page

## Tech Stack

- **Frontend:** HTML, CSS, Bootstrap 3, jQuery, Font Awesome
- **Backend:** JSP (JavaServer Pages)
- **Database:** Oracle XE (`jdbc:oracle:thin` driver, port 1521)
- **Server:** Apache Tomcat (or any Java EE servlet container)

## Project Structure

```
xtreme.fitness.com/
├── index.jsp               # Login page
├── admin_home.jsp          # Admin dashboard
├── registration.jsp        # New member registration form
├── view_regis.jsp          # View all registrations
├── nextdue.jsp             # Next due date alerts
├── signup.jsp              # New admin signup
├── ConnectionProvider.jsp  # DB connection config
├── DAO.jsp                 # Data access - registration
├── LoginProcess.jsp        # Login handler
├── logout.jsp              # Session logout
├── css/                    # Stylesheets + SQL schema
├── js/                     # JavaScript libraries
├── img/                    # Images and assets
└── WEB-INF/
    ├── web.xml             # Servlet config (404 handler)
    └── lib/                # JAR dependencies
```

## Setup & Deployment

### Prerequisites
- JDK 7+
- Apache Tomcat 7+
- Oracle XE database

### Database Setup
The SQL schema file is located at `css/xtreme_fitness.sql`. Import it into Oracle XE:
```sql
-- Connect as system user and run:
@xtreme_fitness.sql
```

### Configuration
Update the DB credentials in `ConnectionProvider.jsp`:
```jsp
String CONNECTION_URL = "jdbc:oracle:thin:@localhost:1521:xe";
String SYSTEM = "<db_username>";
String PASSWORD = "<db_password>";
```

### Deploy
1. Build/package the project as a WAR file
2. Deploy to Tomcat's `webapps/` directory
3. Access at `http://localhost:8080/xtreme.fitness.com`

## Default Login

| Field    | Value   |
|----------|---------|
| Username | Admin   |
| Password | *(set in DB)* |

## Credits

Designed by [Mandeep Salhan (KD Technology)] &copy; 2016

![Home3 Image](home3.jpg)&copy; 2016
