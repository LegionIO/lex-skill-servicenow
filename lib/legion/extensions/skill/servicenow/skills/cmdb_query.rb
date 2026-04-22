# frozen_string_literal: true

module Legion
  module Extensions
    module Skill
      module Servicenow
        module Skills
          class CmdbQuery < Legion::LLM::Skills::Base
            skill_name    'cmdb_query'
            namespace     'servicenow'
            description   'Query and navigate the ServiceNow CMDB — find CIs, relationships, and ownership'
            trigger_words 'CMDB', 'CI', 'configuration item', 'asset', 'dependency', 'infrastructure record'

            def clarify_query(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   self.class.content,
                gate:     { type: :user_input, prompt: 'What are you looking for in the CMDB? (CI name, service, hostname, owner, or relationship)' },
                metadata: { step: 'clarify_query' }
              )
            end

            def refine_scope(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   nil,
                gate:     { type: :user_input, prompt: 'Which environment or class? (e.g. production, cmdb_ci_server, cmdb_ci_application)' },
                metadata: { step: 'refine_scope' }
              )
            end

            def present_results(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   nil,
                gate:     nil,
                metadata: { step: 'present_results', complete: true }
              )
            end

            steps :clarify_query, :refine_scope, :present_results

            class << self
              def content_path
                ::File.expand_path('../../../../../../content/cmdb_query/SKILL.md', __dir__)
              end
            end

            Legion::LLM::Skills::Registry.register(self)
          end
        end
      end
    end
  end
end
