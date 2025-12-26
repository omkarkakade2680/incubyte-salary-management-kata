require 'rails_helper'

RSpec.describe Employee, type: :model do
  describe "validations" do
    it "requires full_name, job_title, country and salary" do
      employee = Employee.new
      expect(employee.valid?).to be_falsey
      expect(employee.errors[:full_name]).to include("can't be blank")
      expect(employee.errors[:job_title]).to include("can't be blank")
      expect(employee.errors[:country]).to include("can't be blank")
      expect(employee.errors[:salary]).to include("is not a number")
    end
  end

  describe "creating a valid employee" do
    it "creates an employee successfully" do
      emp = Employee.create!(full_name: "Omkar", job_title: "Dev", country: "India", salary: 50000)
      expect(Employee.all).to include(emp)
    end
  end
end
