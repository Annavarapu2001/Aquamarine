class AddRegistrationDeadlineToEvents < ActiveRecord::Migration[7.1]
  def change
    add_column :events, :registration_deadline, :date
  end
end
