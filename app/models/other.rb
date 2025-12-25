class Other < ApplicationRecord
    belongs_to :user
    has_many :likes, dependent: :destroy, as: :likeable
   has_many :liked_users, through: :likes, source: :user
   has_many :comments, as: :commentable, dependent: :destroy
   has_many :taggings, as: :taggable, dependent: :destroy
   has_many :tags, through: :taggings
   has_one_attached :image
end
