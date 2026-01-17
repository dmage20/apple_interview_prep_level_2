# Apple Interview Prep - Level 2 🚀

**Advanced Rails Interview Practice for Apple First-Round Developer Interviews**

This is an advanced practice application designed to help you prepare for Apple's technical Rails interview. It builds on Level 1 concepts and introduces more complex scenarios you'll encounter in real-world applications.

**Time to Complete:** ~60 minutes (faster than Level 1, but more challenging!)

## ⚠️ Important Notes

- This is **Level 2** - Complete [apple_interview_prep](../apple_interview_prep) first!
- Focus on **ADVANCED** topics: complex joins, reload patterns, caching, system design
- These exercises test **deeper understanding** of Rails internals
- You'll be tested on your ability to **explain WHY**, not just implement

---

## 📋 Topics Covered

This Level 2 app focuses specifically on:

✅ **Advanced Database Joins** - Multi-level joins, aggregations, subqueries
✅ **The Reload Pattern** - Critical understanding of when objects need reloading
✅ **Monkey Patching** - Overriding `to_s` methods with edge case handling
✅ **RSpec Testing** - Testing complex scenarios and reload edge cases
✅ **Advanced Filtering** - Complex WHERE clauses, GROUP BY, HAVING
✅ **Search with Pagination** - Implementing efficient search with caching
✅ **Cache Invalidation** - Understanding when and how to invalidate caches
✅ **System Design Patterns** - Service Objects, Query Objects, etc.

---

## 🏗️ Application Structure

This app simulates a **Project Management System** with:

```
Company
  └── has_many Departments
        └── has_many Employees (with self-referential manager relationship)
        └── has_many Projects
              └── has_many Assignments (join table)
                    └── connects Employees to Projects
              └── has_many Tasks
                    └── has_many Comments (polymorphic)
```

**Key Features:**
- **Self-referential associations** (Employee → Manager)
- **Polymorphic associations** (Comments on Projects and Tasks)
- **Multi-level joins** (Company → Departments → Employees → Projects)
- **Complex aggregations** (budget calculations, hours tracking)

---

## 🚀 Setup

```bash
cd apple_interview_prep_level_2

# Install dependencies
bundle install

# Setup database
rails db:create db:migrate db:seed

# Verify seed data loaded
rails console
# Try: Company.count, Project.count, etc.

# Run specs to see what needs implementing
rspec

# All specs should be commented out initially
# Uncomment them as you complete each exercise
```

---

## 📚 Exercise Overview

**Total: 45 Exercises** (vs 28 in Level 1)

### Part 1: Advanced Associations (Exercises 1-13)
Focus: Multi-level joins, through associations, complex relationships

**Company Model** (7 exercises)
- Multi-level `has_many :through` associations
- Advanced aggregations across multiple tables
- Complex SELECT queries with GROUP BY

**Department Model** (6 exercises)
- Budget calculations with SUM and HAVING
- Delegation in `to_s` methods

### Part 2: Self-Referential & Complex Queries (Exercises 14-22)
Focus: Manager-subordinate relationships, search, aggregations

**Employee Model** (9 exercises)
- Self-referential associations (manager/subordinates)
- LIKE queries for search
- Aggregations with RELOAD challenges ⚠️

### Part 3: Polymorphic Associations (Exercises 23-40)
Focus: Polymorphic relationships, advanced SQL

**Project Model** (10 exercises)
- Polymorphic comments
- Conditional COUNT in SQL (task completion %)
- Date-based filtering (overdue projects)
- Complex search functionality

**Task & Comment Models** (8 exercises)
- Polymorphic `has_many` setup
- Subqueries for filtering
- Date range scopes

### Part 4: Controllers & Caching (Exercises 41-44)
Focus: Pagination, caching, cache invalidation

**ProjectsController** (4 exercises)
- Pagination with Kaminari
- Fragment caching
- **Search caching with proper invalidation** ⚠️
- N+1 query prevention

### Part 5: System Design (Exercise 45)
Focus: Service objects and design patterns

**See:** [SYSTEM_DESIGN_PATTERNS.md](./SYSTEM_DESIGN_PATTERNS.md)

---

## 🎯 Critical Concepts (Interview Focus Areas)

### 1. The Reload Pattern ⚠️ CRITICAL

**When do you need `.reload`?**

Objects need reloading after:
- `update_all` / `delete_all` (bypasses ActiveRecord)
- `update_column` / `update_columns`
- Bulk operations in background jobs
- Cached association counts

**Example from Exercise 21:**
```ruby
# Assignment hours updated via SQL
Assignment.where(employee_id: employee.id).update_all(hours_allocated: 80)

# Employee object doesn't know about the change!
employee.total_hours_allocated # Still returns old value

# Must reload to see new data
employee.reload
employee.total_hours_allocated # Now returns 80
```

