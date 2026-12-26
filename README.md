# Digital Management System

A Java-based web application for digitizing institutional sick-room operations: patient registration, medical visit records, and medicine inventory management.

## Problem statement

Manual registers make it difficult to locate patient histories, track medicine availability, and summarize visits across different groups. This project provides a centralized interface for recording visits and retrieving that information.

## Implemented features

### Patient and visit management
- Dedicated workflows for students, faculty, and non-teaching staff.
- Patient identification by roll number, faculty ID, or staff ID.
- Existing-patient checks before inserting a new patient record.
- Multiple visits associated with an existing patient, including the complaint, medicines issued, and visit timestamp.
- Search and retrieve visit histories using patient identifiers.

### Medicine inventory
- Add, view, search, update quantity, and delete medicine records.
- Display medicine names, descriptions, quantities, and expiry dates.
- Check stock availability during visit registration and deduct quantities when medicines are issued.
- Display low-stock indicators when quantity is below 20.

### Dashboard and reporting
- View total, male, and female visit counts.
- Filter visit records by gender and browse records by patient category.
- Retrieve patient and visit details using SQL joins and aggregate queries.

### Account management
- Email OTP-based registration and duplicate-email checks.
- Custom login validation and HTTP session management with a 30-minute inactivity timeout.
- Last-login timestamp tracking, profile information, password change, and a basic password-reset workflow.

## Technology stack

| Layer | Technologies |
| --- | --- |
| Backend | Java 17, Spring MVC 6.0.9, Spring IoC |
| Database access | Spring JDBC, JdbcTemplate, BeanPropertyRowMapper |
| Database | MySQL |
| View | JSP, JSTL, HTML, CSS |
| Email | JavaMailSender, Jakarta Mail |
| Build | Maven (WAR packaging) |
| Runtime configuration | Apache Tomcat 10.1 / Jakarta Servlet |

Authentication is implemented using custom application logic, not Spring Security. A Dockerfile is included as deployment configuration, rather than a core application feature.

## Architecture

The application uses Spring MVC with controllers, DTOs, DAO interfaces and implementations, helper classes, and server-rendered JSP views.

```mermaid
flowchart LR
    A[Browser / JSP forms] --> B[Spring MVC controllers]
    B --> C[DTOs and validation helpers]
    B --> D[DAO / JdbcTemplate]
    D --> E[(MySQL)]
    D --> B
    B --> F[JSP views]
```

Controllers handle routing, form submission, and workflow coordination. DTOs carry data between requests, database results, and views. The DAO layer executes parameterized SQL queries and maps rows to Java objects. The helper package supports validation, OTP generation, email, and UUID generation.

## Project structure

```text
src/main/java/college/medical/project/
├── controllers/    # Patient, inventory, dashboard and account workflows
├── DAO/            # UserDao and UserDaoImpl
├── DTO/            # Form and database data objects
└── servicelayer/   # Validation, OTP, email and ID helpers

src/main/webapp/
├── WEB-INF/
│   ├── views/      # JSP pages
│   ├── beans.xml   # Spring configuration
│   └── web.xml     # DispatcherServlet configuration
└── resources/      # CSS and image assets

pom.xml
Dockerfile
```

## Database design

The following logical tables and columns are referenced by the application's queries. A standalone SQL schema or migration script is not currently included.

| Table | Purpose / key fields |
| --- | --- |
| `users` | Staff account information, email, username, gender, contact details, age and last login |
| `Students` | Roll number, student name, department and gender |
| `faculty` | Faculty ID, name, department and gender |
| `NonTeachingStaff` | Staff ID, name, department and gender |
| `Issues` | Student visits linked by roll number |
| `FacultyIssues` | Faculty visits linked by faculty ID |
| `NonTeachingStaffIssues` | Staff visits linked by staff ID |
| `Medicines` | Medicine name, quantity, description and expiry date |

The DAO queries implement one-to-many patient-to-visit relationships. Each visit stores the complaint and medicines issued, while medicine inventory is maintained in a separate table.

## Visit workflow

1. The user signs in and selects a patient category.
2. The user enters patient details and selects medicines.
3. The controller checks the selected medicine stock and updates available quantities.
4. The patient record is looked up; a new patient is inserted only when necessary.
5. The visit is recorded against the patient's identifier.
6. Visit histories and counts can be viewed from the dashboard.

## Local development

Prerequisites: JDK 17, Maven, MySQL and a Jakarta-compatible Tomcat 10.1 installation.

```bash
git clone https://github.com/Srinu379/digital-management.git
cd digital-management
mvn clean package
```

Create a MySQL database and provision the tables expected by the DAO queries and the table overview above. Configure the following environment variables for the database connection before starting Tomcat:

```text
SPRING_DATASOURCE_URL=jdbc:mysql://localhost:3306/your_database
SPRING_DATASOURCE_USERNAME=your_username
SPRING_DATASOURCE_PASSWORD=your_password
```

Deploy `target/Medical-KLH.war` to Tomcat. The generated context path is normally `/Medical-KLH` unless the WAR is deployed as ROOT. Email-based features also require mail configuration appropriate for a local development environment; never commit real credentials.

The repository contains a historical Docker-based hosting configuration. A live deployment is not guaranteed by these instructions.

## Project scope and future improvements

This is an educational application, not a production-ready medical records system.

- Strengthen authentication, authorization, secret management and input validation.
- Make medicine stock changes and visit creation transactional.
- Improve medicine-name lookup and error handling.
- Add database migrations, pagination and automated tests.

## Author

**Vanam Srinivas** — B.Tech CSE, KLU

- [GitHub](https://github.com/Srinu379)
- [LinkedIn](https://linkedin.com/in/srinivas-vanam-79a72829b)
