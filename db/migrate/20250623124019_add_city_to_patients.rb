class AddCityToPatients < ActiveRecord::Migration[8.0]
  def change
    add_reference :patients, :city, null: true, foreign_key: true
  end
end