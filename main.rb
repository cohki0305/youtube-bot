require './rss'

videos = Rss.fetch_videos
puts videos

videos.each do |video|
  puts "#{video[:published_at]} - #{video[:title]} (#{video[:link]})"
end
