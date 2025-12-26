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
	

  private

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
