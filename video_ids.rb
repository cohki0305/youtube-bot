require 'sequel'
DB = Sequel.sqlite('videos.db')

class Video
  def self.exists?(video_id)
    DB[:video_ids].where(id: video_id).count > 0
  end

  # 保存する
  def self.save(video_id)
    DB[:video_ids].insert(id: video_id)
  end
end
