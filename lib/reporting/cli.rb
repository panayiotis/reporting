# frozen_string_literal: true

module Reporting
  # Command-line entry point; parses arguments and dispatches to the
  # appropriate job class ({Render} or {Binstub}).
  class Cli < Job
    # Parses *args* and delegates to a {Render} job.
    #
    # @param args [Array] CLI arguments describing the report to render
    # @return [void]
    def render(*args)
      # TODO: implement
    end

    # Parses *args* and delegates to a {Binstub} job.
    #
    # @param name [String] program name to wrap
    # @param args [Array] arguments forwarded to the program
    # @return [void]
    def binstub(name, args = [])
      # TODO: implement
    end
  end
end
