require 'rails/railtie'
require 'jsonapi/deprecator'

module JSONAPI
  class Railtie < ::Rails::Railtie
    initializer 'jsonapi_resources.deprecator', before: :load_environment_config do |app|
      # Rails 7.1+
      app.deprecators[:jsonapi_resources] = JSONAPI.deprecator if app.respond_to?(:deprecators)
    end
  end
end
