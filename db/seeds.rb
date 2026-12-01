return unless Rails.env.development?

password = "synthetic-demo-password"
user = User.find_or_create_by!(email_address: "synthetic@example.test") do |record|
  record.password = password
  record.password_confirmation = password
end
user.update!(role: :member) unless user.member?

admin_password = "synthetic-admin-password"
User.find_or_create_by!(email_address: "synthetic-admin@example.test") do |record|
  record.password = admin_password
  record.password_confirmation = admin_password
  record.role = :admin
end

check_in = user.check_ins.find_or_initialize_by(matters_most: "A fictional reminder to prepare for an appointment.")
check_in.update!(mood: "calm", note: "Synthetic portfolio example only.")
check_in.agenda_items.find_or_create_by!(title: "Review the fictional example for this demo.") do |item|
  item.position = 0
end
