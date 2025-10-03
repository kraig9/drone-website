# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Seed sample portfolio items (idempotent)
portfolio_images_path = Rails.root.join('public', 'portfolio_images')
FileUtils.mkdir_p(portfolio_images_path) unless Dir.exist?(portfolio_images_path)

sample_items = [
	{ title: 'Sunset Over Field', description: 'Aerial shot of a sunset.', image_filename: 'sunset.jpg', alt: 'Sunset', position: 1 },
	{ title: 'Coastal Cliffs', description: 'Flying along the coastline.', image_filename: 'cliffs.jpg', alt: 'Coast', position: 2 },
	{ title: 'Cityscape', description: 'Night-time city aerial photo.', image_filename: 'city.jpg', alt: 'City', position: 3 }
]

sample_items.each do |attrs|
	PortfolioItem.find_or_create_by!(title: attrs[:title]) do |p|
		p.description = attrs[:description]
		p.image_filename = attrs[:image_filename]
		p.alt = attrs[:alt]
		p.position = attrs[:position]
	end
end

puts "Seeded #{PortfolioItem.count} portfolio items (ensure images exist in public/portfolio_images)."
