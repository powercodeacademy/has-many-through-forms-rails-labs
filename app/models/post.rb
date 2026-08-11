class Post < ApplicationRecord
  has_many :post_categories
  has_many :categories, through: :post_categories

  has_many :comments
  has_many :users, through: :comments

  def categories_attributes=(attributes)
    attributes.each_value do |category_attributes|
      name = category_attributes[:name]

      unless name.blank?
        category = Category.find_or_create_by(name: name)
        self.categories << category unless self.categories.include?(category)
      end
    end
  end
end