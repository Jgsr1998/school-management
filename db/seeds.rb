puts "Seeding database..."

# --------------------
# USERS
# --------------------
admin = User.find_or_create_by!(email: "admin@test.com") do |u|
  u.password = "password"
  u.role = :admin
  u.name = "Admin"
end

school_admin = User.find_or_create_by!(email: "school@test.com") do |u|
  u.password = "password"
  u.role = :school_admin
  u.name = "School Admin"
end

student = User.find_or_create_by!(email: "student@test.com") do |u|
  u.password = "password"
  u.role = :student
  u.name = "Student"
end

puts "Users created"

# --------------------
# SCHOOL
# --------------------
school = School.find_or_create_by!(name: "School") do |s|
  s.address = "Bangalore"
  s.school_admin = school_admin
end

puts "School created"

# --------------------
# COURSE
# --------------------
course = Course.find_or_create_by!(name: "Full Stack Development", school: school) do |c|
  c.description = "Ruby on Rails + Vue.js"
end

puts "Course created"

# --------------------
# BATCH
# --------------------
batch = Batch.find_or_create_by!(name: "FS-Jan-2025", course: course) do |b|
  b.start_date = Date.today
  b.end_date = Date.today + 3.months
end

puts "Batch created"

# --------------------
# ENROLLMENT
# --------------------
enrollment = Enrollment.find_or_create_by!(
  student: student,
  batch: batch
) do |e|
  e.status = :approved
end

puts "Enrollment created"

# --------------------
# STUDENT PROGRESS
# --------------------
StudentProgress.find_or_create_by!(
  student: student,
  batch: batch
) do |p|
  p.percentage_completed = 20
end

puts "Student progress created"

puts "Seeding completed successfully!"