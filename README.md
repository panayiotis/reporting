# Reporting

TODO: Delete this and the text below, and describe your gem

Welcome to your new gem! In this directory, you'll find the files you need to
be able to package up your Ruby library into a gem. Put your Ruby code in the
file `lib/reporting`. To experiment with that code, run `bin/console` for an
interactive prompt.

## Installation

This gem is published on GitHub only (not RubyGems.org).

Install the gem and add it to your application's Gemfile by executing:

```bash
bundle add reporting --git https://github.com/panayiotis/reporting.git
bundle install
```

## Usage

TODO: Write usage instructions here

## Expected project layout

`reporting` expects to be run from the root of a project that follows this
directory convention. All paths are relative to the project root
(`project_path`).

```text
{project_path}
├── src
│   ├── adhoc
│   │   └── {dataset_name}      # dataset-specific code
│   │       └── {report_name}.qmd  # dataset-specific report
│   ├── designs
│   │   └── {dataset_name}.qmd  # file with dataset-specific code
│   └── reports
│       └── {report_name}.qmd   # report source
├── data
│   └── {dataset_name}
│       └── {report_name}       # data_path when label is nil
│           └── {label}         # data_path when label is set
├── doc
│   └── {dataset_name}
│       └── {report_name}       # doc_path when label is nil
│           └── {label}         # doc_path when label is set
├── tmp
│   └── render
│       └── {name}              # render_path — keyed by job name
└── public
    └── {dataset_name}
        └── {report_name}       # public_path when label is nil
            └── {label}         # public_path when label is set
```

Each render runs Quarto once, to html. Its outputs land in:

- `public_path`: `report.html`, plus the `*.tsv`, `*.tsv.gz`, `*.zip` files
  and `plots` directory copied from `data_path`.
- `doc_path`: `report.md` and `figures/` — the intermediate markdown Quarto
  keeps after executing the code (Pandoc markdown, not GFM), mainly for AI
  agents debugging a rendered report. Its YAML front matter shows the qmd
  defaults, not the params passed to the render.
- `render_path`: staged sources, `script.sh`, `output.log` and Quarto's
  working files.

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then,
run `rake spec` to run the specs. You can also run `bin/console` for an
interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`.
To release a new version, update the version number in `version.rb`, and then
run `bundle exec rake release`, which will create a git tag for the version,
push git commits and the created tag, and push the `.gem` file to
[rubygems.org](https://rubygems.org).
