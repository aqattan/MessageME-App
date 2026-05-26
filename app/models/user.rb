class User < ApplicationRecord
  validates :username, presence: true, length: {minimum: 3, maximum: 15}
  validates_uniqueness_of :username, {case_sensitive: false}
  validate :password_complexity
  has_secure_password

  has_many :messages

  private

  def password_complexity
    return if password.nil? || password =~ /(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}/
    errors.add :password,  "must be a minimum of 8 characters and number"
  end

end
