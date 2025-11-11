require 'net/http'
require 'uri'

uri = URI('https://pokeapi.co/api/v2/pokemon/ditto/')

Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme =='https') do |http|
  request = Net::HTTP::Get.new(uri)
  response = http.request(request)

  puts "Response Code: #{response.code}"
  puts "Content-Type Header: #{response['Content-Type']}"
  puts "Response Body: #{response.body}"
end