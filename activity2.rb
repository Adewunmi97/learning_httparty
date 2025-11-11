require 'httparty'

# Simulate fetching a specific book by ID
book_id = 7
book_url = "https://jsonplaceholder.typicode.com/posts/#{book_id}"

puts "\n--- Using HTTParty to fetch a specific post (simulating a book) ---"
response = HTTParty.get(book_url)

puts "Status: #{response.code}"
puts "Response for book ID #{book_id}:"
puts response.body
puts "Content-Type: #{response.headers['content-type']}"