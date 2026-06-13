class Product < ApplicationRecord
    validates :name, :description, :image, presence: true
    validates :price, numericality: { greater_than_or_equal_to: 0.01 }
    validates :image, format: { with: %r(\.(jpg|png|jpeg)\Z)i, message: "Must be .jpg, .png, or .jpeg image file." }
    validates :name, uniqueness: true
  
    has_many :cartitems
    has_many :favorites, dependent: :destroy
    has_many :favorited_by_users, through: :favorites, source: :user
end