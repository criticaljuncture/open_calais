# Open Calais Gem - Faraday 2.x Upgrade

This fork updates the Open Calais gem to be compatible with Faraday 2.x by replacing deprecated `faraday_middleware` dependencies with modern, maintained alternatives.

## Changes Made

### 1. **Updated Dependencies**
- **Added**: `faraday ~> 2.0` (was constrained to older versions)
- **Added**: `faraday-mashify` - Replaces `FaradayMiddleware::Mashify`
- **Added**: `faraday-decode_xml` - Replaces custom XML parsing middleware
- **Updated**: `faraday-excon` - Replaces direct `excon` dependency (adapters are separate in Faraday 2.x)
- **Removed**: `multi_json` dependency (Faraday 2.x has built-in JSON support)

### 2. **Connection.rb Updates**
- **Replaced**: `FaradayMiddleware::Mashify` with `faraday-mashify` gem
- **Replaced**: Custom XML middleware with `faraday-decode_xml` gem
- **Added**: `require 'faraday/excon'` for proper adapter loading
- **Removed**: All custom middleware classes
- **Simplified**: Connection setup using standard Faraday 2.x patterns

## External Dependencies

- [`faraday-mashify`](https://github.com/sue445/faraday-mashify) - Faraday 2.x compatible Hashie::Mash middleware
- [`faraday-decode_xml`](https://github.com/soberstadt/faraday-decode_xml) - Faraday 2.x compatible XML response middleware
- [`faraday-excon`](https://github.com/excon/faraday-excon) - Faraday 2.x Excon HTTP adapter

All gems are actively maintained and specifically designed as Faraday 2.x replacements for deprecated `faraday_middleware` functionality.

## Removed Dependencies

- **`multi_json`** - No longer needed since Faraday 2.x includes built-in JSON encoding/decoding middleware

## HTTP Adapter Changes

In Faraday 2.x, HTTP adapters are no longer bundled and must be included as separate gems:
- **Faraday 1.x**: `gem 'excon'` + bundled adapter
- **Faraday 2.x**: `gem 'faraday-excon'` + explicit require
