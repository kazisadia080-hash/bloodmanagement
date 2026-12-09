# LifeFlow — Blood Donor Management & Emergency Response

Full-stack JavaScript starter implementation using React/Vite, Express, JWT, bcrypt, MySQL, Multer-ready uploads, and REST APIs.

## Run locally

1. Install MySQL and run `.\setup.ps1` from PowerShell. The script finds MySQL automatically and initializes `backend/database/schema.sql`.
2. Copy `backend/.env.example` to `backend/.env` and configure the database and JWT secret.
3. Run `npm install` at the root, then `npm run install:all`.
4. Start both apps with `npm run dev`. API: `http://localhost:5000`; frontend: `http://localhost:5173`.

For an existing database, run `backend/database/migrations/001_features.sql` for feature tables and `backend/database/migrations/002_remove_verification_documents.sql` to remove the no-longer-used donor document table.

Registration sends OTP email through Brevo's transactional email API. Create a Brevo API key, verify a sender address in Brevo, and set `BREVO_API_KEY`, `BREVO_SENDER_EMAIL`, and `BREVO_SENDER_NAME` in `backend/.env`. The development-only registration response also exposes the OTP to simplify local testing; remove `developmentOtp` before production. The API uses parameterized MySQL queries, JWT authorization, role middleware, request-specific donor responses, and eligibility fields ready for the full workflow.
