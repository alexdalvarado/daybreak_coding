require 'sinatra'
require 'json'

class Patient
    attr_reader :name, :status

    def initialize(name, status)
        @name = name
        @status = status
    end
  
    def to_hash
    { name: @name, status: @status }
    end
end


get '/' do
  "Hello from Daybreak"
end

get '/patients' do
  content_type :json
  
    patients = [
    Patient.new("Enzo","Active"),
    Patient.new("Alex","Discharged"),
    Patient.new("Liv","Active"),
    ]

    patient_data = []

    patients.each do |patient|
    patient_data.push(patient.to_hash)
    end

    patient_data.to_json

end


get '/patients/:name' do
  content_type :json

  patients = [
    Patient.new("Enzo", "Active"),
    Patient.new("Alex", "Discharged"),
    Patient.new("Liv", "Active"),
  ]

  found = nil
  patients.each do |patient|
    if patient.name == params[:name]
      found = patient
    end
  end

  if found
    found.to_hash.to_json
  else
    { error: "Patient not found" }.to_json
  end
end