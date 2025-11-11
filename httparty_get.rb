require 'httparty' # Required for the HTTParty gem

# Define the API endpoint
url = 'https://jsonplaceholder.typicode.com/todos/1'

# Make a simple GET request
# HTTParty.get handles connection, SSL, request, and response in one line.
response = HTTParty.get(url)

# Inspect the response
puts "Status Code: #{response.code}"         # e.g., 200 (Integer)
puts "Response Body:"
puts response.body                          # Raw response body as a string
puts "\nHeaders:"
response.headers.each do |key, value|
  puts "  #{key}: #{value}"                 # Iterate and print all response headers
end

# HTTParty also provides convenient status checks
puts "\nSuccess? #{response.success?}" # true for 2xx responses