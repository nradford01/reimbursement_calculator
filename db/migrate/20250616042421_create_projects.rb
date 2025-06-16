class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.date :start_date
      t.date :end_date
      t.integer :city_cost

      t.timestamps
    end
  end
end
