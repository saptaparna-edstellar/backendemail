require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module HospitalApp
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    # Set Rails to use IST for displaying times
    config.time_zone = "Asia/Kolkata"

    # Keep ActiveRecord storing in UTC (best practice)
    config.active_record.default_timezone = :utc
  end
end
