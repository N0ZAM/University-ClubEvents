require_relative "boot"
require "rails/all"

Bundler.require(*Rails.groups)

module ClubEvents
  class Application < Rails::Application
    config.load_defaults 8.1
    config.time_zone = "Riyadh"
    config.i18n.default_locale = :en
    config.autoload_lib(ignore: %w[assets tasks])
  end
end
