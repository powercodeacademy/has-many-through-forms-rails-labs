class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :user

  accepts_nested_attributes_for :user,
                                reject_if: proc { |attributes| attributes['username'].blank? }
end
