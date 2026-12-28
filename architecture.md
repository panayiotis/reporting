# Architecture

```mermaid
classDiagram
    class Cli {
        +render(*args) void
        +binstub(name, args) void
    }

    class Job {
        <<abstract>>
        @project_name String
        @image_name String
        @project_path String
        +project_path()$ String
        -real_project_path() String
        -generate_name() String
    }

    class Render {
        @name String
        @dataset_name String
        @report_name String
        @label String
        @report_params Hash
        @report_title String
        @output String
        @error_description String
        @error_location String
        @exit_status Integer
        @bar TTY::ProgressBar
        +perform() Integer
        +quarto_script() String
        +podman_script() String
        -perform_in_container() String
        -perform_in_host() String
        -in_container?() Boolean
        -prepare_directories() void
        -execute_params() Hash
        -from_source_dir(path) String
        -source_path() String
        -render_path() String
        -data_path() String
        -public_path() String
        -doc_path() String
        -mounts() Array~String~
        -parse_errors() void
    }

    class Binstub {
        @program_name String
        @args Array
        @podman_args Hash
        @podman_env Hash
        +exec(args) Integer
        +interactive?() Boolean
        -resolve_program_from_argv() String
        -hardcoded_flags() Hash
        -mounts() Array
    }

    class DSL {
        <<module>>
        @results Render | Array~Render~
        +render_defaults() Hash
        +dataset_name(val) void
        +report_name(val) void
        +report_title(val) void
        +project_name(val) void
        +image_name(val) void
        +max_jobs(val) void
        +project_path(val) String
        +param(key, val) Object
        +render(reports) Render | Array~Render~
        -normalize_reports(reports) Array~Hash~
    }

    Render <.. Cli : instantiates
    Render <.. DSL : instantiates
    Binstub <.. Cli : instantiates
    Render --|> Job
    Binstub --|> Job
```
