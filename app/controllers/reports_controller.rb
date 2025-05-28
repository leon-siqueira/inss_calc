class ReportsController < ApplicationController
  before_action :authenticate_user!

  def index
    # Group employees data for different charts
    all_employees = Employee.all.to_a

    # Calculate count by department with a default for no employees
    @employees_count = all_employees.size
    @employees_with_documents_count = Employee.joins(:documents).distinct.count
    @employees_with_contacts_count = Employee.joins(:contacts).distinct.count

    # Salary by age groups
    @salary_by_age = salary_by_age_group(all_employees)

    @salary_by_state = salary_by_state

    # Discount by salary range
    @employees_for_discount_chart = all_employees.map do |e|
      { salary: e.salary, discount: e.discount }
    end
  end

  private

  def salary_by_age_group(employees)
    # Define age groups in the correct order
    ordered_age_groups = [
      "Até 20 anos",
      "21-30 anos",
      "31-40 anos",
      "41-50 anos",
      "51-60 anos",
      "60+ anos"
    ]

    # Group employees by age
    age_groups = employees.group_by { |e| calculate_age_group(e.dob) }

    # Create result with all age groups, calculating average salary where data exists
    salary_by_age = ordered_age_groups.each_with_object({}) do |group, result|
      group_employees = age_groups[group] || []
      result[group] = group_employees.empty? ? 0 : (group_employees.sum(&:salary) / group_employees.size).round(2)
    end

    salary_by_age
  end

  def calculate_age_group(dob)
    return "Desconhecido" unless dob

    age = ((Time.zone.now - dob.to_time) / 1.year.seconds).floor

    case age
    when 0..20
      "Até 20 anos"
    when 21..30
      "21-30 anos"
    when 31..40
      "31-40 anos"
    when 41..50
      "41-50 anos"
    when 51..60
      "51-60 anos"
    else
      "60+ anos"
    end
  end

  def salary_by_state
    # Group employees by state and calculate average salary

    employee_with_state = Employee.joins(:addresses)
                                  .select("employees.salary, addresses.state")
                                  .where("addresses.state IS NOT NULL")

    result = employee_with_state.group_by { |e| e.state }
                                .transform_values { |employees| (employees.sum(&:salary) / employees.size).round(2) }

    result
  end
end
