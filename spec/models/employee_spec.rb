require 'rails_helper'

RSpec.describe Employee, type: :model do
  it "is valid with valid attributes" do
    employee = Employee.new(
      full_name: "Omkar Kakade",
      job_title: "Software Engineer",
      country: "India",
      salary: 120000
    )

    expect(employee).to be_valid
  end

  it "is invalid without a full_name" do
    employee = Employee.new(
      job_title: "Software Engineer",
      country: "India",
      salary: 120000
    )

    expect(employee).not_to be_valid
  end

  it "is invalid without a salary" do
    employee = Employee.new(
      full_name: "Omkar Kakade",
      job_title: "Software Engineer",
      country: "India"
    )

    expect(employee).not_to be_valid
  end
end
