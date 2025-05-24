# Module for calculating INSS discount based on salary
# As per Brazilian legislation, the INSS discount is calculated using progressive rates
require "bigdecimal"

module InssDiscount
  # Convert all values to BigDecimal for precise calculations

  # Those are values before 2025 adjustment
  SALARY_RANGES = [
    { limit: BigDecimal("1412.00"), rate: BigDecimal("0.075") },
    { limit: BigDecimal("2666.68"), rate: BigDecimal("0.09") },
    { limit: BigDecimal("4000.03"), rate: BigDecimal("0.12") },
    { limit: BigDecimal("7786.02"), rate: BigDecimal("0.14") }
  ].freeze # TODO: move those values to a config file, allow them to be changed and added

  # Maximum contribution ceiling
  MAX_CONTRIBUTION = BigDecimal("908.85")

  def self.calculate(salary)
    # Convert input to BigDecimal
    salary_bd = BigDecimal(salary.to_s)
    return BigDecimal("0") if salary_bd <= BigDecimal("0")

    # If salary exceeds the maximum limit, apply the ceiling
    
    return MAX_CONTRIBUTION if salary_bd > SALARY_RANGES.last[:limit]

    total_discount = BigDecimal("0")
    previous_limit = BigDecimal("0")

    SALARY_RANGES.each do |range|
      if salary_bd <= range[:limit]
        # Calculate discount for the remaining part of the salary
        total_discount += (salary_bd - previous_limit) * range[:rate]
        break
      else
        # Calculate discount for this complete range
        total_discount += (range[:limit] - previous_limit) * range[:rate]
        previous_limit = range[:limit]
      end
    end

    # Return the result with 2 decimal places
    total_discount.round(2)
  end
end
