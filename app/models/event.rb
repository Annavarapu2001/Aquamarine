# == Schema Information
#
# Table name: events
#
#  id                    :bigint           not null, primary key
#  approved_at           :datetime
#  date                  :date
#  deadline              :date
#  description           :text
#  location              :string
#  registration_deadline :date
#  rejection_reason      :text
#  status                :integer
#  title                 :string
#  voting_closed         :boolean
#  created_at            :datetime         not null
#  updated_at            :datetime         not null
#  user_id               :bigint           not null
#  winning_car_id        :bigint
#
# Indexes
#
#  index_events_on_user_id         (user_id)
#  index_events_on_winning_car_id  (winning_car_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#  fk_rails_...  (winning_car_id => cars.id)
#

class Event < ApplicationRecord
    has_many :votes
    has_many :registrations
    has_many :cars, through: :registrations
    belongs_to :user
    
    has_many :feedbacks, dependent: :destroy
    belongs_to :winning_car, class_name: "Car", optional: true
    enum status: { pending: 0, approved: 1, rejected: 2 }

    scope :upcoming, -> { approved.where('date >= ?', Date.today).order(date: :asc) }
    scope :completed, -> { approved.where('date < ?', Date.today).order(date: :desc) }
end
