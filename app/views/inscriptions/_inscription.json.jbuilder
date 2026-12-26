json.extract! inscription, :id, :vid, :nom, :prenom, :email, :callsign, :password, :created_at, :updated_at
json.url inscription_url(inscription, format: :json)
