# Hospital Management App

A Ruby on Rails application for managing hospitals, doctors, patients, and appointments.

---

## Features

- User authentication for doctors, patients, and hospital admins
- Appointment scheduling and management
- Hospital CRUD operations
- Email notifications via Gmail SMTP
- Background job processing (Solid Queue)
- Dockerized setup for development and production
- CI/CD pipeline with GitHub Actions

---

## Tech Stack

- **Ruby:** 3.3.0 (`.ruby-version`)
- **Rails:** 7.x
- **Database:** PostgreSQL (`config/database.yml`)
- **Job Queue:** Solid Queue (`config/recurring.yml`)
- **Cache:** Bootsnap
- **Containerization:** Docker (`Dockerfile`)
- **Deployment:** Kamal (`config/deploy.yml`)
- **CI/CD:** GitHub Actions (`.github/workflows/ci.yml`)

---

## Setup Instructions

1. **Clone the repository**
   ```sh
   git clone <repo-url>
   cd hospital_app
   ```

2. **Install dependencies**
   ```sh
   bundle install
   ```

3. **Prepare the database**
   ```sh
   bin/rails db:prepare
   ```

4. **Seed the database**
   ```sh
   bin/rails db:seed
   ```

5. **Start the development server**
   ```sh
   bin/dev
   ```

---

## Configuration

- **Email:** Set up in `config/environments/development.rb` for Gmail SMTP.
- **Credentials:** Store secrets in `config/credentials.yml.enc`.
- **Active Storage:** Configured in `config/storage.yml`.

---

## Database

- **Creation & Initialization:** See `config/database.yml`
- **Migrations:** Located in `db/migrate/`
- **Seeds:** Located in `db/seeds.rb`

---

## Testing

- Run tests with:
  ```sh
  bin/rails test
  ```
- Test fixtures: `test/fixtures/`

---

## Deployment

- **Docker:** Build and run with:
  ```sh
  docker build -t hospital_app .
  docker run -d -p 80:80 -e RAILS_MASTER_KEY=<your_master_key> --name hospital_app hospital_app
  ```
- **Kamal:** See `config/deploy.yml` and `.kamal/secrets` for deployment configuration.

---

## Services

- **Job queues:** Solid Queue (`config/recurring.yml`)
- **Cache:** Bootsnap

---

## Project Structure

- `app/models/` — Models for hospitals, doctors, patients, appointments
- `app/controllers/` — Controllers for business logic and routing
- `app/views/` — ERB templates for UI
- `config/` — Configuration files (database, environment, storage, credentials)
- `db/` — Migrations and seeds
- `test/` — Unit and integration tests
- `Dockerfile` — Container setup
- `.github/workflows/ci.yml` — CI/CD pipeline

---

## License

MIT

---

For more details, see the source files and configuration in the repository.
