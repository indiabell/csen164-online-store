class User < ApplicationRecord
    has_secure_password
  
    has_many :orders, dependent: :destroy
    has_one :cart, dependent: :destroy
  
    has_many :favorites, dependent: :destroy
    has_many :favorite_products, through: :favorites, source: :product
  
    validates :name, presence: true
    validates :email, presence: true, uniqueness: true

    before_save :downcase_email

    private

    def downcase_email
        self.email = email.downcase.strip
    end
end