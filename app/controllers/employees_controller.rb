class EmployeesController < ApplicationController
	def create
			Employee.create!(employee_params)
			render json: {}, status: :created
	end

	private

	def employee_params
			params.permit(:full_name, :job_title, :country, :salary)
	end
end
  