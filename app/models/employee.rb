class Employee < ApplicationRecord
  belongs_to :department

  # ============================================
  # EXERCISE 14: Set up associations (including self-referential)
  # ============================================
  # TODO: Add the following associations:
  # - belongs_to :manager, class_name: 'Employee', optional: true
  # - has_many :subordinates, class_name: 'Employee', foreign_key: 'manager_id'
  # - has_many :assignments, dependent: :destroy
  # - has_many :projects, through: :assignments
  #
  # NOTE: The manager relationship is optional because some employees don't have managers

  # ============================================
  # EXERCISE 15: Override to_s method (Full Name)
  # ============================================
  # TODO: Override to_s to return "LastName, FirstName"
  # Example: "Smith, John"
  # Handle edge cases where first_name or last_name might be nil

  # ============================================
  # EXERCISE 16: By department scope
  # ============================================
  # TODO: Create a scope 'by_department' that accepts a department_id parameter

  # ============================================
  # EXERCISE 17: Managers only scope
  # ============================================
  # TODO: Create a scope 'managers' that returns only employees who have subordinates
  # Hint: Use joins and distinct to find employees who appear as managers

  # ============================================
  # EXERCISE 18: High earners scope (Advanced Filter)
  # ============================================
  # TODO: Create a scope 'high_earners' that accepts a salary threshold
  # and returns employees earning more than that amount

  # ============================================
  # EXERCISE 19: Active on projects scope (Complex Join)
  # ============================================
  # TODO: Create a scope 'active_on_projects' that returns employees
  # who have at least one active assignment
  # Hint: Join through assignments and filter by active: true

  # ============================================
  # EXERCISE 20: Search by name (LIKE query)
  # ============================================
  # TODO: Create a class method 'search_by_name' that accepts a query string
  # and returns employees whose first_name OR last_name contains the query
  # Use LIKE for case-insensitive search
  # Example: Employee.search_by_name('john') should find "John" or "Johnson"

  # ============================================
  # EXERCISE 21: Total hours allocated (Aggregation)
  # ============================================
  # TODO: Create an instance method 'total_hours_allocated' that returns
  # the sum of hours_allocated from all of this employee's assignments
  # Return 0 if there are no assignments

  # ============================================
  # EXERCISE 22: Project count method
  # ============================================
  # TODO: Create an instance method 'project_count' that returns
  # the number of distinct projects this employee is assigned to
end
