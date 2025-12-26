require 'rails_helper'

RSpec.describe "Employees API", type: :request do
  describe "POST /employees" do
    it "creates an employee" do
      expect {
        post "/employees", params: {
          full_name: "Omkar Kakade",
          job_title: "Software Engineer",
          country: "India",
          salary: 120000
        }
      }.to change(Employee, :count).by(1)

      expect(response).to have_http_status(:created)
    end
  end
end
