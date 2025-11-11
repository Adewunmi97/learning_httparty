require 'httparty'

class BooksAPIClient
  include HTTParty
  base_uri 'https://jsonplaceholder.typicode.com' # Simulating 'https://api.bookshelf.example.com'

  # Fetch posts (simulating books) by a specific user (simulating author)
  def self.find_books_by_author(author_id)
    puts "Searching for books by author ID #{author_id}..."
    get('/posts', query: { userId: author_id }, headers: { 'User-Agent' => 'BooksAPIClient/1.0' })
  end
end

author_id_to_find = 4
puts "\n--- Using HTTParty class to find books by author ---"
author_books_response = BooksAPIClient.find_books_by_author(author_id_to_find)

puts "Status: #{author_books_response.code}"
puts "Found #{author_books_response.body.scan(/id":\d+/).length} books for author ID #{author_id_to_find} (snippet):"
puts author_books_response.body[0..300] + "..." if author_books_response.body.length > 0