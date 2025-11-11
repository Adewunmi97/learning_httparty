require 'httparty'

# Define a class to interact with JSONPlaceholder API
class JSONPlaceholderClient
  include HTTParty # Include HTTParty methods in this class

  # Define the base URI for all requests made through this client
  base_uri 'https://jsonplaceholder.typicode.com'

  # A method to fetch a single post by ID
  def self.get_post(id)
    # The 'get' method here is now relative to the base_uri
    # It will make a request to 'https://jsonplaceholder.typicode.com/posts/:id'
    get("/posts/#{id}")
  end

  # A method to fetch comments for a specific post ID
  def self.get_comments_for_post(post_id)
    # Query parameters are still passed via the 'query' option
    get("/comments", query: { postId: post_id })
  end
end

# Now use the client class to make requests
puts "Fetching post ID 5..."
post_response = JSONPlaceholderClient.get_post(5)
puts "Post Status: #{post_response.code}"
puts "Post Body (title): #{post_response.body.split("\n").grep(/title/).first}" # Extract title from raw body string

puts "\nFetching comments for post ID 5..."
comments_response = JSONPlaceholderClient.get_comments_for_post(5)
puts "Comments Status: #{comments_response.code}"
puts "Number of comments: #{comments_response.body.scan(/id":\d+/).length}" # Count IDs in raw body string