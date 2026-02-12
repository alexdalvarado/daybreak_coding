require 'httparty'

response = HTTParty.get("https://dogapi.dog/api/v2/facts")
puts response["data"][0]["attributes"]["body"]