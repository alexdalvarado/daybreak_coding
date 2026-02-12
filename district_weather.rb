require 'httparty'

class District
attr_reader :name, :city

def initialize (name, city)
    @name = name
    @city = city
end

end 

districts = [
    District.new("LAUSD","Los Angeles"),
    District.new("Boulder Valley","Boulder"),
    District.new("Houston ISD","Houston"),
]

districts.each do |district| 
    response = HTTParty.get("https://wttr.in/#{district.city.gsub(' ', '+')}?format=j1")
        if response["current_condition"][0]["temp_F"].to_i < 32 
            puts "#{district.city} - cold weather alert, #{response["current_condition"][0]["temp_F"]}F"
        else
            puts "#{district.city} current temp: #{response["current_condition"][0]["temp_F"]}F"
        end
    end

