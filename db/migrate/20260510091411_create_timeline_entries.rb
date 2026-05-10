class CreateTimelineEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :timeline_entries do |t|
      t.references :user, null: false, foreign_key: true
      t.references :tweet, null: false, foreign_key: true

      t.timestamps
    end
  end
end
