class Post < ApplicationRecord
  has_many :post_categories
  has_many :categories, through: :post_categories
  has_many :comments
  has_many :users, through: :comments

  def categories_attributes=(categories_attributes)
    categories_attributes.values.each do |attrs|
      next if  attrs[:name].blank?
      category = Category.find_or_create_by(name: attrs[:name])
      self.post_categories.build(category: category)
    end
  end
end
