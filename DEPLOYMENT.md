# KoalDav hosting

Build the Spring Boot API with the root `Dockerfile` on a Java 21 container host. Provision PostgreSQL in the same region and use its private hostname if your provider offers one. Use a new database for a fresh installation. Treat migration of an existing database as a separate step.

## Backend environment

| Variable | Value |
| --- | --- |
| `PORT` | HTTP port assigned by the host. Defaults to `8081` locally. |
| `DB_JDBC_URL` | PostgreSQL JDBC URL such as `jdbc:postgresql://<host>:5432/<database>`. Use the provider’s required TLS parameters. |
| `DB_USERNAME`, `DB_PASSWORD` | PostgreSQL credentials. |
| `JWT_SECRET` | A newly generated, random signing key of at least 32 bytes. |
| `MAIL_HOST`, `MAIL_PORT` | SMTP server and port. Defaults to Gmail on `587`. The backend uses STARTTLS. |
| `MAIL_USERNAME`, `MAIL_PASSWORD` | SMTP credentials for login and password-reset codes. |
| `MAIL_DEFAULT_RECIPIENT` | Optional recipient override for the current single-workspace deadline alerts. |
| `CLOUDINARY_CLOUD_NAME`, `CLOUDINARY_API_KEY`, `CLOUDINARY_API_SECRET` | Cloudinary settings for profile image uploads. |

Store credentials in the hosting provider’s secret manager. Replace any credentials previously checked into Git before using the hosted app. In local development, export the same variables before running `./gradlew bootRun` (`gradlew.bat bootRun` on Windows).

Set the platform health check to `/actuator/health`. An `UP` response confirms the process and database connection are healthy. Verify email verification separately by signing in with a test account.

## Frontend

Deploy the Vite frontend from the `feature/profile` branch with `npm ci`, `npm run build`, and `dist` as the output directory. Configure an SPA fallback so direct links reach React Router. Set `VITE_API_URL` to the backend’s public HTTPS URL with `/api` appended, then rebuild the frontend because Vite embeds this setting in the browser bundle.

## Public access

The current API has shared goal, habit, garden, and finance records. Before opening registration to the public, scope reads, writes, and notifications to the authenticated user. Test with two accounts against an empty test database before moving any existing data.
