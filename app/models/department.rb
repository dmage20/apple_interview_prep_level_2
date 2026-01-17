class Department < ApplicationRecord
  belongs_to :company

  # ============================================
  # EXERCISE 8: Set up associations
  # ============================================
  # TODO: Add the following associations:
  # - has_many :employees, dependent: :destroy
  # - has_many :projects, dependent: :destroy

  # ============================================
  # EXERCISE 9: Override to_s method with delegation
  # ============================================
  # TODO: Override to_s to return "Department Name (Company Name)"
  # Example: "Engineering (TechCorp)"
  # Use the company's to_s method if available, otherwise use company.name

  # ============================================
  # EXERCISE 10: By company scope (parameterized)
  # ============================================
  # TODO: Create a scope 'by_company' that accepts a company_id parameter

  # ============================================
  # EXERCISE 11: Over budget scope (Advanced Filter)
  # ============================================
  # TODO: Create a scope 'over_budget' that returns departments where
  # the total budget of their projects exceeds the department budget
  # Hint: Use joins, select, group, and having with SUM
  # This is a complex query - think about how to compare aggregated project budgets

  # ============================================
  # EXERCISE 12: Employee count method
  # ============================================
  # TODO: Create an instance method 'employee_count' that returns
  # the number of employees in this department efficiently

  # ============================================
  # EXERCISE 13: Total project budget
  # ============================================
  # TODO: Create an instance method 'total_project_budget' that calculates
  # the sum of all project budgets for this department
  # Return 0 if there are no projects
end
