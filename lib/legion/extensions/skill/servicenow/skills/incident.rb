# frozen_string_literal: true

module Legion
  module Extensions
    module Skill
      module Servicenow
        module Skills
          class Incident < Legion::LLM::Skills::Base
            skill_name    'incident'
            namespace     'servicenow'
            description   'Work ServiceNow incidents — triage, investigate, resolve, or create'
            trigger_words 'incident', 'outage', 'INC', 'p1', 'sev1', 'ticket', 'alert firing'

            def gather_incident_details(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   self.class.content,
                gate:     { type: :user_input, prompt: 'What is the incident number or description? (e.g. INC1234567 or describe the issue)' },
                metadata: { step: 'gather_incident_details' }
              )
            end

            def assess_severity(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   nil,
                gate:     { type: :user_input, prompt: 'What is the business impact and urgency? (affected users, services down, revenue impact)' },
                metadata: { step: 'assess_severity' }
              )
            end

            def determine_action(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   nil,
                gate:     { type: :user_input, prompt: 'What do you need to do? (investigate / create new / update existing / resolve / escalate)' },
                metadata: { step: 'determine_action' }
              )
            end

            def execute_and_confirm(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   nil,
                gate:     { type: :user_input, prompt: 'Confirm the action above is correct before I proceed.' },
                metadata: { step: 'execute_and_confirm' }
              )
            end

            def complete(context: {}) # rubocop:disable Lint/UnusedMethodArgument
              Legion::LLM::Skills::StepResult.new(
                inject:   nil,
                gate:     nil,
                metadata: { step: 'complete', complete: true }
              )
            end

            steps :gather_incident_details, :assess_severity, :determine_action,
                  :execute_and_confirm, :complete

            class << self
              def content_path
                ::File.expand_path('../../../../../../content/incident/SKILL.md', __dir__)
              end
            end

            Legion::LLM::Skills::Registry.register(self)
          end
        end
      end
    end
  end
end
