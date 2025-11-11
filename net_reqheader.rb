require 'net/http'
require 'uri'

uri = URI('https://api.github.com/zen') # A simple GitHub API endpoint that returns a phrase

Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == 'https') do |http|
  request = Net::HTTP::Get.new(uri)

  # Add custom headers to the request
  # It's good practice to set a User-Agent when interacting with public APIs.
  request['User-Agent'] = 'Ruby Net::HTTP Client Course/1.0'
  request['Accept'] = 'text/plain' # Request plain text response

  puts "Request Headers:"
  request.each_header do |key, value|
    puts "  #{key}: #{value}"
  end

  response = http.request(request)

  puts "\nStatus Code: #{response.code}"
  puts "Response Body:"
  puts response.body
end