**Interview Question:** "When would you use `update_all` vs `update`?"
- `update_all`: Faster, bypasses validations/callbacks, returns count
- `update`: Runs validations/callbacks, instantiates objects (slower)
- **GOTCHA:** `update_all` doesn't update `updated_at` automatically!

### 2. Advanced Joins vs Includes

**Know the difference!**

```ruby
# joins - for FILTERING (doesn't load associations)
Employee.joins(:projects).where(projects: { status: 'active' })

# includes - for EAGER LOADING (prevents N+1)
Employee.includes(:projects).each { |e| puts e.projects.count }

# left_joins - like joins but keeps records with no associations
Project.left_joins(:assignments)
  .select('projects.*, COUNT(assignments.id) as employee_count')
  .group('projects.id')
```

**Exercise 29 tests this:** Projects with 0 employees should still appear!

### 3. GROUP BY + HAVING (Advanced Filtering)

**Exercise 11** - Departments over budget:
```ruby
# Find departments where project budgets exceed department budget
Department.joins(:projects)
  .select('departments.*, SUM(projects.budget) as total_project_budget')
  .group('departments.id')
  .having('SUM(projects.budget) > departments.budget')
```

**Interview Question:** "What's the difference between WHERE and HAVING?"
- WHERE: Filters rows BEFORE grouping
- HAVING: Filters groups AFTER aggregation

### 4. Conditional COUNT (Exercise 30)

**Advanced SQL technique:**
```ruby
Project.left_joins(:tasks)
  .select(
    'projects.*',
    'COUNT(CASE WHEN tasks.status = "completed" THEN 1 END) as completed_tasks_count',
    'COUNT(tasks.id) as total_tasks_count'
  )
  .group('projects.id')
```

This allows: `project.completed_tasks_count` and `project.total_tasks_count`

### 5. Caching & Cache Invalidation ⚠️

**Exercise 43** - Search caching:
```ruby
cache_key = "projects/search/#{params[:query]}/#{params[:status]}/page-#{params[:page]}"

@projects = Rails.cache.fetch(cache_key, expires_in: 5.minutes) do
  # Complex query here
end
```

**Critical Questions:**
1. When should the cache expire? (Time-based vs event-based)
2. What if a project is created/updated? (Stale data!)
3. How do you invalidate all search caches? (Cache sweeping)

**Best Practices:**
- Include ALL search params in cache key
- Use timestamps for Russian Doll caching
- Consider trade-offs: freshness vs performance

### 6. Polymorphic Associations

**Comments can belong to Projects OR Tasks:**
```ruby
class Comment < ApplicationRecord
  belongs_to :commentable, polymorphic: true
end

class Project < ApplicationRecord
  has_many :comments, as: :commentable
end

class Task < ApplicationRecord
  has_many :comments, as: :commentable
end
```

**Query examples:**
```ruby
# Get all project comments
project.comments

# Get all comments for a specific type
Comment.where(commentable_type: 'Project')

# GOTCHA: Polymorphic queries can't use joins efficiently!
# This is slow:
Comment.includes(:commentable) # Loads ALL types
```

---

## 📝 How to Approach Each Exercise

1. **Read the Exercise** - Understand what's being asked
2. **Write Code** - Implement the solution
3. **Uncomment Test** - Enable the corresponding spec
4. **Run RSpec** - `rspec spec/models/company_spec.rb:64` (run specific test)
5. **Debug if Needed** - Use `binding.pry` or `puts` for debugging
6. **Verify** - Make sure edge cases pass
7. **Talk Through It** - Explain your solution out loud

**Important:** In an actual interview:
- **Talk while you code** - Explain your thought process
- **Ask clarifying questions** - "Should I handle nil values?"
- **Discuss trade-offs** - "This is faster but uses more memory"
- **Think about edge cases** - "What if there are no employees?"

---

## 🧪 Running Tests

```bash
# Run all specs
rspec

# Run specific model specs
rspec spec/models/company_spec.rb
rspec spec/models/employee_spec.rb

# Run specific exercise (by line number)
rspec spec/models/company_spec.rb:64

# Run with documentation format
rspec --format documentation
```

**Expected Flow:**
1. All tests are commented out initially
2. Complete Exercise 1 in `app/models/company.rb`
3. Uncomment Exercise 1 test in `spec/models/company_spec.rb`
4. Run spec, fix if needed
5. Move to Exercise 2

---

## 🎓 Interview Simulation Tips

### Before the Interview
1. Complete all 45 exercises
2. Time yourself - aim for < 60 minutes
3. Review [SYSTEM_DESIGN_PATTERNS.md](./SYSTEM_DESIGN_PATTERNS.md)
4. Practice explaining solutions out loud

### During the Interview
1. **Clarify requirements** - Don't assume!
2. **Think out loud** - Interviewers want to hear your process
3. **Start simple** - Get basic version working first
4. **Test as you go** - Don't write all code then test
5. **Handle edge cases** - nil values, empty arrays, etc.
6. **Ask about performance** - "Should this handle 1M records?"

