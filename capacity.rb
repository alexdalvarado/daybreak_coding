class Clinician
attr_reader :name, :state

def initialize (name, state, caseload)
    @name = name
    @state = state
    @caseload = caseload
end

def has_capacity?
    @caseload < 25
end

def accepts_cybhi?
    @state == "CA"
end


def has_CYBHI_capacity?
    if has_capacity? && accepts_cybhi?
    puts "#{@name} is available for CYBHI patients "
    end
end
end

clinicians = [
    Clinician.new("Enzo","CA",19),
    Clinician.new("Alex","TX",26),
    Clinician.new("Liv","CA",26),
]


clinicians.each do |clinician|
    clinician.has_CYBHI_capacity?
end





