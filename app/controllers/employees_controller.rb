class EmployeesController < ApplicationController
  def index
    render json: Employee.all
  end

  def create
    employee = Employee.new(employee_params)
    if employee.save
      render json: employee, status: :created
    else
      render json: { errors: employee.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    employee = Employee.find(params[:id])
    render json: employee
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Employee not found" }, status: :not_found
  end

  def update
    employee = Employee.find(params[:id])
    if employee.update(employee_params)
      render json: employee
    else
      render json: { errors: employee.errors.full_messages }, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Employee not found" }, status: :not_found
  end

  def destroy
    employee = Employee.find(params[:id])
    employee.destroy
    head :no_content
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Employee not found" }, status: :not_found
  end

  def salary
    employee = Employee.find(params[:id])
    render json: SalaryCalculator.new(employee).call
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Employee not found" }, status: :not_found
  end

  def metrics
    if params[:country]
      salaries = Employee.where(country: params[:country]).pluck(:salary)
      avg = salaries.any? ? salaries.sum / salaries.size.to_f : 0

      render json: {
        country: params[:country],
        min: salaries.min,
        max: salaries.max,
        avg: avg
      }

    elsif params[:job_title]
      salaries = Employee.where(job_title: params[:job_title]).pluck(:salary)
      avg = salaries.any? ? salaries.sum / salaries.size.to_f : 0

      render json: {
        job_title: params[:job_title],
        avg: avg
      }

    else
      render json: { error: "Specify country or job_title" }, status: :unprocessable_entity
    end
  end

  private

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
