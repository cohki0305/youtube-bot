require './rss'
require './video_ids'

videos = Rss.fetch_videos

videos.each do |video|
  unless Video.exists?(video[:id])
    puts "Discord に投稿する"
    Video.save(video[:id])
  end
end
