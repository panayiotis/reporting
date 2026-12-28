# frozen_string_literal: true

require_relative 'reporting/version'
require_relative 'reporting/name_generator'
require_relative 'reporting/job'
require_relative 'reporting/render'
require_relative 'reporting/binstub'
require_relative 'reporting/cli'
require_relative 'reporting/dsl'

module Reporting
  class Error < StandardError; end
end
