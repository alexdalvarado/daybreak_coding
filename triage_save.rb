require 'json'

class Patient
    attr_reader :name, :temp, :status

    def initialize(name, temp, status)
        @name = name
        @temp = temp
        @status = status
    end


def to_hash
  { name: @name, temp: @temp, status: @status }
end

end

patients = [
    Patient.new("Enzo",92,"Active"),
    Patient.new("Alex",105,"Discharged"),
    Patient.new("Liv",98,"Active"),
]

patient_data = []

patients.each do |patient|
    patient_data.push(patient.to_hash)
end

File.write("triage_output.json", JSON.pretty_generate(patient_data))
puts "Saved!"