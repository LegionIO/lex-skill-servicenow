# frozen_string_literal: true

module Legion
  module Extensions
    module Skill
      module Servicenow
        module Skills
          class ChangeRequest < Legion::LLM::Skills::Base
            skill_name    'change_request'
            namespace     'servicenow'
            description   'Draft, submit, or track ServiceNow change requests with proper risk assessment'
            trigger_words 'change request', 'CHG', 'change management', 'RFC', 'deploy approval', 'CAB'

            def gather_change_details(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   self.class.content,
                gate:     { type: :user_input, prompt: 'What change are you making? (describe the change, affected systems, and planned date/time)' },
                metadata: { step: 'gather_change_details' }
              )
            end

            def assess_risk(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   nil,
                gate:     { type: :user_input, prompt: 'What is the risk level and rollback plan if this change fails?' },
                metadata: { step: 'assess_risk' }
              )
            end

            def draft_and_review(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   nil,
                gate:     { type: :user_input, prompt: 'Review the change request draft above. Approve to submit, or request changes.' },
                metadata: { step: 'draft_and_review' }
              )
            end

            def submit(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   nil,
                gate:     nil,
                metadata: { step: 'submit', complete: true }
              )
            end

            steps :gather_change_details, :assess_risk, :draft_and_review, :submit

            class << self
              def content_path
                ::File.expand_path('../../../../../../content/change_request/SKILL.md', __dir__)
              end
            end

            Legion::LLM::Skills::Registry.register(self)
          end
        end
      end
    end
  end
end
