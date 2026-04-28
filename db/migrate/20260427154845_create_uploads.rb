class CreateUploads < ActiveRecord::Migration[8.0]
  def change
    create_table :uploads do |t|
      t.string :filename
      t.string :s3_key
      t.integer :file_size
      t.string :content_type

      t.timestamps
    end
  end
end
