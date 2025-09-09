require 'net/http'

RSS_URL = 'https://www.youtube.com/feeds/videos.xml?channel_id=UCJsEBx7hV04Q02Yz9iAgXuQ'.freeze
uri = URI.parse(RSS_URL)
response = Net::HTTP.get_response(uri)
puts response.body
