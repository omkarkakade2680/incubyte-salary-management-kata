require 'rails_helper'
require 'salary_calculator'

RSpec.describe SalaryCalculator do
  let(:india_employee) { Employee.create!(full_name: "Omkar", job_title: "Dev", country: "India", salary: 50000) }
  let(:us_employee) { Employee.create!(full_name: "John", job_title: "Dev", country: "United States", salary: 70000) }
  let(:other_employee) { Employee.create!(full_name: "Alice", job_title: "QA", country: "Canada", salary: 60000) }

  it "calculates salary with India TDS" do
    result = SalaryCalculator.new(india_employee).call
    expect(result[:deductions]).to eq(5000)
    expect(result[:net_salary]).to eq(45000)
  end

  it "calculates salary with US TDS" do
    result = SalaryCalculator.new(us_employee).call
    expect(result[:deductions]).to eq(8400)
    expect(result[:net_salary]).to eq(61600)
  end

  it "calculates salary with no deductions for other countries" do
    result = SalaryCalculator.new(other_employee).call
    expect(result[:deductions]).to eq(0)
    expect(result[:net_salary]).to eq(60000)
  end
end
