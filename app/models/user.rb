class User < ApplicationRecord
  #store a password hash and provide password auth
  has_secure_password

  # keep these numeric values stable: stored in database
  enum :role, {homeowner: 0, contractor: 1 },
       validate: true


  normalizes :email, with: ->(email) {
    email.strip.downcase }

  # treat emails with different casing or surrounding spaces as identical
  validates :email, presence: true, uniqueness: true,
            format: {with: URI:: MailTo::EMAIL_REGEXP}

  validates :password, length: {minimum: 12},
            allow_nil: true
  end

