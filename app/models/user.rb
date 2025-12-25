class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
 devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :tvs, dependent: :destroy
  has_many :books, dependent: :destroy
   has_many :apps, dependent: :destroy
   has_many :others, dependent: :destroy
   has_many :likes, dependent: :destroy
  has_many :liked_tvs, through: :likes, source: :tv
  has_many :liked_books, through: :likes, source: :book

  def already_liked?(tv)
    self.likes.exists?(likeable_id: tv.id)
  end
  def already_liked?(book)
    self.likes.exists?(likeable_id: book.id)
  end
  def already_liked?(app)
    self.likes.exists?(likeable_id: app.id)
  end
  def already_liked?(other)
    self.likes.exists?(likeable_id: other.id)
  end
  def name_or_email
    username.empty? ? email : username
  end

  # username 必須 & 一意
  validates :username, presence: true, uniqueness: { case_sensitive: false }

  # email を不要にする場合
  
  
  
end
