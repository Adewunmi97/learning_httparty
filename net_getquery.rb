require 'net/http'
require 'uri'

# We want to fetch posts by a specific user, e.g., user ID 2
base_uri = 'https://jsonplaceholder.typicode.com/posts'
query_params = { userId: 2 }

# Build the URI with query parameters.
# URI.encode_www_form handles URL encoding of parameters automatically.
# e.g., { 'q' => 'hello world' } becomes 'q=hello+world'
uri = URI(base_uri)
uri.query = URI.encode_www_form(query_params) # Adds '?userId=2' to the URI

puts "Requesting: #{uri}"

Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == 'https') do |http|
  request = Net::HTTP::Get.new(uri)
  response = http.request(request)

  puts "Status Code: #{response.code}"
  puts "Response Body (first 200 chars):"
  puts response.body[0..199] + (response.body.length > 200 ? '...' : '') # Print only a snippet
end