# frozen_string_literal: true

require_relative 'lib/legion/extensions/cognitive_mycelium/version'

Gem::Specification.new do |spec|
  spec.name          = 'lex-cognitive-mycelium'
  spec.version       = Legion::Extensions::CognitiveMycelium::VERSION
  spec.authors       = ['Esity']
  spec.email         = ['matthewdiverson@gmail.com']
  spec.license       = 'MIT'

  spec.summary       = 'Cognitive mycelium LEX — underground knowledge network ' \
                       'connecting disparate cognitive domains'
  spec.description   = 'Models a mycelial network beneath conscious awareness: ' \
                       'hyphae connect disparate knowledge domains, nutrients ' \
                       '(insights) flow through the network, and fruiting bodies ' \
                       '(creative breakthroughs) emerge at the surface.'
  spec.homepage      = 'https://github.com/LegionIO/lex-cognitive-mycelium'

  spec.required_ruby_version = '>= 3.4'

  spec.metadata['homepage_uri']        = spec.homepage
  spec.metadata['source_code_uri']     = spec.homepage
  spec.metadata['documentation_uri']   = "#{spec.homepage}#readme"
  spec.metadata['changelog_uri']       = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata['bug_tracker_uri']     = "#{spec.homepage}/issues"
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject do |f|
      f.start_with?('spec/', '.', 'Gemfile')
    end
  end
  spec.require_paths = ['lib']
  spec.add_development_dependency 'legion-gaia'
end
