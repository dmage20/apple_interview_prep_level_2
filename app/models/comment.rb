class Comment < ApplicationRecord
  belongs_to :commentable, polymorphic: true

  # ============================================
  # EXERCISE 38: Validation
  # ============================================
  # TODO: Add validation for content presence
  # TODO: Add validation for user_name presence

  # ============================================
  # EXERCISE 39: For commentable scope
  # ============================================
  # TODO: Create a scope 'for_commentable' that accepts commentable_type and commentable_id
  # This should return comments for a specific commentable object

  # ============================================
  # EXERCISE 40: Recent scope
  # ============================================
  # TODO: Create a scope 'recent' that returns comments from the last 7 days
  # Order by created_at DESC
end
