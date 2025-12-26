class SalaryCalculator
    DEDUCTIONS = {
      "India" => 0.10,
      "United States" => 0.12
    }.freeze
  
    def initialize(employee)
      @employee = employee
    end
  
    def call
      rate = DEDUCTIONS.fetch(@employee.country, 0)
      deduction = (@employee.salary * rate).round
      {
        gross_salary: @employee.salary,
        deductions: deduction,
        net_salary: @employee.salary - deduction
      }
    end
  end
  