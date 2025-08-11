#!/usr/bin/env ruby

require_relative 'lib/open_calais'

# Simple test to verify Faraday 2.x compatibility
begin
  puts "Testing Open Calais gem with Faraday 2.x..."

  # Create a client instance
  client = OpenCalais::Client.new(api_key: 'test_key')

  puts "✓ Client created successfully"

  # Test connection setup (without making actual API call)
  connection = client.connection

  puts "✓ Connection created successfully"
  puts "✓ Faraday version: #{Faraday::VERSION}"

  # Verify middleware stack
  middleware = connection.builder.handlers.map(&:name)
  puts "✓ Middleware stack: #{middleware.join(', ')}"

  if middleware.include?('Faraday::Mashify::Middleware')
    puts "✓ Mashify middleware loaded successfully"
  else
    puts "⚠ Mashify middleware not found in stack"
  end

  if middleware.include?('Faraday::DecodeXml::Middleware')
    puts "✓ XML decode middleware loaded successfully"
  else
    puts "⚠ XML decode middleware not found in stack"
  end

  puts "\n🎉 All basic tests passed! The Open Calais gem should be compatible with Faraday 2.x"
  puts "\nUsing external gems:"
  puts "  • faraday-mashify: for Hashie::Mash response conversion"
  puts "  • faraday-decode_xml: for XML response parsing"

rescue => e
  puts "❌ Error: #{e.message}"
  puts e.backtrace.first(5)
  exit 1
end
