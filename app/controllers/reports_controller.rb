class ReportsController < ApplicationController
  before_action :authenticate_user!

  def index
    # Group employees data for different charts

    # Salary by age groups
    age_groups = Employee.all.group_by { |e| calculate_age_group(e.dob) }
    @salary_by_age = age_groups.transform_values { |employees| employees.sum(&:salary) / employees.size }

    # Salary by state
    states = Employee.joins(:addresses)
                    .select("employees.*, addresses.state")
                    .where("addresses.state IS NOT NULL")

    @salary_by_state = states.group_by { |e| e.state }
                            .transform_values { |employees| employees.sum(&:salary) / employees.size }

    # Discount by salary range
    @employees_for_discount_chart = Employee.all.map do |e|
      { salary: e.salary.to_f, discount: e.discount.to_f }
    end
  end

  private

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
      "Acima de 60 anos"
    end
  end
end
