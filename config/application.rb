# frozen_string_literal: true

require_relative "boot"

require "rails"
# Pick the frameworks you want:
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "action_controller/railtie"
# Skipping action_mailer, action_mailbox, action_text, active_storage, action_view, sprockets, etc. for API-only

Bundler.require(*Rails.groups)

module Myapp
  class Application < Rails::Application
    config.load_defaults 7.2

    # API-only: smaller middleware stack by default
    config.api_only = true

    # Autoload lib
    config.autoload_paths << Rails.root.join("lib")

    # CORS is configured in initializers/cors.rb
  end
end
