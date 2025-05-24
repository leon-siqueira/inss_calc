class CalculateInssDiscountJob < ApplicationJob
  queue_as :default

  # As per requirement 2.5.3
  def perform(employee)
    # Read employee's salary and convert to BigDecimal for precision
    salary = BigDecimal(employee.salary.to_s)

    # Calculate discount using InssDiscount module
    discount = InssDiscount.calculate(salary)

    # Save it to the DB
    employee.update_column(:discount, discount)

    # Log the calculation for auditing purposes
    Rails.logger.info "INSS discount calculated for employee ##{employee.id}: #{discount} (salary: #{salary})"
  end
end
