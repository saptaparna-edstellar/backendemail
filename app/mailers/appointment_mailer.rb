class AppointmentMailer < ApplicationMailer
  default from: "saptaparna.b@edstellar.com"   # sender email

  # Helper to format appointment time in IST
  private def formatted_time(appointment)
    appointment.date.in_time_zone('Asia/Kolkata').strftime('%d-%m-%Y %H:%M')
  end

  def appointment_booked(appointment)
    @appointment = appointment

    Rails.logger.info "📨 [BOOKED] Preparing email..."
    Rails.logger.info "From: #{default_params[:from]}"
    Rails.logger.info "To: #{@appointment.patient.email}"
    Rails.logger.info "Subject: Appointment booked at #{@appointment.hospital.name}"
    Rails.logger.info "Body Preview: Patient #{@appointment.patient.name} booked appointment with Dr. #{@appointment.doctor.name} on #{formatted_time(@appointment)}"

    mail(
      to: @appointment.patient.email,
      subject: "Appointment booked at #{@appointment.hospital.name}"
    )
  end

  def appointment_accepted(appointment)
    @appointment = appointment

    Rails.logger.info "📨 [ACCEPTED] Preparing email..."
    Rails.logger.info "From: #{default_params[:from]}"
    Rails.logger.info "To: #{@appointment.patient.email}"
    Rails.logger.info "Subject: Your appointment was accepted by Dr. #{@appointment.doctor.name}"
    Rails.logger.info "Body Preview: Hello #{@appointment.patient.name}, your appointment with Dr. #{@appointment.doctor.name} on #{formatted_time(@appointment)} has been ACCEPTED."

    mail(
      to: @appointment.patient.email,
      subject: "Your appointment was accepted by Dr. #{@appointment.doctor.name}"
    )
  end

  def appointment_cancelled(appointment)
    @appointment = appointment

    Rails.logger.info "📨 [CANCELLED] Preparing email..."
    Rails.logger.info "From: #{default_params[:from]}"
    Rails.logger.info "To: #{@appointment.patient.email}"
    Rails.logger.info "Subject: Your appointment was cancelled"
    Rails.logger.info "Body Preview: Hello #{@appointment.patient.name}, your appointment on #{formatted_time(@appointment)} was CANCELLED by Dr. #{@appointment.doctor.name}"

    mail(
      to: @appointment.patient.email,
      subject: "Your appointment was cancelled"
    )
  end
end
