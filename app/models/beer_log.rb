class BeerLog < ApplicationRecord
  belongs_to :user
  has_one_attached :image

  # enumの定義
  enum :location_type, { home: 0, restaurant: 1, other: 2 }

  # 表示用の日本語を返すメソッドを追加
  def location_type_text
    # データが空（nil）の場合は「未選択」と返す
    return "未選択" if location_type.nil?
    
    # 日本語のラベルを返却
    case location_type
    when "home" then "宅飲み"
    when "restaurant" then "飲食店"
    when "other" then "その他"
    end
  end

  serialize :pairing, type: Array, coder: JSON
end