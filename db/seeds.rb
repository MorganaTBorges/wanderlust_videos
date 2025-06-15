# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end



client = User.create(
  name: 'Acme Corp',
  address: '123 Main St, Springfield',
  role: :client
)

project_manager = User.create(
  name: 'John Doe',
  address: '456 Elm St, Springfield',
  role: :project_manager
)

video_types = VideoType.create([
                                { title: 'Highlight Reel,', price: 1000.0 },
                                { title: 'Full Documentary Edit', price: 1500.0 },
                                { title: 'Teaser', price: 1200.0 },
                                { title: 'Social Media Clips', price: 800.0 }
                              ])

project = Project.create(
  name: 'Project Alpha',
  raw_footage_link: 'https://example.com/raw-footage',
  status: 'in_progress',
  project_manager: project_manager,
  client: client
)

order = Order.create(
  project: project,
  video_type: video_types.first
)
