require 'httparty'

url = 'https://jsonplaceholder.typicode.com/todos'
query_params = { userId: 5 }
response = HTTParty.get(url, query:query_params)

puts "Response Code: #{response.code}"
puts "Response Body (first 500 chars):  #{response.body[0..499]}"

puts "\n" + "-" * 60 + "\n"

query_params = { userId: 5, completed: true }
response2 = HTTParty.get(url, query: query_params)

puts "Response2 Code: #{response2.code}"
puts "Response2 Body (first 500 chars): #{response2.body[0..499]}"