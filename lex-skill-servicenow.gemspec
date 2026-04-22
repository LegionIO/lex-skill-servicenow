# frozen_string_literal: true

require_relative 'lib/legion/extensions/skill/servicenow/version'

Gem::Specification.new do |spec|
  spec.name                  = 'lex-skill-servicenow'
  spec.version               = Legion::Extensions::Skill::Servicenow::VERSION
  spec.authors               = ['LegionIO']
  spec.email                 = []
  spec.summary               = 'ServiceNow skill set for Legion LLM'
  spec.description           = 'Structured workflow skills for interacting with ServiceNow — incidents, change requests, and CMDB queries'
  spec.homepage              = 'https://github.com/LegionIO/lex-skill-servicenow'
  spec.license               = 'Apache-2.0'
  spec.required_ruby_version = '>= 3.4'

  spec.metadata['homepage_uri']        = spec.homepage
  spec.metadata['source_code_uri']     = spec.homepage
  spec.metadata['changelog_uri']       = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata['bug_tracker_uri']     = "#{spec.homepage}/issues"
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir['lib/**/*', 'content/**/*', 'LICENSE', 'README.md', 'CHANGELOG.md']

  spec.add_dependency 'legion-llm', '>= 0.6'

  spec.add_development_dependency 'rspec',          '~> 3.0'
  spec.add_development_dependency 'rubocop-legion'
end
