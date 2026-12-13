# User Dashboard

A Ruby on Rails user management application with authentication, database-enforced email uniqueness, bulk user actions and pagination

**Live Demo:** https://user-dashboard-xiim.onrender.com

## Features
- **Authentication & Active-User Access:** Session-based sign up and login (`has_secure_password`) where every request verifies that the current user still exists and is not blocked, in case he doesn't it immediately terminates invalidated sessions.
- **Database-Level Uniqueness:** Enforced via a PostgreSQL unique index on normalized `email` (`ActiveRecord::RecordNotUnique` rescued cleanly in the controller).
- **Bulk Toolbar Actions:** Select individual users or toggle all rows via Stimulus (`indeterminate` checkbox state) to **Block**, **Unblock**, or permanently **Delete** multiple accounts at once.
- **Sorting & Pagination:** Ordered by most recent login (`last_login_at DESC, id DESC`) and paginated with Pagy gem.

## Tech Stack
- Ruby 3.4 / Ruby on Rails 8
- PostgreSQL
- Hotwire (Turbo & Stimulus)
- Bootstrap 5 & Bootstrap Icons
- Pagy

## Local Setup
```bash
git clone https://github.com/DeusVult09/user_dashboard.git
cd user_dashboard
bundle install
bin/rails db:prepare db:seed
bin/rails server
```
