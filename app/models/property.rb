class Property < ApplicationRecord
  has_many :favourites, dependent: :destroy
  has_many :fans, through: :favourites, source: :user

  validates :title, :address, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
end
