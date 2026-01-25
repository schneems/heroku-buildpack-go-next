# frozen_string_literal: true

require_relative '../spec_helper'

RSpec.describe 'Buildpack execution' do
  context 'when building a basic Go HTTP app' do
    let(:app) { Hatchet::Runner.new('spec/fixtures/basic_http_122') }

    it 'successfully compiles and detects Go version' do
      app.deploy do |app|
        output = clean_output(app.output)

        # Verify Go detection
        expect(output).to include('Go app detected')

        # Verify version detection from go.mod (mirrors test_basic_http_122)
        expect(output).to include('Detected Go version requirement: ~1.22.0')

        # Verify Go installation
        expect(output).to match(/Installing go1\.22\./)

        # Verify the app deployed successfully
        expect(app.deployed?).to be true
      end
    end
  end
end
