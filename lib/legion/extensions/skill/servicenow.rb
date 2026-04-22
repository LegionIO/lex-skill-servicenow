# frozen_string_literal: true

require_relative 'servicenow/version'

module Legion
  module Extensions
    module Skill
      module Servicenow
        def self.runner_modules
          []
        end

        def self.skills_required?
          true
        end
      end
    end
  end
end