### Common Interview Questions

**Q: "How would you optimize this query?"**
- Look for N+1 queries → use `includes` or `joins`
- Check for missing indexes
- Consider caching for expensive calculations
- Use `select` to limit columns returned

**Q: "What if this data was in millions of rows?"**
- Pagination (don't load all at once)
- Background jobs for bulk operations
- Database indexes
- Consider read replicas
- Cache aggregations

**Q: "How would you test this?"**
- Unit tests for models (we provide these!)
- Controller tests for actions
- Integration tests for full workflows
- Consider edge cases and error states

---

## 🔥 Advanced Challenges

Once you complete all 45 exercises, try these:

### Challenge 1: Implement Service Object
Create `BulkEmployeeTransferService` (See SYSTEM_DESIGN_PATTERNS.md)

### Challenge 2: Add Background Job
Implement `ProjectCompletionNotificationJob` that:
- Runs when a project is marked complete
- Sends emails to all assigned employees
- Updates project statistics
- Handles failures gracefully

### Challenge 3: Optimize for Scale
Refactor the search functionality to:
- Handle 1M+ projects
- Use Elasticsearch or full-text search
- Implement pagination properly
- Add caching at multiple layers

### Challenge 4: API Endpoint
Create a JSON API endpoint for projects:
- `/api/v1/projects` with filtering
- Proper serialization
- Authentication (token-based)
- Rate limiting

---

## 🐛 Common Gotchas & Mistakes

### 1. Forgetting `.reload`
```ruby
# WRONG
Assignment.where(employee: employee).update_all(active: false)
employee.assignments.count # Still includes inactive!

# RIGHT
Assignment.where(employee: employee).update_all(active: false)
employee.reload
employee.assignments.count # Correct!
```

### 2. Using `joins` instead of `left_joins`
```ruby
# WRONG - excludes projects with no employees
Project.joins(:assignments).select('projects.*, COUNT(*) as count')

# RIGHT - includes projects with 0 employees
Project.left_joins(:assignments).select('projects.*, COUNT(assignments.id) as count')
```

### 3. Forgetting `group` after `select` with aggregations
```ruby
# WRONG - database error!
Company.joins(:departments).select('companies.*, COUNT(departments.id)')

# RIGHT
Company.joins(:departments)
  .select('companies.*, COUNT(departments.id) as dept_count')
  .group('companies.id')
```

### 4. N+1 Queries in views
```ruby
# WRONG - N+1 query!
@projects = Project.all
# Then in view: @projects.each { |p| p.department.name }

# RIGHT - eager load
@projects = Project.includes(:department)
```

### 5. Cache keys missing parameters
```ruby
# WRONG - same cache for different searches!
cache_key = "projects/search"

# RIGHT - unique cache per search
cache_key = "projects/search/#{query}/#{status}/#{page}"
```

---

## 📖 Additional Resources

- **SYSTEM_DESIGN_PATTERNS.md** - Deep dive into design patterns
- **Level 1 App** - Review fundamentals if needed
- **Rails Guides** - Official Rails documentation
- **Rails API Docs** - Method signatures and examples

---

## ✅ Completion Checklist

Before your interview:

- [ ] All 45 exercises completed
- [ ] All RSpec tests passing
- [ ] Can explain the reload pattern
- [ ] Understand joins vs includes vs left_joins
- [ ] Know when to use GROUP BY and HAVING
- [ ] Understand polymorphic associations
- [ ] Can discuss caching strategies
- [ ] Reviewed system design patterns
- [ ] Practiced explaining solutions out loud
- [ ] Comfortable with SQL aggregations

---

## 🎯 Expected Timeline

- **Exercises 1-13** (Models basics): ~15 minutes
- **Exercises 14-22** (Employee complex queries): ~10 minutes
- **Exercises 23-40** (Projects & polymorphic): ~20 minutes
- **Exercises 41-44** (Controllers & caching): ~10 minutes
- **Exercise 45** (System design): ~5 minutes discussion

**Total: ~60 minutes**

---

## 🚨 Important Reminders

1. **This is NOT production code** - It's a learning tool
2. **Talk through your solutions** - Explain your reasoning
3. **Ask questions** - Don't assume requirements
4. **Handle edge cases** - nil, empty, zero, negative
5. **Think about scale** - How would this work with millions of records?

---

## 🎉 Good Luck!

Remember: Apple's interview isn't about memorizing syntax. They want to see:
- **Problem-solving skills** - How you approach challenges
- **Communication** - Can you explain your code?
- **Best practices** - Do you know Rails conventions?
- **Depth of knowledge** - Why reload? When to cache?
- **Trade-off analysis** - What are the pros/cons?

You've got this! 💪

---

**Questions or Issues?** This is a practice tool - there's no support team! But that's the point - you need to debug and problem-solve on your own, just like in a real interview.
