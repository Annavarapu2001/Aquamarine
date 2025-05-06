# == Schema Information
#
# Table name: comments
#
#  id         :bigint           not null, primary key
#  content    :text
#  rating     :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  car_id     :bigint           not null
#  user_id    :bigint           not null
#
# Indexes
#
#  index_comments_on_car_id   (car_id)
#  index_comments_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (car_id => cars.id)
#  fk_rails_...  (user_id => users.id)
#

class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :car

  validates :rating,  presence: true, inclusion: { in: 1..5 }
  validates :content, presence: true

  # Ensure only buyers can review
  validate :user_must_have_purchased_car

  private

  def user_must_have_purchased_car
    unless user.order_items.exists?(car_id: car_id)
      errors.add(:base, "You can only review cars you’ve purchased")
    end
  end
end
