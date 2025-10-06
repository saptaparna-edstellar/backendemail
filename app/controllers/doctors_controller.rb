class DoctorsController < ApplicationController
  before_action :authorize_doctor

  def appointments
    render json: current_user.appointments_as_doctor
  end

  def accept
    appointment = Appointment.find(params[:id])
    if appointment.update(status: "accepted")
      # ✅ Send email only when doctor accepts
      AppointmentMailer.appointment_accepted(appointment).deliver_now
      render json: appointment
    else
      render json: { error: appointment.errors.full_messages }, status: 400
    end
  end

  def cancel
    appointment = Appointment.find(params[:id])
    if appointment.date > 4.hours.from_now
      appointment.update(status: "cancelled")
      AppointmentMailer.appointment_cancelled(appointment).deliver_now
      render json: appointment
    else
      render json: { error: "Cannot cancel less than 4 hours before appointment" }, status: 400
    end
  end

  private

  def authorize_doctor
    render json: { error: "Unauthorized" }, status: :unauthorized unless current_user&.role == "doctor"
  end

  def current_user
    token = request.headers['Authorization']&.split(' ')&.last
    decoded = JWT.decode(token, Rails.application.secret_key_base)[0] rescue nil
    User.find_by(id: decoded["user_id"])
  end
end
