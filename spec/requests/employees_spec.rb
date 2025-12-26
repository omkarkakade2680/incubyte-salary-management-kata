require 'rails_helper'

RSpec.describe "Employees API", type: :request do
  describe "POST /employees" do
    it "creates an employee" do
      post "/employees", params: {
        employee: { full_name: "Omkar Umesh Kakade", job_title: "Dev", country: "India", salary: 50000 }
      }

      expect(response).to have_http_status(:created)
      expect(Employee.last.full_name).to eq("Omkar Umesh Kakade")
    end
  end

  describe "GET /employees" do
    it "returns all employees" do
      Employee.create!(full_name: "Omkar", job_title: "Dev", country: "India", salary: 50000)
      Employee.create!(full_name: "John", job_title: "Dev", country: "United States", salary: 70000)

      get "/employees"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(2)
    end
  end

  describe "GET /employees/:id" do
    it "returns a single employee" do
      emp = Employee.create!(full_name: "Omkar", job_title: "Dev", country: "India", salary: 50000)
      get "/employees/#{emp.id}"
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["full_name"]).to eq("Omkar")
    end
  end
  
  describe "PATCH /employees/:id" do
    it "updates an employee" do
      emp = Employee.create!(full_name: "Omkar", job_title: "Dev", country: "India", salary: 50000)
      patch "/employees/#{emp.id}", params: { employee: { salary: 60000 } }
      expect(response).to have_http_status(:ok)
      expect(emp.reload.salary).to eq(60000)
    end
  end
  
  describe "DELETE /employees/:id" do
    it "deletes an employee" do
      emp = Employee.create!(full_name: "Omkar", job_title: "Dev", country: "India", salary: 50000)
      expect {
        delete "/employees/#{emp.id}"
      }.to change(Employee, :count).by(-1)
      expect(response).to have_http_status(:no_content)
    end
  end

  describe "GET /employees/:id/salary" do
    it "returns salary calculation" do
      emp = Employee.create!(full_name: "Omkar", job_title: "Dev", country: "India", salary: 50000)
      get "/employees/#{emp.id}/salary"
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["net_salary"]).to eq(45000)
    end
  end

  describe "GET /employees/metrics" do
    before do
      Employee.create!(full_name: "Omkar", job_title: "Dev", country: "India", salary: 50000)
      Employee.create!(full_name: "John", job_title: "Dev", country: "India", salary: 70000)
      Employee.create!(full_name: "Alice", job_title: "QA", country: "United States", salary: 60000)
    end
  
    it "returns metrics by country" do
      get "/employees/metrics", params: { country: "India" }
      json = JSON.parse(response.body)
      expect(json["min"]).to eq(50000)
      expect(json["max"]).to eq(70000)
      expect(json["avg"]).to eq(60000)
    end
  
    it "returns metrics by job_title" do
      get "/employees/metrics", params: { job_title: "Dev" }
      json = JSON.parse(response.body)
      expect(json["avg"]).to eq(60000)
    end
  end
end
