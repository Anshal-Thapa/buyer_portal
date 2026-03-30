# Buyer Portal

A Ruby on Rails web app for real-estate buyers to browse properties and manage their favourites.

---

## Tech Stack

- **Ruby on Rails 7.1**
- **Devise** — authentication
- **SQLite3** — development database
- **Tailwind CSS** — styling
- **Hotwire/Turbo** — page navigation

---

## Prerequisites

Make sure you have these installed:
```bash
ruby --version    # 3.2+ recommended
rails --version   # 7.1+
node --version    # 18+ (for Tailwind)
bundle --version  # any recent version
```

---

## Setup

### 1. Clone the repo
```bash
git clone <your-repo-url>
cd buyer_portal
```

### 2. Install dependencies
```bash
bundle install
```

### 3. Set up the database
```bash
rails db:create db:migrate db:seed
```

This creates the SQLite database, runs all migrations, and seeds 8 sample properties.

### 4. Start the server
```bash
bin/dev
```

Visit `http://localhost:3000`

---

## Example Flows

### Sign up → Login → Add Favourite
```
1. Visit http://localhost:3000
   → Redirected to sign in page

2. Click "Sign up"
   → Fill in name, email, password, password confirmation
   → Submit

3. Lands on dashboard
   → Shows your name and role (buyer)
   → Empty favourites state with link to browse

4. Click "Browse Properties" in nav
   → See all 8 property listings

5. Click "Save to favourites" on any property
   → Button changes to "♥ Saved"
   → Flash message confirms it was added

6. Click "My Dashboard" in nav
   → Property now appears in My Favourites grid

7. Click "Remove" on a favourite card
   → Card disappears
   → Flash message confirms removal
```

### Error Flows
```
1. Sign up with missing name
   → Inline error: "Name can't be blank"

2. Sign up with mismatched passwords
   → Inline error: "Password confirmation doesn't match"

3. Sign up with already registered email
   → Inline error: "Email has already been taken"

4. Sign in with wrong password
   → Alert: "Invalid email or password"

5. Try to save the same property twice
   → Alert: "Property already in favourites"
```

---

## Project Structure
```
app/
  controllers/
    application_controller.rb        # authenticate_user! + redirect helpers
    dashboard_controller.rb          # loads current user's favourites
    properties_controller.rb         # lists all properties + favourited state
    favourites_controller.rb         # create + destroy, ownership enforced
    users/
      registrations_controller.rb    # Devise override to permit :name
  models/
    user.rb                          # Devise + associations + validations
    property.rb                      # listing data + validations
    favourite.rb                     # join table + uniqueness validation
  views/
    layouts/application.html.erb     # nav bar + flash messages
    dashboard/index.html.erb         # buyer dashboard
    properties/index.html.erb        # property listings
    devise/sessions/new.html.erb     # custom login page
    devise/registrations/new.html.erb # custom signup page
db/
  seeds.rb                           # 8 sample properties
config/
  routes.rb                          # all app routes
```

---

## Security Notes

- Passwords are hashed with **bcrypt** via Devise — never stored in plain text
- All routes require authentication via `before_action :authenticate_user!`
- Favourite ownership is enforced by scoping all lookups through `current_user.favourites`
- Duplicate favourites are blocked at both the model validation and DB unique index level
- CSRF protection enabled via Rails default `protect_from_forgery`

---

## Seeded Properties

The app seeds 8 sample properties around Kathmandu on setup.
Run `rails db:seed` at any time to reset them.

---