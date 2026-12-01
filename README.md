# SessionKit

SessionKit is a private, patient-first portfolio project for preparing for therapy sessions. It is not a clinical service and does not provide therapy, diagnosis, treatment recommendations, AI-generated summaries, or crisis support.

## Local setup

Requirements:

- Ruby 3.4
- PostgreSQL 16+

```powershell
bundle install
bin/rails db:prepare
bin/rails db:seed
bin/dev
```

Open `http://localhost:3000`.

For app usage and local synthetic demo login details, see the [user guide](docs/user-guide.md).

## Tests

```powershell
RAILS_ENV=test bin/rails db:prepare
bundle exec rspec
bin/rubocop
bin/brakeman --no-pager
```

## Synthetic data and privacy

The application and seeds contain no real patient or health information. Notes remain user-controlled. The app has no AI provider, analytics integration, clinician portal, messaging, or medical-record integration.

## Production

Set `DATABASE_URL`, `RAILS_MASTER_KEY` or `SECRET_KEY_BASE`, and Render environment variables in the Render dashboard. Do not commit secrets. Render should run `bin/rails db:prepare` during a release and `bin/rails server` for the web process.

## Architecture

SessionKit intentionally remains Rails-native: one user, check-in, and agenda-item domain; thin controllers; ownership scoped from `current_user.check_ins`; database foreign keys and check constraints; and server-rendered Hotwire views. Secrets stay outside the repository, and note/prompt/agenda fields are filtered from Rails logs.

Accounts have `member` and `admin` roles. Self-registration always creates a member and cannot assign or change roles. Admin is an operator classification only; it does not grant access to members' check-ins or notes. Promote an account deliberately from the Rails console with `User.find_by!(email_address: "operator@example.com").update!(role: :admin)`.

See [the product and architecture case study](docs/case-study.md).
