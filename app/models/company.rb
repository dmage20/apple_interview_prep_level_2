class Company < ApplicationRecord
  # ============================================
  # EXERCISE 1: Set up associations
  # ============================================
  # TODO: Add the following associations:
  # - has_many :departments
  # - has_many :employees, through: :departments
  # - has_many :projects, through: :departments
  # NOTE: Make sure to add dependent: :destroy to departments

  # ============================================
  # EXERCISE 2: Override to_s method
  # ============================================
  # TODO: Override to_s to return company name with industry in parentheses
  # Example: "TechCorp (Technology)"
  # Handle edge cases where name or industry might be nil

  # ============================================
  # EXERCISE 3: Active scope
  # ============================================
  # TODO: Create a scope called 'active' that returns only active companies

  # ============================================
  # EXERCISE 4: High revenue scope
  # ============================================
  # TODO: Create a scope 'high_revenue' that accepts a threshold parameter
  # and returns companies with revenue greater than or equal to that threshold

  # ============================================
  # EXERCISE 5: With departments count (Advanced Join)
  # ============================================
  # TODO: Create a class method 'with_departments_count' that returns companies
  # with a 'departments_count' attribute using SELECT and GROUP BY
  # Hint: Use joins, select, and group
  # The result should allow: Company.with_departments_count.first.departments_count

  # ============================================
  # EXERCISE 6: Total employee count (Multi-level Join)
  # ============================================
  # TODO: Create an instance method 'total_employees' that returns the
  # count of all employees across all departments
  # Use an efficient query, not multiple queries (avoid N+1)

  # ============================================
  # EXERCISE 7: Average department budget
  # ============================================
  # TODO: Create an instance method 'average_department_budget' that calculates
  # the average budget of all the company's departments
  # Return 0 if there are no departments
end
