# Prefer MiniMagick for image processing variants. This avoids needing libvips on systems
# without libvips installed. If you prefer libvips, ensure it's installed on the system.
Rails.application.config.active_storage.variant_processor = :mini_magick
