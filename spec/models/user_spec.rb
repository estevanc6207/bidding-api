require 'rails_helper'

RSpec.describe User, type: :model do
  it "is valid with an email, password and homeowner role" do

    user = User.new(email: "homeowner@example.com", password: "a-long-password", role: :homeowner)

    expect(user).to be_valid

  end

  it "is invalid without an email" do
    user = User.new(password: "a-long-password", role: :homeowner)

    expect(user).not_to be_valid
    expect(user.errors[:email]).to include("can't be blank")
  end

  it "removes whitespace and lowercases email" do
    user = User.new(email: " Homeowner@Example.COM ", password: "a-long-password", role: :homeowner)
  end
  end

