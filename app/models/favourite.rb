class Favourite < ApplicationRecord
  belongs_to :user
  belongs_to :property
  validates :property_id, uniqueness: { scope: :user_id, message: "already in favourites" }

  scope :for_user, ->(user) { where(user: user) }
end
