# frozen_string_literal: true

module Reporting
  # Wraps a program invocation via Podman, building the full argument list,
  # environment, and volume mounts before exec-ing into the container.
  class Binstub < Job
    # @return [String] name of the program to run inside the container
    attr_reader :program_name

    # @return [Array] positional arguments forwarded to the program
    attr_reader :args

    # @return [Hash] extra flags passed to `podman run`
    attr_reader :podman_args

    # @return [Hash] environment variables injected into the container
    attr_reader :podman_env

    # @param program_name [String] program to execute inside the container
    # @param args [Array] arguments forwarded to the program
    # @param podman_args [Hash] extra podman run flags
    # @param podman_env [Hash] environment variables for the container
    # @param kwargs [Hash] forwarded to {Job#initialize}
    def initialize(
      program_name:, args: [], podman_args: {}, podman_env: {}, **kwargs
    )
      super(**kwargs)
      @program_name = program_name
      @args         = args
      @podman_args  = podman_args
      @podman_env   = podman_env
    end

    # Executes the program inside the container, replacing the current process.
    #
    # @param args [Array] additional arguments merged with {#args}
    # @return [Integer] exit status
    def exec(args = [])
      # TODO: implement
    end

    # Returns true when the invocation requires an interactive TTY.
    #
    # @return [Boolean]
    def interactive?
      # TODO: implement
    end

    private

    # Resolves the full path of {#program_name} inside the container image.
    #
    # @return [String] absolute program path
    def resolve_program_from_argv
      # TODO: implement
    end

    # Returns flags that are always passed to `podman run` regardless of
    # caller-supplied {#podman_args}.
    #
    # @return [Hash] flag name → value pairs
    def hardcoded_flags
      # TODO: implement
    end

    # Builds the list of volume mounts to pass to the container runtime.
    #
    # @return [Array] list of mount specifiers
    def mounts
      # TODO: implement
    end
  end
end
