class Rss
  require 'net/http'
  require 'uri'
  require 'rexml/document'
  require 'date'
  RSS_URL = 'https://www.youtube.com/feeds/videos.xml?channel_id=UCJsEBx7hV04Q02Yz9iAgXuQ'.freeze

  def self.fetch_videos
    uri = URI.parse(RSS_URL)
    response = Net::HTTP.get_response(uri)
    xml = response.body
    doc = REXML::Document.new(xml)

    videos = []
    doc.elements.each('feed/entry') do |entry|
      videos << {
        id: entry.elements['yt:videoId'].text,
        title: entry.elements['title'].text,
        link: entry.elements['link'].attributes['href'],
        published_at: DateTime.parse(entry.elements['published'].text)
      }
    end
    videos
  end
end
