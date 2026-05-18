class Book < ApplicationRecord
  has_many :reviews, dependent: :destroy
  validates :title, :author, presence: true
  
  def average_rating
    return 0 if reviews.empty?
    (reviews.sum(:rating).to_f / reviews.count).round(1)
  end

  def self.search(query)
    if query.present?
      where("title LIKE ? OR author LIKE ?", "%#{query}%", "%#{query}%")
    else
      all
    end
  end
end
