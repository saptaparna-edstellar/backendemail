class Appointment < ApplicationRecord
  belongs_to :doctor, class_name: 'User'
  belongs_to :patient, class_name: 'User'
  belongs_to :hospital

  validates :date, presence: true
  validate :appointment_time_valid, on: :create
   validate :one_appointment_per_patient_per_hospital, on: :create

  def appointment_time_valid
    if date.present? && date < 1.day.from_now
      errors.add(:date, "Appointments must be booked at least 1 day in advance")
    end
  end
 def one_appointment_per_patient_per_hospital
    if Appointment.exists?(patient_id: patient_id, hospital_id: hospital_id)
      errors.add(:base, "You can only book one appointment per hospital")
    end
  end
end
