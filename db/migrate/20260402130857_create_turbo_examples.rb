class CreateTurboExamples < ActiveRecord::Migration[8.1]
  def change
    create_table :turbo_examples do |t|
      t.string :title

      t.timestamps
    end
  end
end
