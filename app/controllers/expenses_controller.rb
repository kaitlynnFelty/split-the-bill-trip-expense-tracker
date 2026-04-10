class ExpensesController < ApplicationController
  before_action :set_trip
  before_action :set_expense, only: [:show, :edit, :update, :destroy]

  def index
    @expenses = @trip.expenses.order(created_at: :desc)
  end

  def show
  end

  def new
    @expense = @trip.expenses.new
  end

  def create
    @expense = @trip.expenses.new(expense_params)
    # Convert shared_with array to comma-separated string
    @expense.shared_with = params[:expense][:shared_with]&.reject(&:empty?)&.join(", ")
    if @expense.save
      redirect_to @trip, notice: 'Expense was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    # Convert shared_with array to comma-separated string
    expense_data = expense_params
    expense_data[:shared_with] = params[:expense][:shared_with]&.reject(&:empty?)&.join(", ")
    if @expense.update(expense_data)
      redirect_to @trip, notice: 'Expense was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @expense.destroy
    redirect_to @trip, notice: 'Expense was successfully deleted.'
  end

  private

  def set_trip
    @trip = Trip.find(params[:trip_id])
  end

  def set_expense
    @expense = @trip.expenses.find(params[:id])
  end

  def expense_params
    params.require(:expense).permit(:description, :amount, :paid_by, shared_with: [])
  end
end
