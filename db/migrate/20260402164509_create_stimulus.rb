class CreateStimulus < ActiveRecord::Migration[8.1]
  def change
    create_table :stimulus do |t|
      t.string :title
      t.string :description

      t.timestamps
    end
  end
end
