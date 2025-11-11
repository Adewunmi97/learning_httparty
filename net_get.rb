require 'net/http' # Required for Net::HTTP class
require 'uri'      # Required for URI parsing

# Define the URI for the API endpoint
uri = URI('https://jsonplaceholder.typicode.com/posts/1')

# Create a Net::HTTP object for the host and port
# This step initializes the connection parameters.
# For HTTPS, Net::HTTP needs to know to use SSL.
Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == 'https') do |http|
  # Create a GET request object
  # Net::HTTP::Get is a subclass of Net::HTTP::GenericRequest, specifically for GET method.
  request = Net::HTTP::Get.new(uri)

  # Send the request and get the response
  # The 'request' method sends the prepared request to the server.
  response = http.request(request)

  # Inspect the response
  puts "Status Code: #{response.code}"         # e.g., "200"
  puts "Response Body:"
  puts response.body                          # The actual data returned by the API (usually JSON or XML string)
  puts "\nHeaders:"
  response.each_header do |key, value|
    puts "  #{key}: #{value}"                 # Iterate and print all response headers
  end
end