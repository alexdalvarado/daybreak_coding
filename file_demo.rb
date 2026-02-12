require 'json'

patients = [
  { name: "Enzo", status: "active" },
  { name: "Liv", status: "discharged" }
]

File.write("patients.json", JSON.pretty_generate(patients))
puts "Saved!"
