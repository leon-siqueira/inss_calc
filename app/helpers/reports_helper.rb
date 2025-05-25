module ReportsHelper
  def calculate_salary_tiers(employees_data)
    return {} if employees_data.empty?

    tier1 = employees_data.count { |e| e[:salary] <= 1412.00 }
    tier2 = employees_data.count { |e| e[:salary] > 1412.00 && e[:salary] <= 2666.68 }
    tier3 = employees_data.count { |e| e[:salary] > 2666.68 && e[:salary] <= 4000.03 }
    tier4 = employees_data.count { |e| e[:salary] > 4000.03 && e[:salary] <= 7786.02 }
    tier5 = employees_data.count { |e| e[:salary] > 7786.02 }

    {
      "Até R$ 1.412,00 (7,5%)" => tier1,
      "R$ 1.412,01 - R$ 2.666,68 (9%)" => tier2,
      "R$ 2.666,69 - R$ 4.000,03 (12%)" => tier3,
      "R$ 4.000,04 - R$ 7.786,02 (14%)" => tier4,
      "Acima de R$ 7.786,02" => tier5
    }
  end

  def calculate_discount_progression
    # Create a simulation of salary ranges and their respective discounts
    max_salary = Employee.max_salary.is_a?(BigDecimal) ? Employee.max_salary : 10000
    max_salary = max_salary > 10000 ? max_salary : 10000
    salary_range = (1000..max_salary).step(250).to_a
    discount_data = {}

    salary_range.each do |salary|
      # These are the same calculations from the INSS discount module
      discount = 0
      remaining_salary = salary

      # First tier: up to 1412.00 - 7.5%
      tier1_limit = 1412.00
      if remaining_salary > 0
        tier1_value = [ remaining_salary, tier1_limit ].min
        discount += tier1_value * 0.075
        remaining_salary -= tier1_value
      end

      # Second tier: from 1412.01 to 2666.68 - 9%
      tier2_limit = 2666.68 - 1412.00
      if remaining_salary > 0
        tier2_value = [ remaining_salary, tier2_limit ].min
        discount += tier2_value * 0.09
        remaining_salary -= tier2_value
      end

      # Third tier: from 2666.69 to 4000.03 - 12%
      tier3_limit = 4000.03 - 2666.68
      if remaining_salary > 0
        tier3_value = [ remaining_salary, tier3_limit ].min
        discount += tier3_value * 0.12
        remaining_salary -= tier3_value
      end

      # Fourth tier: from 4000.04 to 7786.02 - 14%
      tier4_limit = 7786.02 - 4000.03
      if remaining_salary > 0
        tier4_value = [ remaining_salary, tier4_limit ].min
        discount += tier4_value * 0.14
        remaining_salary -= tier4_value
      end

      # Maximum contribution
      discount = [ discount, 1305.92 ].min

      discount_data[salary] = (discount / salary * 100).round(2)
    end

    discount_data
  end

  def calculate_statistics(employees_data)
    salaries = employees_data.map { |e| e[:salary] }
    discounts = employees_data.map { |e| e[:discount] }
    total_employees = employees_data.size

    avg_salary = salaries.sum / total_employees rescue 0
    avg_discount = discounts.sum / total_employees rescue 0
    max_salary = salaries.max || 0
    max_discount = discounts.max || 0
    min_salary = salaries.min || 0
    min_discount = discounts.min || 0
    avg_percentage = (avg_discount / avg_salary) * 100 rescue 0

    {
      total_employees: total_employees,
      avg_salary: avg_salary,
      avg_discount: avg_discount,
      max_salary: max_salary,
      max_discount: max_discount,
      min_salary: min_salary,
      min_discount: min_discount,
      avg_percentage: avg_percentage
    }
  end
end
