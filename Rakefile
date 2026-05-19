# frozen_string_literal: true

require 'bundler/gem_tasks'
require 'minitest/test_task'

Minitest::TestTask.create(:spec) do |t|
  t.libs = %w[lib spec .]
  t.test_globs = ['spec/**/*_spec.rb']
end

require 'rubocop/rake_task'

RuboCop::RakeTask.new

task default: %i[spec rubocop]
