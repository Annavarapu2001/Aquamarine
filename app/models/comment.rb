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
validates :content, presence: true
validates :user_id, uniqueness: { scope: :car_id, message: "You already left a review for this car." }

validates :rating, inclusion: { in: 1..5 }
end
