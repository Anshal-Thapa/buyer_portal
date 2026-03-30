class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  before_validation :set_default_role

  has_many :favourites, dependent: :destroy
  has_many :favourite_properties, through: :favourites, source: :property

  validates :name, presence: true
  validates :role, inclusion: { in: %w[buyer admin] }

  validate :password_complexity
  private
  def password_complexity
    return if password.blank?

    # 1 upper, 1 lower, 1 digit, 1 special character
    unless password.match?(/\A(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).+\z/)
      errors.add :password, "must include at least one lowercase letter, one uppercase letter, one digit, and one special character"
    end
  end

  def set_default_role
    self.role ||= "buyer"
  end
end
