# frozen_string_literal: true

require_relative 'lib/reporting/version'

# rubocop:disable Metrics/BlockLength
Gem::Specification.new do |spec|
  spec.name = 'reporting'
  spec.version = Reporting::VERSION
  spec.authors = ['Panayiotis']
  spec.email = ['1040249+panayiotis@users.noreply.github.com']

  spec.summary = 'Run Quarto reports inside Podman containers.'
  spec.description = 'Reporting wraps Quarto report rendering in a ' \
                     'Podman container, handling project path conventions, ' \
                     'volume mounts, and binstub generation.'
  spec.homepage = 'https://github.com/panayiotis/reporting'
  spec.required_ruby_version = '>= 3.1.0'

  spec.metadata['allowed_push_host'] = 'none'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = spec.homepage

  # Specify which files should be added to the gem when it is released.
  # `git ls-files -z` loads files added to git into the RubyGem.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(
    %w[git ls-files -z], chdir: __dir__, err: IO::NULL
  ) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(
          *%w[bin/ test/ spec/ features/ .git .github appveyor Gemfile]
        )
    end
  end
  spec.bindir = 'exe'
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  # Uncomment to register a new dependency of your gem
  # spec.add_dependency "example-gem", "~> 1.0"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
# rubocop:enable Metrics/BlockLength
