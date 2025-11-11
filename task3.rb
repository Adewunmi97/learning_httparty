require 'httparty'

class GitHubZenClient
  include HTTParty

  base_uri 'https://api.github.com'

  def self.get_zen_quote
    get("/zen")
  end

  def self.get_octocat_status
    get("/octocat", headers: { 'User-Agent' => 'GithubAPI/1.0'})
  end
end

puts "Making a GET request to the /zen endpoint"

zen_response = GitHubZenClient.get_zen_quote
puts "Response Code: #{zen_response.code}"
puts "Response Body: #{zen_response.body}"

puts "\n" + "-" * 60 + "\n"

puts "Making a GET request to the /octocat endpoint"

octocat_response = GitHubZenClient.get_octocat_status
puts "Response Code: #{octocat_response.code}"
puts "Response Body: #{octocat_response.body}"