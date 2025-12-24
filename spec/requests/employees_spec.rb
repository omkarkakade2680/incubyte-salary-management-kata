require 'rails_helper'

RSpec.describe "Employees API", type: :request do
  it "creates an employee" do
    post "/employees", params: {
      full_name: "Omkar Kakade",
      job_title: "Software Engineer",
      country: "India",
      salary: 120000
    }

    expect(response).to have_http_status(:created)
  end
end
