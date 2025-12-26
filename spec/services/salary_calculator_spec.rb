require 'rails_helper'

RSpec.describe SalaryCalculator do
  let(:employee_india) { Employee.create!(full_name: "Omkar", job_title: "Dev", country: "India", salary: 50000) }
  let(:employee_us) { Employee.create!(full_name: "John", job_title: "Dev", country: "United States", salary: 70000) }
  let(:employee_other) { Employee.create!(full_name: "Alice", job_title: "Dev", country: "Germany", salary: 60000) }

  describe "#call" do
    it "calculates net salary for India" do
      result = SalaryCalculator.new(employee_india).call
      expect(result[:deductions]).to eq(5000)
      expect(result[:net_salary]).to eq(45000)
    end

    it "calculates net salary for US" do
      result = SalaryCalculator.new(employee_us).call
      expect(result[:deductions]).to eq(8400)
      expect(result[:net_salary]).to eq(61600)
    end

    it "calculates net salary for other countries" do
      result = SalaryCalculator.new(employee_other).call
      expect(result[:deductions]).to eq(0)
      expect(result[:net_salary]).to eq(60000)
    end
  end
end
