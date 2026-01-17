class Task < ApplicationRecord
  belongs_to :project

  # ============================================
  # EXERCISE 33: Set up polymorphic association
  # ============================================
  # TODO: Add the following association:
  # - has_many :comments, as: :commentable, dependent: :destroy

  # ============================================
  # EXERCISE 34: By status scope
  # ============================================
  # TODO: Create a scope 'by_status' that accepts a status parameter
  # Common statuses: 'todo', 'in_progress', 'completed', 'blocked'

  # ============================================
  # EXERCISE 35: High priority scope
  # ============================================
  # TODO: Create a scope 'high_priority' that returns tasks with priority >= 7

  # ============================================
  # EXERCISE 36: For project scope
  # ============================================
  # TODO: Create a scope 'for_project' that accepts a project_id parameter

  # ============================================
  # EXERCISE 37: Overestimated scope (Complex filter)
  # ============================================
  # TODO: Create a scope 'overestimated' that returns tasks where
  # estimated_hours is greater than the average estimated_hours across all tasks
  # Hint: Use a subquery with AVG in the WHERE clause
end
