City.destroy_all
Doctor.destroy_all
Patient.destroy_all
Appointment.destroy_all
Specialty.destroy_all

paris = City.create!(name: "Paris")

cardio = Specialty.create!(name: "Cardiologie")
derma = Specialty.create!(name: "Dermatologie")

doc1 = Doctor.create!(first_name: "Jean", last_name: "Dupont", zip_code: "75001", city: paris)
doc2 = Doctor.create!(first_name: "Alice", last_name: "Martin", zip_code: "75002", city: paris)

doc1.specialties << cardio
doc2.specialties << derma

pat1 = Patient.create!(first_name: "Claire", last_name: "Durand", city: paris)
pat2 = Patient.create!(first_name: "Paul", last_name: "Lemoine", city: paris)

Appointment.create!(date: DateTime.now + 1.day, doctor: doc1, patient: pat1, city: paris)
Appointment.create!(date: DateTime.now + 2.days, doctor: doc2, patient: pat2, city: paris)
