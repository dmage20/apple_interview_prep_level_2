# Clear existing data
puts "Clearing existing data..."
Comment.destroy_all
Task.destroy_all
Assignment.destroy_all
Project.destroy_all
Employee.destroy_all
Department.destroy_all
Company.destroy_all

puts "Creating companies..."
tech_corp = Company.create!(
  name: 'TechCorp',
  industry: 'Technology',
  revenue: 5_000_000,
  active: true
)

finance_inc = Company.create!(
  name: 'FinanceInc',
  industry: 'Finance',
  revenue: 3_000_000,
  active: true
)

old_manufacturing = Company.create!(
  name: 'OldManufacturing',
  industry: 'Manufacturing',
  revenue: 500_000,
  active: false
)

puts "Creating departments..."
engineering = Department.create!(
  name: 'Engineering',
  company: tech_corp,
  budget: 1_000_000
)

sales = Department.create!(
  name: 'Sales',
  company: tech_corp,
  budget: 500_000
)

finance_dept = Department.create!(
  name: 'Finance',
  company: finance_inc,
  budget: 300_000
)

puts "Creating employees..."
# Managers
ceo = Employee.create!(
  first_name: 'Sarah',
  last_name: 'Williams',
  email: 'sarah.williams@techcorp.com',
  department: engineering,
  salary: 200_000,
  hire_date: Date.today - 2000
)

engineering_manager = Employee.create!(
  first_name: 'Michael',
  last_name: 'Johnson',
  email: 'michael.johnson@techcorp.com',
  department: engineering,
  manager_id: ceo.id,
  salary: 150_000,
  hire_date: Date.today - 1500
)

# Engineers
senior_dev = Employee.create!(
  first_name: 'Emily',
  last_name: 'Chen',
  email: 'emily.chen@techcorp.com',
  department: engineering,
  manager_id: engineering_manager.id,
  salary: 130_000,
  hire_date: Date.today - 800
)

junior_dev = Employee.create!(
  first_name: 'John',
  last_name: 'Smith',
  email: 'john.smith@techcorp.com',
  department: engineering,
  manager_id: engineering_manager.id,
  salary: 90_000,
  hire_date: Date.today - 365
)

# Sales team
sales_manager = Employee.create!(
  first_name: 'David',
  last_name: 'Martinez',
  email: 'david.martinez@techcorp.com',
  department: sales,
  manager_id: ceo.id,
  salary: 120_000,
  hire_date: Date.today - 1200
)

sales_rep = Employee.create!(
  first_name: 'Jessica',
  last_name: 'Taylor',
  email: 'jessica.taylor@techcorp.com',
  department: sales,
  manager_id: sales_manager.id,
  salary: 80_000,
  hire_date: Date.today - 500
)

puts "Creating projects..."
mobile_app = Project.create!(
  name: 'Mobile App Redesign',
  description: 'Complete redesign of our mobile application with new features',
  department: engineering,
  budget: 300_000,
  status: 'active',
  deadline: Date.today + 90
)

api_platform = Project.create!(
  name: 'API Platform',
  description: 'Build a new API platform for third-party integrations',
  department: engineering,
  budget: 500_000,
  status: 'planning',
  deadline: Date.today + 180
)

legacy_migration = Project.create!(
  name: 'Legacy System Migration',
  description: 'Migrate legacy systems to new cloud infrastructure',
  department: engineering,
  budget: 400_000,
  status: 'active',
  deadline: Date.today + 120
)

overdue_project = Project.create!(
  name: 'Overdue Analysis Tool',
  description: 'Analytics dashboard for business intelligence',
  department: engineering,
  budget: 200_000,
  status: 'active',
  deadline: Date.today - 30  # This is overdue!
)

completed_project = Project.create!(
  name: 'Website Refresh',
  description: 'Updated company website with modern design',
  department: engineering,
  budget: 150_000,
  status: 'completed',
  deadline: Date.today - 60
)

puts "Creating assignments..."
Assignment.create!(employee: senior_dev, project: mobile_app, role: 'Lead Developer', hours_allocated: 160, active: true)
Assignment.create!(employee: junior_dev, project: mobile_app, role: 'Developer', hours_allocated: 120, active: true)

Assignment.create!(employee: engineering_manager, project: api_platform, role: 'Project Manager', hours_allocated: 40, active: true)
Assignment.create!(employee: senior_dev, project: api_platform, role: 'Technical Lead', hours_allocated: 80, active: true)

Assignment.create!(employee: junior_dev, project: legacy_migration, role: 'Developer', hours_allocated: 100, active: true)

puts "Creating tasks..."
# Tasks for mobile app
task1 = Task.create!(
  title: 'Design new UI mockups',
  description: 'Create mockups for all major screens',
  project: mobile_app,
  status: 'completed',
  priority: 8,
  estimated_hours: 40
)

task2 = Task.create!(
  title: 'Implement authentication',
  description: 'Build OAuth2 authentication flow',
  project: mobile_app,
  status: 'in_progress',
  priority: 9,
  estimated_hours: 60
)

task3 = Task.create!(
  title: 'Write unit tests',
  description: 'Comprehensive test coverage for new features',
  project: mobile_app,
  status: 'todo',
  priority: 7,
  estimated_hours: 30
)

# Tasks for API platform
task4 = Task.create!(
  title: 'API documentation',
  description: 'Document all API endpoints',
  project: api_platform,
  status: 'todo',
  priority: 6,
  estimated_hours: 20
)

task5 = Task.create!(
  title: 'Rate limiting implementation',
  description: 'Add rate limiting to API gateway',
  project: api_platform,
  status: 'blocked',
  priority: 9,
  estimated_hours: 50
)

puts "Creating comments..."
Comment.create!(
  content: 'Looking great! The new design is much cleaner.',
  commentable: mobile_app,
  user_name: 'Sarah Williams'
)

Comment.create!(
  content: 'We need to prioritize this for the next sprint.',
  commentable: task2,
  user_name: 'Michael Johnson'
)

Comment.create!(
  content: 'The OAuth flow is almost complete, just testing edge cases.',
  commentable: task2,
  user_name: 'Emily Chen'
)

Comment.create!(
  content: 'This is blocked by infrastructure team.',
  commentable: task5,
  user_name: 'John Smith'
)

# Recent comments for testing the recent scope
Comment.create!(
  content: 'Just added this comment today!',
  commentable: mobile_app,
  user_name: 'Emily Chen',
  created_at: Time.current
)

# Old comment (more than 7 days ago)
Comment.create!(
  content: 'This is an old comment.',
  commentable: api_platform,
  user_name: 'David Martinez',
  created_at: Time.current - 10.days
)

puts "Seed data created successfully!"
puts "="*50
puts "Summary:"
puts "Companies: #{Company.count}"
puts "Departments: #{Department.count}"
puts "Employees: #{Employee.count}"
puts "Projects: #{Project.count}"
puts "Assignments: #{Assignment.count}"
puts "Tasks: #{Task.count}"
puts "Comments: #{Comment.count}"
puts "="*50
