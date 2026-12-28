# frozen_string_literal: true

require_relative 'spec_helper'

# rubocop:disable Metrics/BlockLength
describe Reporting::Render do
  describe '#quarto_script' do
    let(:render) do
      Reporting::Render.new(
        project_path: '/tmp/project_stub',
        name: 'fervent_darwin',
        dataset_name: 'test',
        report_name: 'draft',
        label: 'default',
        report_title: 'Draft Report',
        param_a: 'value_a',
        param_b: 'value_b'
      )
    end

    it 'invokes quarto render against the report source' do
      _(render.quarto_script)
        .must_match(
          %r{quarto render \\\n\s*tmp/render/fervent_darwin/reports/draft\.qmd}
        )
    end

    it 'renders to html with no cache' do
      _(render.quarto_script).must_include '--to html'
      _(render.quarto_script).must_include '--no-cache'
    end

    it 'renders a single format and keeps the intermediate markdown' do
      _(render.quarto_script).wont_include 'gfm'
      _(render.quarto_script).must_include '--metadata keep-md:true'
    end

    it 'copies the intermediate markdown to the doc path' do
      _(render.quarto_script).must_include(
        '-name "draft.html.md" -exec cp {} ' \
        'doc/test/draft/default/report.md'
      )
    end

    it 'passes report_params as --execute-param flags' do
      _(render.quarto_script).must_include '--execute-param "param_a:value_a"'
      _(render.quarto_script).must_include '--execute-param "param_b:value_b"'
    end

    it 'writes output under the public path' do
      _(render.quarto_script)
        .must_include '--output-dir "../../public/draft/default"'
    end

    it 'sets the title metadata when report_title is given' do
      _(render.quarto_script)
        .must_include '--metadata "title:Draft Report"'
    end

    it 'omits the title metadata when report_title is nil' do
      render = Reporting::Render.new(
        project_path: '/tmp/project_stub',
        name: 'fervent_darwin',
        dataset_name: 'test',
        report_name: 'draft',
        label: 'default'
      )
      _(render.quarto_script).wont_include '--metadata "title:'
    end

    it 'sets the resource-path metadata to the data directory' do
      _(render.quarto_script)
        .must_include "--metadata \"resource-path:['../../data/test/default']\""
    end
  end
end
# rubocop:enable Metrics/BlockLength
