class Feedback < ApplicationRecord
    belongs_to :user
    belongs_to :event, optional: true
    belongs_to :purchase, optional: true
    validates :comment, presence: true
end