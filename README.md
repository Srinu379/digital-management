# Campus Medical Management | Portfolio demo

Read-only demonstration of the original Java / Spring MVC / JSP / MySQL project. It preserves the dashboard, categorized issue records, search and inventory views, using only synthetic records. It does not provide healthcare services, authenticate users, permit edits, send email, reset passwords, or collect personal data. The original project's default branch is unchanged.

## Set up
1. On a private MySQL 8+ instance, execute `db/demo.sql` with an administrator.
2. Create a dedicated `digital_demo_reader` user with a unique randomly generated password, and execute `GRANT SELECT ON digital_demo.* TO 'digital_demo_reader'@'%';`. Verify no INSERT, UPDATE, DELETE, or cross-schema grants. Store the password only in the hosting provider's secret variables.
3. Configure the three environment variables:
   - `SPRING_DATASOURCE_URL=jdbc:mysql://<private-host>:3306/digital_demo?connectTimeout=5000&socketTimeout=5000`
   - `SPRING_DATASOURCE_USERNAME=digital_demo_reader`
   - `SPRING_DATASOURCE_PASSWORD=<generated-password>`
   Use verified TLS where supported by your provider and never expose the database publicly.
4. Build `docker build -t digital-demo .`; run with `docker run --rm -p 8080:8080 --env-file .env digital-demo` (keep .env private), or deploy the Dockerfile from portfolio-demo to Railway. Configure the public domain's target port to 8080 and resource limit to no more than 512 MB. Use Railway's internal networking for MySQL. The Docker image builds a fresh WAR with Maven, uses Tomcat 10.1 and Java 17, and does not use stale compiled project artifacts.

## Smoke checks after deployment
- GET /health responds 200.
- GET / displays a prominent fictional/read-only demo disclaimer.
- GET /e-homepage displays 6 total, 3 male and 3 female example issues.
- GET /view-all-issues, /view-male-issues, /view-female-issues and /view-issues-page display sample records.
- GET /view-student-issues, /view-faculty-issues, /view-non-teaching-staff-issues each return two example records.
- GET /search-student?id=DEMO-S001 shows one match; unknown identifiers return no records.
- GET /view-medical shows three inventory samples and /search-medicine?query=Demo%20Item%20A shows one.
- POST /view-medical is rejected; GET /delete-medicine, /process-register, /send-otp, /process-forgot-password and all other write/login paths are unavailable.
- From an administrative connection, verify the seeded data remain unchanged and the reader has SELECT only.

Historical credentials on the original branch must be rotated by their owner; this demo branch's current tree contains no credentials or committed build artifacts. Do not deploy the original branch. This is not a production medical system.
