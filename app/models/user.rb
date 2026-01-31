class User < ApplicationRecord
  # before saving, it will save all of the email objects in downcase.
  before_save { self.email = email.downcase }
  # user will have many articles.
  has_many :articles
  validates :username, uniqueness: { case_sensitive: false }, presence: true, length: { minimum: 3, maximum: 25 }
  # regex pattern for email validation.
  VALID_EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i
  validates :email, uniqueness: { case_sensitive: false }, presence: true, length: { maximum: 105 }, format: { with: VALID_EMAIL_REGEX }
  # password confirmation. Hashes password using BCyrpt.
  has_secure_password
end
