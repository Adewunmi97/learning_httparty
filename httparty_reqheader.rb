require 'httparty'

url = 'https://api.github.com/zen' # The same GitHub API endpoint

# Define custom headers as a hash
request_headers = {
  'User-Agent' => 'Ruby HTTParty Client Course/1.0',
  'Accept'     => 'text/plain'
}

# Make the GET request with custom headers
response = HTTParty.get(url, headers: request_headers)

puts "Request Headers sent:"
request_headers.each do |key, value|
  puts "  #{key}: #{value}"
end

puts "\nStatus Code: #{response.code}"
puts "Response Body:"
puts response.body