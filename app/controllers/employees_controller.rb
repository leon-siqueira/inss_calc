class EmployeesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_employee, only: [ :show, :edit, :update, :destroy, :recalculate ]

  def index
    @employees = Employee.includes(:documents, :contacts, :addresses)
                         .order(created_at: :desc)
                         .page(params[:page])
                         .per(5) # As specified in requirement 1.1
  end

  def show
    # Used for showing employee details in a modal
    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end

  def new
    @employee = Employee.new
    @employee.addresses.build
    @employee.contacts.build
    @employee.documents.build
  end

  def edit
  end

  def create
    @employee = Employee.new(employee_params)
    @employee.discount = 0 # As per requirement 2.5.1

    respond_to do |format|
      if @employee.save
        # Requirement 2.5.2: Call job to calculate discount
        CalculateInssDiscountJob.perform_later(@employee)

        format.html { redirect_to employees_path, notice: "Funcionário criado com sucesso." }
        format.turbo_stream do
          @close = true
          @notification = { type: "success", message: "Funcionário criado com sucesso." }
          render :new, status: :created
        end
      else
        format.html { render :new, status: :unprocessable_entity }
        format.turbo_stream { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @employee.update(employee_params)
        # Recalculate discount after update
        CalculateInssDiscountJob.perform_later(@employee)

        format.html { redirect_to employees_path, notice: "Funcionário atualizado com sucesso." }
        format.turbo_stream do
          @has_employee_changed = @employee.saved_changes?
          @close = true
          @notification = { type: :success, message: "Funcionário atualizado com sucesso." }
          render :edit, status: :ok
        end
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.turbo_stream do
          render :edit, status: :unprocessable_entity
        end
      end
    end
  end

  def destroy
    @employee.destroy

    respond_to do |format|
      format.html { redirect_to employees_path, notice: "Funcionário excluído com sucesso." }
      format.turbo_stream { flash.now[:notice] = "Funcionário excluído com sucesso." }
    end
  end

  def calculate_discount
    # Endpoint for async calculation as per requirement 2.4
    # This doesn't need an employee record, just calculates based on salary value
    salary = BigDecimal(params[:salary].to_s)
    discount = InssDiscount.calculate(salary)

    render json: { discount: discount.to_f }
  end

  def recalculate
    # Manually trigger recalculation as per requirement 3.3
    CalculateInssDiscountJob.perform_later(@employee)

    respond_to do |format|
      format.html { redirect_to employees_path, notice: "Recálculo do desconto INSS iniciado." }
      format.turbo_stream do
        @notification = { type: :info, message: "Recálculo do desconto INSS requisitado." }
        render :recalculate, status: :ok
      end
    end
  end

  private
    def set_employee
      @employee = Employee.find(params[:id])
    end

    def employee_params
      params.require(:employee).permit(
        :name, :dob, :salary,
        addresses_attributes: [ :id, :street, :number, :neighborhood, :city, :state, :country, :zip, :_destroy ],
        contacts_attributes: [ :id, :contact_type, :value, :_destroy ],
        documents_attributes: [ :id, :doc_type, :number, :_destroy ]
      )
    end
end
