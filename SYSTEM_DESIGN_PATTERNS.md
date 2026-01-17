# System Design Patterns for Rails - Interview Prep

This document covers essential design patterns commonly discussed in Rails interviews at companies like Apple.

## Table of Contents
1. [Service Objects](#service-objects)
2. [Query Objects](#query-objects)
3. [Form Objects](#form-objects)
4. [Decorators/Presenters](#decorators)
5. [Policy Objects](#policy-objects)
6. [Interactors](#interactors)

---

## 1. Service Objects

**Purpose:** Encapsulate complex business logic that doesn't belong in models or controllers.

**When to Use:**
- Multi-step operations
- Operations involving multiple models
- External API calls
- Complex business rules

**Example Implementation:**

```ruby
# app/services/project_assignment_service.rb
class ProjectAssignmentService
  def initialize(project, employee, role, hours)
    @project = project
    @employee = employee
    @role = role
    @hours = hours
  end

  def call
    return false unless can_assign?

    ActiveRecord::Base.transaction do
      assignment = create_assignment
      notify_employee
      update_project_stats
      assignment
    end
  rescue StandardError => e
    Rails.logger.error("Assignment failed: #{e.message}")
    false
  end

  private

  def can_assign?
    @employee.department == @project.department &&
      @employee.total_hours_allocated + @hours <= 200
  end

  def create_assignment
    Assignment.create!(
      employee: @employee,
      project: @project,
      role: @role,
      hours_allocated: @hours,
      active: true
    )
  end

  def notify_employee
    # Send notification (email, slack, etc.)
    puts "Notifying #{@employee.to_s} about new assignment"
  end

  def update_project_stats
    @project.update(updated_at: Time.current)
  end
end

# Usage in controller:
# service = ProjectAssignmentService.new(project, employee, 'Developer', 40)
# if service.call
#   flash[:success] = 'Employee assigned successfully'
# else
#   flash[:error] = 'Assignment failed'
# end
```

**Interview Discussion Points:**
- Why not put this in the controller? (Testability, reusability, SRP)
- Why not put this in the model? (Models should focus on data/validation)
- How do you handle errors? (Transactions, error logging, return values)

---

## 2. Query Objects

**Purpose:** Encapsulate complex database queries to keep models clean.

**When to Use:**
- Complex queries with multiple joins
- Queries used in multiple places
- Queries with lots of conditional logic
- Queries that are hard to read as scopes

**Example Implementation:**

```ruby
# app/queries/project_search_query.rb
class ProjectSearchQuery
  def initialize(relation = Project.all)
    @relation = relation
  end

  def call(params = {})
    @relation = filter_by_query(params[:query])
    @relation = filter_by_status(params[:status])
    @relation = filter_by_department(params[:department_id])
    @relation = filter_by_deadline(params[:deadline_before])
    @relation = sort_results(params[:sort])
    @relation
  end

  private

  def filter_by_query(query)
    return @relation if query.blank?

    @relation.where(
      "LOWER(name) LIKE :query OR LOWER(description) LIKE :query",
      query: "%#{query.downcase}%"
    )
  end

  def filter_by_status(status)
    return @relation if status.blank?
    @relation.where(status: status)
  end

  def filter_by_department(department_id)
    return @relation if department_id.blank?
    @relation.where(department_id: department_id)
  end

  def filter_by_deadline(deadline)
    return @relation if deadline.blank?
    @relation.where("deadline <= ?", deadline)
  end

  def sort_results(sort_param)
    case sort_param
    when 'deadline'
      @relation.order(deadline: :asc)
    when 'budget'
      @relation.order(budget: :desc)
    else
      @relation.order(created_at: :desc)
    end
  end
end

# Usage:
# @projects = ProjectSearchQuery.new.call(params).page(params[:page])
```

**Interview Discussion Points:**
- Why not use scopes? (Complex logic, chaining complexity, readability)
- How does this improve testability? (Easier to test in isolation)
- Can you cache these results? (Yes, discussed in Exercise 43)

---

## 3. Form Objects

**Purpose:** Handle complex form submissions that involve multiple models.

**When to Use:**
- Forms that create/update multiple models
- Forms with validations not belonging to a single model
- Wizard-style multi-step forms

**Example Implementation:**

```ruby
# app/forms/project_creation_form.rb
class ProjectCreationForm
  include ActiveModel::Model

  attr_accessor :name, :description, :department_id, :budget,
                :deadline, :employee_ids, :hours_per_employee

  validates :name, :department_id, :deadline, presence: true
  validates :budget, numericality: { greater_than: 0 }
  validate :employees_in_same_department

  def save
    return false unless valid?

    ActiveRecord::Base.transaction do
      create_project
      create_assignments
      true
    end
  rescue StandardError => e
    errors.add(:base, e.message)
    false
  end

  private

  def create_project
    @project = Project.create!(
      name: name,
      description: description,
      department_id: department_id,
      budget: budget,
      deadline: deadline,
      status: 'planning'
    )
  end

  def create_assignments
    return if employee_ids.blank?

    employee_ids.each do |employee_id|
      Assignment.create!(
        project: @project,
        employee_id: employee_id,
        role: 'Team Member',
        hours_allocated: hours_per_employee || 40,
        active: true
      )
    end
  end

  def employees_in_same_department
    return if employee_ids.blank?

    employees = Employee.where(id: employee_ids)
    unless employees.all? { |e| e.department_id == department_id.to_i }
      errors.add(:employee_ids, "must be in the same department as project")
    end
  end
end

# Usage in controller:
# form = ProjectCreationForm.new(project_params)
# if form.save
#   redirect_to projects_path
# else
#   render :new
# end
```

**Interview Discussion Points:**
- Why not use `accepts_nested_attributes_for`? (Complex validation, presentation logic)
- How do you handle partial failures? (Transactions!)
- What about API responses? (Form objects work well with JSON APIs)

---

## 4. Decorators/Presenters

**Purpose:** Add presentation logic without polluting models.

**When to Use:**
- Formatting data for views
- Conditional display logic
- Keeping views clean and testable

**Example Implementation:**

```ruby
# app/decorators/project_decorator.rb
class ProjectDecorator < SimpleDelegator
  def status_badge_class
    case status
    when 'active' then 'badge-success'
    when 'completed' then 'badge-primary'
    when 'on_hold' then 'badge-warning'
    else 'badge-secondary'
    end
  end

  def formatted_deadline
    return 'No deadline' if deadline.nil?

    if overdue?
      "#{deadline.strftime('%b %d, %Y')} (OVERDUE)"
    else
      deadline.strftime('%b %d, %Y')
    end
  end

  def budget_display
    "$#{budget.to_i.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\\1,').reverse}"
  end

  def completion_percentage
    return 0 if tasks.empty?
    (completed_tasks_count.to_f / tasks.count * 100).round
  end

  private

  def completed_tasks_count
    tasks.where(status: 'completed').count
  end
end

# Usage in view or controller:
# decorated_project = ProjectDecorator.new(@project)
# decorated_project.formatted_deadline
```

**Interview Discussion Points:**
- Why not helper methods? (Helpers are global, decorators are object-specific)
- SimpleDelegator vs. Draper gem? (Trade-offs, complexity)
- How do you test decorators? (Unit tests, mock the model)

---

## 5. Policy Objects

**Purpose:** Encapsulate authorization/business rules logic.

**When to Use:**
- Complex authorization rules
- Business rules that don't fit in models
- Keeping controllers thin

**Example Implementation:**

```ruby
# app/policies/project_policy.rb
class ProjectPolicy
  attr_reader :user, :project

  def initialize(user, project)
    @user = user
    @project = project
  end

  def can_edit?
    user.admin? ||
      project.department == user.department && user.manager?
  end

  def can_delete?
    user.admin? && project.status == 'planning'
  end

  def can_assign_employees?
    can_edit? && project.status != 'completed'
  end

  def can_view?
    # Everyone can view projects in their company
    user.company == project.department.company
  end
end

# Usage:
# policy = ProjectPolicy.new(current_user, @project)
# unless policy.can_edit?
#   flash[:error] = 'Not authorized'
#   redirect_to root_path
# end
```

**Interview Discussion Points:**
- Pundit vs custom policies? (Pundit adds structure)
- Where should these be called? (Controller before_actions, views for UI)
- How do you test policies? (Easy to unit test!)

---

## 6. Interactors

**Purpose:** Coordinate multiple service objects for complex workflows.

**When to Use:**
- Multi-step business processes
- Workflows with rollback requirements
- Operations spanning multiple services

**Example Implementation:**

```ruby
# app/interactors/complete_project_interactor.rb
class CompleteProjectInteractor
  def initialize(project)
    @project = project
    @errors = []
  end

  def call
    ActiveRecord::Base.transaction do
      validate_completion
      raise StandardError, @errors.join(', ') if @errors.any?

      mark_project_complete
      close_all_tasks
      finalize_assignments
      send_notifications

      { success: true, project: @project }
    end
  rescue StandardError => e
    { success: false, errors: e.message }
  end

  private

  def validate_completion
    @errors << "Project has incomplete tasks" if @project.tasks.where.not(status: 'completed').any?
    @errors << "Project budget exceeded" if budget_exceeded?
  end

  def budget_exceeded?
    total_spent = @project.assignments.sum(:hours_allocated) * 100 # $100/hour
    total_spent > @project.budget
  end

  def mark_project_complete
    @project.update!(status: 'completed')
  end

  def close_all_tasks
    @project.tasks.update_all(status: 'completed')
  end

  def finalize_assignments
    @project.assignments.update_all(active: false)
  end

  def send_notifications
    # Notify all stakeholders
    @project.employees.each do |employee|
      # Send notification
    end
  end
end

# Usage:
# result = CompleteProjectInteractor.new(@project).call
# if result[:success]
#   flash[:success] = 'Project completed!'
# else
#   flash[:error] = result[:errors]
# end
```

**Interview Discussion Points:**
- When to use Interactor vs Service Object? (Complexity, multiple steps)
- How do you handle failures mid-process? (Transactions, rollbacks)
- What about async operations? (Consider background jobs)

---

## Common Interview Questions

### Q: When should you extract logic into a pattern vs keeping it in the model?

**A:** Consider extracting when:
1. The logic involves multiple models (Service Object)
2. The logic is complex and makes the model hard to read (Query Object, Service)
3. The logic is presentation-focused (Decorator)
4. The logic is authorization-focused (Policy)
5. The logic would create callback hell (Service Object, Interactor)

### Q: How do these patterns improve testability?

**A:**
- **Isolation**: Each pattern can be tested independently
- **Mocking**: Easier to mock dependencies
- **Single Responsibility**: Smaller, focused tests
- **No Rails loading**: Some patterns don't need full Rails (faster tests)

### Q: What are the trade-offs of using these patterns?

**A:**
- **More files**: More classes to navigate
- **Over-engineering**: Not every app needs all patterns
- **Learning curve**: Team needs to understand patterns
- **Consistency**: Need clear guidelines on when to use each

### Q: Which pattern would you use for [specific scenario]?

**Think through:**
1. How many models are involved?
2. Is this business logic or presentation logic?
3. Will this be reused?
4. Does it involve external services?
5. How complex is the operation?

---

## Practice Exercise for Level 2

**EXERCISE 45: Implement a Service Object**

Create a `BulkEmployeeTransferService` that:
1. Transfers multiple employees from one department to another
2. Validates that the target department has budget for the employees' salaries
3. Updates all employee records
4. Creates an audit log entry
5. Sends notifications to affected managers
6. Handles failures with proper transaction rollbacks

**Hints:**
- Use `ActiveRecord::Base.transaction do ... end`
- Return a result object with success/failure status
- Add proper error handling and logging
- Consider what happens if notifications fail

**Discussion Points:**
- Why is this a Service Object vs a Model method?
- How would you test this without actually sending notifications?
- What if one employee can't be transferred - fail all or partial success?

---

## Additional Resources

- **Service Objects**: "7 Patterns to Refactor Fat ActiveRecord Models" by Bryan Helmkamp
- **Query Objects**: "Gourmet Service Objects" by Philippe Creux
- **Decorators**: "Evaluating Alternative Decorator Implementations In Ruby" by Jeff Atwood
- **Policies**: Pundit gem documentation
- **Interactors**: Interactor gem documentation

---

**Remember:** In an interview, be prepared to:
1. Explain WHY you'd use a pattern
2. Discuss trade-offs and alternatives
3. Show you understand testing implications
4. Demonstrate real-world experience with the pattern
