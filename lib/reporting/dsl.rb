# frozen_string_literal: true

require 'tty-progressbar'

module Reporting
  # Convenience DSL for declaring render defaults and dispatching one or
  # many {Render} jobs in parallel.
  #
  # Extend (or include) into a class/module to expose class-level setters
  # for the common {Render} kwargs, then call {#render} with a single
  # report hash, an array of report hashes, or just per-call kwargs
  # (treated as a single report layered on the accumulated defaults).
  #
  # @example
  #   extend Reporting::DSL
  #
  #   report_name  'draft'
  #   max_jobs     4
  #
  #   render [
  #     { dataset_name: 'test', label: 'a' },
  #     { dataset_name: 'test', label: 'b' }
  #   ]
  #
  #   render dataset_name: 'test', label: 'c'

  module DSL
    # Hook so the module works both as `extend Reporting::DSL` and
    # `include Reporting::DSL` — in either case the convenience methods
    # end up at the class level on the extender.
    def self.included(base)
      base.extend(self)
    end

    # @return [Hash] accumulated defaults merged into every {Render} call
    def render_defaults
      @render_defaults ||= {}
    end

    # @return [Array<Render>, Render, nil] results from the most recent
    #   {#render} call; a single {Render} when one report was rendered,
    #   an array otherwise
    attr_reader :results

    # First-class setters mirroring {Render#initialize} kwargs, plus the
    # DSL-only :max_jobs. Each takes a single value and stores it in
    # {#render_defaults}.
    %i[
      dataset_name report_name report_title project_name image_name max_jobs
    ].each do |attr|
      define_method(attr) { |val| render_defaults[attr] = val }
    end

    # Override the project path. With no argument, delegates to
    # {Job.project_path} (the nearest ancestor containing `.git`).
    #
    # @param val [String, nil] explicit project path, or nil to read
    # @return [String]
    def project_path(val = nil)
      render_defaults[:project_path] = val if val
      render_defaults[:project_path] ||= Job.project_path
    end

    # Generic escape hatch for arbitrary defaults — useful for Quarto
    # `report_params` that don't have a dedicated setter.
    #
    # @param key [Symbol, String] parameter name
    # @param val [Object] parameter value
    # @return [Object] the stored value
    def param(key, val)
      render_defaults[key.to_sym] = val
    end

    # Render one or more reports in parallel.
    #
    # @param reports [Hash, Array<Hash>] a single report hash or an array
    #   of report hashes; each is merged on top of {#render_defaults}
    # @return [Render, Array<Render>] the renderer(s); single when one
    #   report was rendered, array otherwise
    def render(reports)
      reports = normalize_reports(reports)
      bars    = TTY::ProgressBar::Multi.new('render [:bar] :percent')
      queue   = Queue.new
      reports.each_with_index { |report, i| queue << [i, report] }
      results = Array.new(reports.size)
      jobs    = render_defaults[:max_jobs] || 1

      workers = Array.new([jobs, reports.size].min) do
        Thread.new do
          loop do
            i, report = begin
              queue.pop(true)
            rescue ThreadError
              break
            end
            name = [report[:dataset_name], report[:label]].compact.join('/')
            bar = bars.register("#{name} [:bar] :current/:total :percent")
            report = report.dup
            report.delete(:max_jobs)
            renderer = Reporting::Render.new(**report, bar: bar)
            renderer.perform
            results[i] = renderer
          end
        end
      end

      workers.each(&:value) # join + re-raise any worker exception
      @results = reports.size == 1 ? results.first : results
    end

    private

    def normalize_reports(reports)
      list =
        case reports
        when Hash  then [reports]
        when Array then reports
        else            raise ArgumentError, 'render requires a Hash or Array<Hash>'
        end
      list.map { |r| render_defaults.merge(r) }
    end
  end
end
