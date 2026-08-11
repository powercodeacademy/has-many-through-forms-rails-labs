class Post < ApplicationRecord
  has_many :post_categories
  has_many :categories, through: :post_categories
  has_many :comments
  has_many :users, through: :comments
  has_many :commenters, -> { distinct }, through: :comments, source: :user

  accepts_nested_attributes_for :categories, reject_if: proc { |attributes| attributes['name'].blank? }
end
