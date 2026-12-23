require 'active_support'
require 'active_support/deprecation'

module JSONAPI
  # The deprecator used for all warnings issued by this gem.
  #
  # Rails 7.1 deprecated (and 7.2 removed) the class-level ActiveSupport::Deprecation
  # API in favour of one deprecator per gem. JSONAPI::Railtie registers ours with the
  # application so that `config.active_support.deprecation` and friends apply to it.
  # Older versions use the class-level API, which is what those settings configure there.
  def self.deprecator
    @deprecator ||=
      if ActiveSupport.gem_version >= Gem::Version.new('7.1')
        ActiveSupport::Deprecation.new(nil, 'jsonapi-resources')
      else
        ActiveSupport::Deprecation
      end
  end
end
