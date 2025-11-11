=begin
Imagine a public API at https://api.bookshelf.example.com that offers endpoints like /books to list all books and /books/:id to get details for a specific book. We'll simulate this using jsonplaceholder endpoints for /posts and /posts/:id.

Using Net::HTTP to get all "books" (posts)
=end
require 'net/http'
require 'uri'

# Simulate fetching a list of books
books_uri = URI('https://jsonplaceholder.typicode.com/posts')

puts "--- Using Net::HTTP to fetch all posts (simulating books) ---"
Net::HTTP.start(books_uri.host, books_uri.port, use_ssl: books_uri.scheme == 'https') do |http|
  request = Net::HTTP::Get.new(books_uri)
  response = http.request(request)

  puts "Status: #{response.code}"
  # In a real scenario, we'd parse this JSON. For now, just show a snippet.
  puts "First 3 entries (snippet):"
  puts response.body.split("\n")[0..20].join("\n") + "..." if response.body.length > 0
end