# frozen_string_literal: true

require 'spree/frontend/config'

module Spree
  module Frontend
    class Engine < ::Rails::Engine
      config.middleware.use "Spree::Frontend::Middleware::SeoAssist"

      # Leave initializer empty for backwards-compatability. Other apps
      # might still rely on this event.
      initializer "spree.frontend.environment", before: :load_config_initializers do; end

      # Replaces the canonical-rails gem's railtie now that it is vendored (solidusio/solidus_frontend#51)
      initializer "canonical_rails.add_helpers" do |app|
        ActiveSupport.on_load(:action_view) do
          self.include CanonicalRails::TagHelper
        end
      end
    end
  end
end
