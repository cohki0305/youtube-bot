require './rss'

videos = Rss.fetch_videos

videos.each do |video|
  puts "#{video[:id]} #{video[:published_at]} - #{video[:title]} (#{video[:link]})"
end
