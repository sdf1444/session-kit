require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module SessionKit
  class Application < Rails::Application
    config.load_defaults 8.1
    config.autoload_lib(ignore: %w[assets tasks])
    config.session_store :cookie_store,
      key: "_session_kit_session",
      same_site: :lax,
      secure: Rails.env.production?,
      httponly: true
  end
end
