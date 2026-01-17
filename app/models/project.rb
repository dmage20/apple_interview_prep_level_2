class Project < ApplicationRecord
  belongs_to :department

  # ============================================
  # EXERCISE 23: Set up associations (including polymorphic)
  # ============================================
  # TODO: Add the following associations:
  # - has_many :assignments, dependent: :destroy
  # - has_many :employees, through: :assignments
  # - has_many :tasks, dependent: :destroy
  # - has_many :comments, as: :commentable, dependent: :destroy

  # ============================================
  # EXERCISE 24: Override to_s method
  # ============================================
  # TODO: Override to_s to return the project name

  # ============================================
  # EXERCISE 25: By status scope
  # ============================================
  # TODO: Create a scope 'by_status' that accepts a status parameter
  # Common statuses: 'planning', 'active', 'completed', 'on_hold'

  # ============================================
  # EXERCISE 26: Overdue scope (Date filtering)
  # ============================================
  # TODO: Create a scope 'overdue' that returns projects where:
  # - status is NOT 'completed'
  # - deadline is in the past (before today)
  # Hint: Use Date.today or Time.current for comparison

  # ============================================
  # EXERCISE 27: By department scope
  # ============================================
  # TODO: Create a scope 'by_department' that accepts a department_id parameter

  # ============================================
  # EXERCISE 28: Search scope (Advanced LIKE query)
  # ============================================
  # TODO: Create a class method 'search' that accepts a query string
  # and returns projects where name OR description contains the query
  # Make it case-insensitive using LOWER() or ILIKE

  # ============================================
  # EXERCISE 29: With employee count (Join + Group)
  # ============================================
  # TODO: Create a class method 'with_employee_count' that returns projects
  # with an 'employee_count' attribute showing how many employees are assigned
  # Hint: Use left_joins (not joins) to include projects with 0 employees
  # Use select, group, and COUNT

  # ============================================
  # EXERCISE 30: With task completion percentage
  # ============================================
  # TODO: Create a class method 'with_task_completion' that adds a
  # 'completed_tasks_count' and 'total_tasks_count' attribute to each project
  # Use conditional COUNT: COUNT(CASE WHEN tasks.status = 'completed' THEN 1 END)
  # This is an advanced SQL technique!

  # ============================================
  # EXERCISE 31: Employee names method
  # ============================================
  # TODO: Create an instance method 'employee_names' that returns an array
  # of employee names (using their to_s method) assigned to this project
  # Make sure to use includes to avoid N+1 queries

  # ============================================
  # EXERCISE 32: Is overdue? method
  # ============================================
  # TODO: Create an instance method 'overdue?' that returns true if
  # the project is overdue (deadline passed and not completed)
end
