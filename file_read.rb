require 'json'

data = File.read("patients.json")
patients = JSON.parse(data)

patients.each do |patient|
    if patient["status"] == "active"
        puts patient["name"]
    end
end

