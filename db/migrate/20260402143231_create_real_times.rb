class CreateRealTimes < ActiveRecord::Migration[8.1]
  def change
    create_table :real_times do |t|
      t.string :message

      t.timestamps
    end
  end
end
