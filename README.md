🎓 School Management System

A role-based School Management System built with Ruby on Rails, featuring authentication, authorization, and API-style request handling, with comprehensive RSpec test coverage.

This project demonstrates clean backend design, authorization using Pundit, authentication using Devise, and real-world request-level testing.

🚀 Features
👥 User Roles

Admin

Can create schools

School Admin

Can create courses and batches

Can approve or reject student enrollments

Student

Can enroll in batches

Can view classmates

Can view own progress

🧱 Domain Models

User (Admin / School Admin / Student)

School

Course

Batch

Enrollment

StudentProgress

🔐 Authentication & Authorization

Authentication: Devise

Authorization: Pundit (Policy-based)

Access Control: Enforced at controller level

API-style behavior: Unauthorized access returns appropriate HTTP status codes

🌐 API Endpoints
Schools
POST /schools


Admin only

Courses
POST /courses


School Admin only

Batches
POST /batches
GET  /batches/:id/classmates


Creation: School Admin

Classmates: Enrolled Students

Enrollments
POST  /enrollments
PATCH /enrollments/:id/approve
PATCH /enrollments/:id/reject


Students can enroll

School Admin can approve/reject

Student Progress
GET /student_progresses/:id


Students can view only their own progress

🧪 Test Coverage (RSpec)

This project includes 19 passing RSpec examples, covering:

✅ Model Specs

Validations and associations

✅ Policy Specs

Role-based authorization using Pundit

✅ Request / Integration Specs

Authentication enforcement

Authorization rules

End-to-end request behavior

All tests are deterministic and database-isolated.

🛠️ Setup Instructions
1️⃣ Clone the Repository
git clone <repo_url>
cd school

2️⃣ Install Dependencies
bundle install

3️⃣ Setup Database
bundle exec rails db:create db:migrate


(Optional seed data)

bundle exec rails db:seed

4️⃣ Run Test Suite
bundle exec rspec


Or with documentation output:

bundle exec rspec --format documentation

🔁 Reset Test Database
RAILS_ENV=test bundle exec rails db:reset