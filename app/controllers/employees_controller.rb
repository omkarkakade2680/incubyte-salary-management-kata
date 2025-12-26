class EmployeesController < ApplicationController
  def create
      Employee.create!(employee_params)
      render json: {}, status: :created
  end

  def index
    render json: Employee.all, status: :ok
  end

  private

  def employee_params
      params.permit(:full_name, :job_title, :country, :salary)
  end
end
