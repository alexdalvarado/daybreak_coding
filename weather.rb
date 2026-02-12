require 'httparty'

response = HTTParty.get("https://wttr.in/Boulder?format=j1")
puts response["current_condition"][0]["temp_F"]

