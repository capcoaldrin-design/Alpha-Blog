class User < ApplicationRecord
  # before saving, it will save all of the email objects in downcase.
  before_save { self.email = email.downcase }
  # user will have many articles.
  # the dependent: :destroy means that if the user has been deleted, all of the associated articles on it will be deleted as well.
  has_many :articles, dependent: :destroy
  validates :username, uniqueness: { case_sensitive: false }, presence: true, length: { minimum: 3, maximum: 25 }
  # regex pattern for email validation.
  VALID_EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i
  validates :email, uniqueness: { case_sensitive: false }, presence: true, length: { maximum: 105 }, format: { with: VALID_EMAIL_REGEX }
  # password confirmation. Hashes password using BCyrpt.
  has_secure_password
end
