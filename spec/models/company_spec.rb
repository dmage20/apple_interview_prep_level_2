require 'rails_helper'

RSpec.describe Company, type: :model do
  # Test data setup
  let!(:tech_company) do
    Company.create!(
      name: 'TechCorp',
      industry: 'Technology',
      revenue: 1_000_000,
      active: true
    )
  end

  let!(:finance_company) do
    Company.create!(
      name: 'FinanceInc',
      industry: 'Finance',
      revenue: 500_000,
      active: true
    )
  end

  let!(:inactive_company) do
    Company.create!(
      name: 'OldCorp',
      industry: 'Manufacturing',
      revenue: 100_000,
      active: false
    )
  end

  let!(:engineering_dept) do
    Department.create!(
      name: 'Engineering',
      company: tech_company,
      budget: 200_000
    )
  end

  let!(:sales_dept) do
    Department.create!(
      name: 'Sales',
      company: tech_company,
      budget: 100_000
    )
  end

  let!(:employee1) do
    Employee.create!(
      first_name: 'John',
      last_name: 'Doe',
      email: 'john@example.com',
      department: engineering_dept,
      salary: 100_000,
      hire_date: Date.today - 365
    )
  end

  # ========================================
  # EXERCISE 1 & 8: Test associations
  # ========================================
  # TODO: Uncomment these tests after implementing associations
  # describe 'associations' do
  #   it 'has many departments' do
  #     expect(tech_company.departments).to include(engineering_dept, sales_dept)
  #   end
  #
  #   it 'has many employees through departments' do
  #     expect(tech_company.employees).to include(employee1)
  #   end
  # end

  # ========================================
  # EXERCISE 2: Test to_s method
  # ========================================
  # TODO: Uncomment after implementing to_s
  # describe '#to_s' do
  #   it 'returns name with industry in parentheses' do
  #     expect(tech_company.to_s).to eq('TechCorp (Technology)')
  #   end
  #
  #   it 'handles nil name gracefully' do
  #     company = Company.new(industry: 'Tech')
  #     expect(company.to_s).not_to raise_error
  #   end
  #
  #   it 'handles nil industry gracefully' do
  #     company = Company.new(name: 'Test')
  #     expect(company.to_s).not_to raise_error
  #   end
  # end

  # ========================================
  # EXERCISE 3: Test active scope
  # ========================================
  # TODO: Uncomment after implementing scope
  # describe '.active' do
  #   it 'returns only active companies' do
  #     result = Company.active
  #     expect(result).to include(tech_company, finance_company)
  #     expect(result).not_to include(inactive_company)
  #   end
  # end

  # ========================================
  # EXERCISE 4: Test high_revenue scope
  # ========================================
  # TODO: Uncomment after implementing scope
  # describe '.high_revenue' do
  #   it 'returns companies above threshold' do
  #     result = Company.high_revenue(600_000)
  #     expect(result).to include(tech_company)
  #     expect(result).not_to include(finance_company, inactive_company)
  #   end
  #
  #   it 'includes companies equal to threshold' do
  #     result = Company.high_revenue(1_000_000)
  #     expect(result).to include(tech_company)
  #   end
  # end

  # ========================================
  # EXERCISE 5: Test with_departments_count (Advanced Join)
  # ========================================
  # TODO: Uncomment after implementing method
  # describe '.with_departments_count' do
  #   it 'includes departments_count attribute' do
  #     result = Company.with_departments_count.find(tech_company.id)
  #     expect(result.departments_count).to eq(2)
  #   end
  #
  #   it 'returns 0 for companies with no departments' do
  #     result = Company.with_departments_count.find(finance_company.id)
  #     expect(result.departments_count).to eq(0)
  #   end
  # end

  # ========================================
  # EXERCISE 6: Test total_employees (Critical: Reload pattern)
  # ========================================
  # TODO: Uncomment after implementing method
  # describe '#total_employees' do
  #   it 'returns correct count of employees' do
  #     expect(tech_company.total_employees).to eq(1)
  #   end
  #
  #   # CRITICAL RELOAD TEST: This tests understanding of reload
  #   it 'reflects changes made via update_all (requires reload)' do
  #     # This is a tricky scenario - new employees added via SQL
  #     3.times do |i|
  #       Employee.create!(
  #         first_name: "Employee#{i}",
  #         last_name: "Test",
  #         email: "emp#{i}@example.com",
  #         department: engineering_dept,
  #         salary: 80_000,
  #         hire_date: Date.today
  #       )
  #     end
  #
  #     # The company object won't know about new employees without reload
  #     # Students often forget this!
  #     tech_company.reload
  #     expect(tech_company.total_employees).to eq(4)
  #   end
  # end

  # ========================================
  # EXERCISE 7: Test average_department_budget
  # ========================================
  # TODO: Uncomment after implementing method
  # describe '#average_department_budget' do
  #   it 'calculates average budget correctly' do
  #     # Engineering: 200,000, Sales: 100,000
  #     expect(tech_company.average_department_budget).to eq(150_000)
  #   end
  #
  #   it 'returns 0 for companies with no departments' do
  #     expect(finance_company.average_department_budget).to eq(0)
  #   end
  # end
end
