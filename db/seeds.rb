
# Clear existing data
Appointment.destroy_all
Hospital.destroy_all
User.destroy_all

# Create hospitals
hospital1 = Hospital.create!(name: "City Hospital", address: "123 Main St")
hospital2 = Hospital.create!(name: "Green Valley Hospital", address: "456 Green Rd")

# Create doctors (role = doctor)
doctor1 = User.create!(name: "Dr. Smith", email: "drsmith@example.com", password: "123456", role: "doctor")
doctor2 = User.create!(name: "Dr. Jones", email: "drjones@example.com", password: "123456", role: "doctor")

# Create patients (role = patient)
patient1 = User.create!(name: "Alice", email: "saptaparnabhattacharjee33@gmail.com", password: "123456", role: "patient")
patient2 = User.create!(name: "Bob", email: "bob@example.com", password: "123456", role: "patient")

puts "Seed data created!"
