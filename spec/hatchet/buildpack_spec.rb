# frozen_string_literal: true

require_relative '../spec_helper'

RSpec.describe 'Buildpack execution' do
  context 'when building a basic Go HTTP app' do
    it 'successfully compiles and detects Go version' do
      Hatchet::Runner.new('spec/fixtures/basic_http_122').deploy do |app|
        output = clean_output(app.output)

        # Verify Go detection
        expect(output).to include('Go app detected')

        # Verify version detection from go.mod (mirrors test_basic_http_122)
        expect(output).to include('Detected Go version requirement: ~1.22.0')

        # Verify Go installation
        expect(output).to match(/Installing go1\.22\./)
      end
    end
  end

  context 'when building go-getting-started' do
    it 'successfully builds the official getting started app' do
      Hatchet::Runner.new('go-getting-started').deploy do |app|
        output = clean_output(app.output)

        # Verify Go detection
        expect(output).to include('Go app detected')

        # Verify Go installation
        expect(output).to match(/Installing go1\./)

        # Verify the build completes (app has Procfile, so skip launch process registration)
        expect(output).to include('Skipping launch process registration (Procfile detected)')
      end
    end
  end
end
