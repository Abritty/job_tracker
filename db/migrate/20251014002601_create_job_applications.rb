class CreateJobApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :job_applications do |t|
      t.string :company_name, null: false
      t.string :title, null: false
      t.string :location
      t.date :date_applied
      t.boolean :linkedin_reach_out, default: false
      t.integer :stage, default: 0
      t.text :notes

      t.timestamps
    end

    add_index :job_applications, :title
    add_index :job_applications, :company_name
  end
end
