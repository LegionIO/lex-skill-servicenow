# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Legion::Extensions::Skill::Servicenow::Skills::Incident do
  subject(:skill) { described_class.new }

  it 'has the correct skill name' do
    expect(described_class.skill_name).to eq('incident')
  end

  it 'has the correct namespace' do
    expect(described_class.namespace).to eq('servicenow')
  end

  it 'defines the expected steps' do
    expect(described_class.steps).to eq(
      %i[gather_incident_details assess_severity determine_action execute_and_confirm complete]
    )
  end

  it 'has a readable content path' do
    expect(::File.exist?(described_class.content_path)).to be true
  end
end

RSpec.describe Legion::Extensions::Skill::Servicenow::Skills::ChangeRequest do
  it 'has the correct skill name' do
    expect(described_class.skill_name).to eq('change_request')
  end

  it 'has the correct namespace' do
    expect(described_class.namespace).to eq('servicenow')
  end

  it 'defines the expected steps' do
    expect(described_class.steps).to eq(
      %i[gather_change_details assess_risk draft_and_review submit]
    )
  end
end

RSpec.describe Legion::Extensions::Skill::Servicenow::Skills::CmdbQuery do
  it 'has the correct skill name' do
    expect(described_class.skill_name).to eq('cmdb_query')
  end

  it 'has the correct namespace' do
    expect(described_class.namespace).to eq('servicenow')
  end

  it 'defines the expected steps' do
    expect(described_class.steps).to eq(
      %i[clarify_query refine_scope present_results]
    )
  end
end
