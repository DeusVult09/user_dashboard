require 'json'

file = File.read(Rails.root.join("db/users.json"))
json_data = JSON.parse file

json_data.each do |data|
  email = data["email"].to_s.strip.downcase
  next if email.blank?   
  find_or_create_user
end


private 

  def find_or_create_user
    User.find_or_create_by!(email: email) do |user|
      user.name = data['full_name']
      user.password = '5667'
      user.job_position = data['job_position']
      user.last_login_at = data['last_seen']
      user.status = data['status'].presence || 'active'
    end
  end

