# frozen_string_literal: true

require 'bundler/gem_tasks'
require 'minitest/test_task'

Minitest::TestTask.create(:spec) do |t|
  t.libs = %w[lib spec .]
  t.test_globs = ['spec/**/*_spec.rb']
end

require 'rubocop/rake_task'

RuboCop::RakeTask.new

task default: %i[spec rubocop docs:api]

namespace :docs do
  desc 'Generate api.md from YARD annotations'
  task :api do
    require 'yard'

    YARD::Registry.clear
    YARD.parse('lib/**/*.rb')

    File.open('api.md', 'w') do |f|
      f.puts "# API Reference\n\n"

      order = %w[Reporting::Job Reporting::Render Reporting::Binstub Reporting::Cli]
      YARD::Registry.all(:class, :module)
        .sort_by { |c| order.index(c.path) || order.size }
        .each do |cls|
        all_methods = cls.meths(inherited: false, included: false)
        next if all_methods.empty?

        f.puts "## #{cls.path}\n\n"
        f.puts "#{cls.docstring}\n\n" unless cls.docstring.empty?

        attr_reader_names = (cls.attributes[:instance] || {})
          .filter_map { |_, access| access[:read]&.name }
          .to_set

        attr_methods, regular_methods = all_methods.partition do |m|
          m.scope == :instance && attr_reader_names.include?(m.name)
        end

        unless attr_methods.empty?
          f.puts '| Attribute | Description |'
          f.puts '|-----------|-------------|'

          attr_methods.sort_by(&:name).each do |m|
            ret   = m.tag(:return)
            type  = ret&.types&.join(', ')
            label = type ? "@#{m.name} #{type}" : "@#{m.name}"
            summary = ret&.text || m.docstring.summary
            desc    = summary.gsub('|', '\|').gsub("\n", ' ')
            f.puts "| `#{label}` | #{desc} |"
          end

          f.puts "\n"
        end

        next if regular_methods.empty?

        f.puts '| Method | Description |'
        f.puts '|--------|-------------|'

        regular_methods.sort_by(&:name).each do |m|
          params = m.parameters.map do |name, default|
            default ? "#{name}=#{default}" : name.to_s
          end.join(', ')

          vis     = m.visibility == :public ? '+' : '-'
          ret     = m.tag(:return)&.types&.join(', ')
          method  = [vis, "#{m.name}(#{params})", ret].compact.join(' ')
          summary = m.docstring.summary.gsub('|', '\|').gsub("\n", ' ')
          desc    = [params.empty? ? nil : params, summary].compact.join(' — ')

          f.puts "| `#{method}` | #{desc} |"
        end

        f.puts "\n"
      end
    end

    puts 'Generated api.md'
  end
end
