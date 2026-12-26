class CreateInscriptions < ActiveRecord::Migration[8.1]
  def change
    create_table :inscriptions do |t|
      t.integer :vid
      t.string :nom
      t.string :prenom
      t.string :email
      t.string :callsign
      t.string :password

      t.timestamps
    end
  end
end
