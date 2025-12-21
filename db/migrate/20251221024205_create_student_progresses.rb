class CreateStudentProgresses < ActiveRecord::Migration[8.1]
  def change
    create_table :student_progresses do |t|
      t.references :student, null: false, foreign_key: { to_table: :users }
      t.references :batch, null: false, foreign_key: true
      t.integer :percentage_completed

      t.timestamps
    end
  end
end
