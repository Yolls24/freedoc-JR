class AddCityToAppointments < ActiveRecord::Migration[8.0]
  def change
    add_reference :appointments, :city, null: true, foreign_key: true
  end
end
