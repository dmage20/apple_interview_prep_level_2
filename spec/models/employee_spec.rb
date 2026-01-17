require 'rails_helper'

RSpec.describe Employee, type: :model do
  let!(:company) { Company.create!(name: 'TechCorp', industry: 'Tech', revenue: 1_000_000, active: true) }
  let!(:department) { Department.create!(name: 'Engineering', company: company, budget: 200_000) }

  let!(:manager) do
    Employee.create!(
      first_name: 'Jane',
      last_name: 'Manager',
      email: 'jane@example.com',
      department: department,
      salary: 150_000,
      hire_date: Date.today - 730
    )
  end

  let!(:employee) do
    Employee.create!(
      first_name: 'John',
      last_name: 'Doe',
      email: 'john@example.com',
      department: department,
      manager: manager,
      salary: 100_000,
      hire_date: Date.today - 365
    )
  end

  # ========================================
  # EXERCISE 14: Test associations
  # ========================================
  # TODO: Uncomment after implementing associations
  # describe 'associations' do
  #   it 'belongs to a manager' do
  #     expect(employee.manager).to eq(manager)
  #   end
  #
  #   it 'has many subordinates' do
  #     expect(manager.subordinates).to include(employee)
  #   end
  # end

  # ========================================
  # EXERCISE 15: Test to_s method
  # ========================================
  # TODO: Uncomment after implementing to_s
  # describe '#to_s' do
  #   it 'returns last name comma first name' do
  #     expect(employee.to_s).to eq('Doe, John')
  #   end
  #
  #   it 'handles nil values gracefully' do
  #     emp = Employee.new(department: department, email: 'test@test.com')
  #     expect(emp.to_s).not_to raise_error
  #   end
  # end

  # ========================================
  # EXERCISE 17: Test managers scope
  # ========================================
  # TODO: Uncomment after implementing scope
  # describe '.managers' do
  #   it 'returns only employees who have subordinates' do
  #     result = Employee.managers
  #     expect(result).to include(manager)
  #     expect(result).not_to include(employee)
  #   end
  # end

  # ========================================
  # EXERCISE 18: Test high_earners scope
  # ========================================
  # TODO: Uncomment after implementing scope
  # describe '.high_earners' do
  #   it 'returns employees above salary threshold' do
  #     result = Employee.high_earners(120_000)
  #     expect(result).to include(manager)
  #     expect(result).not_to include(employee)
  #   end
  # end

  # ========================================
  # EXERCISE 20: Test search_by_name
  # ========================================
  # TODO: Uncomment after implementing method
  # describe '.search_by_name' do
  #   it 'finds by first name' do
  #     result = Employee.search_by_name('John')
  #     expect(result).to include(employee)
  #   end
  #
  #   it 'finds by last name' do
  #     result = Employee.search_by_name('Manager')
  #     expect(result).to include(manager)
  #   end
  #
  #   it 'is case insensitive' do
  #     result = Employee.search_by_name('john')
  #     expect(result).to include(employee)
  #   end
  # end

  # ========================================
  # EXERCISE 21: Test total_hours_allocated (RELOAD CHALLENGE)
  # ========================================
  # TODO: Uncomment after implementing method
  # describe '#total_hours_allocated' do
  #   let!(:project) { Project.create!(name: 'Project A', department: department, status: 'active', deadline: Date.today + 30) }
  #   let!(:assignment) { Assignment.create!(employee: employee, project: project, role: 'Developer', hours_allocated: 40, active: true) }
  #
  #   it 'returns sum of hours from assignments' do
  #     expect(employee.total_hours_allocated).to eq(40)
  #   end
  #
  #   # CRITICAL RELOAD TEST
  #   it 'reflects changes made via update_all (requires reload)' do
  #     # Simulate a bulk update that bypasses ActiveRecord callbacks
  #     Assignment.where(employee_id: employee.id).update_all(hours_allocated: 80)
  #
  #     # Without reload, employee won't see the change!
  #     # This is a common gotcha in production code
  #     employee.reload
  #
  #     expect(employee.total_hours_allocated).to eq(80)
  #   end
  #
  #   it 'returns 0 when employee has no assignments' do
  #     employee2 = Employee.create!(
  #       first_name: 'Test',
  #       last_name: 'User',
  #       email: 'test@example.com',
  #       department: department,
  #       salary: 90_000,
  #       hire_date: Date.today
  #     )
  #     expect(employee2.total_hours_allocated).to eq(0)
  #   end
  # end

  # ========================================
  # EXERCISE 22: Test project_count
  # ========================================
  # TODO: Uncomment after implementing method
  # describe '#project_count' do
  #   it 'returns number of distinct projects' do
  #     project1 = Project.create!(name: 'Project 1', department: department, status: 'active', deadline: Date.today + 30)
  #     project2 = Project.create!(name: 'Project 2', department: department, status: 'active', deadline: Date.today + 60)
  #
  #     Assignment.create!(employee: employee, project: project1, role: 'Developer', hours_allocated: 40, active: true)
  #     Assignment.create!(employee: employee, project: project2, role: 'Developer', hours_allocated: 20, active: true)
  #
  #     expect(employee.project_count).to eq(2)
  #   end
  # end
end
