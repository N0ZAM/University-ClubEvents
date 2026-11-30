class AddRegistrationOpenToEvents < ActiveRecord::Migration[8.1]
  def change
    add_column :events, :registration_open, :boolean, null: false, default: true
  end
end
