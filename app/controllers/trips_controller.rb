class TripsController < ApplicationController
  # Require login for creating trips
  before_action :require_login, only: %i[new create edit update destroy]
  before_action :set_trip, only: %i[show edit update destroy]

  def index
    @trips = Trip.all
  end

  def show
  end

  def new
    @trip = Trip.new
  end

  def create
    @trip = Trip.new(trip_params)
    if @trip.save
      redirect_to @trip
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @trip.update(trip_params)
      redirect_to @trip, notice: 'Trip was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @trip.destroy
    redirect_to trips_url, notice: 'Trip was successfully deleted.'
  end

  private

  def set_trip
    @trip = Trip.find(params[:id])
  end

  def trip_params
    params.require(:trip).permit(:name, :start_date, :end_date, :participants)
  end

  # Redirects to login if not authenticated
  def require_login
    return if logged_in?

    redirect_to login_path, alert: 'You must be logged in to do that'
  end
end
