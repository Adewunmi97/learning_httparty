require 'httparty'

# We want to fetch comments for a specific post, e.g., post ID 1
url = 'https://jsonplaceholder.typicode.com/comments'

# Define query parameters as a hash
query_params = { postId: 1 }

# Make the GET request with query parameters
# The 'query' option in the hash handles URL encoding automatically.
response = HTTParty.get(url, query: query_params)

puts "Requesting: #{url} with query: #{query_params}"
puts "Status Code: #{response.code}"
puts "Response Body (first 200 chars):"
puts response.body[0..199] + (response.body.length > 200 ? '...' : '') # Print only a snippet