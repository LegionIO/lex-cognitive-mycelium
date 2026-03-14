# frozen_string_literal: true

require 'securerandom'

require_relative 'cognitive_mycelium/version'
require_relative 'cognitive_mycelium/helpers/constants'
require_relative 'cognitive_mycelium/helpers/mycelial_node'
require_relative 'cognitive_mycelium/helpers/hypha'
require_relative 'cognitive_mycelium/helpers/fruiting_body'
require_relative 'cognitive_mycelium/helpers/mycelium_engine'
require_relative 'cognitive_mycelium/runners/cognitive_mycelium'
require_relative 'cognitive_mycelium/client'

module Legion
  module Extensions
    module CognitiveMycelium
      extend Legion::Extensions::Core if Legion::Extensions.const_defined? :Core
    end
  end
end
