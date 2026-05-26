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
        +perform() Integer
        -perform_in_container() Integer
        -perform_in_host() Integer
        +quarto_script() String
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

    Render <.. Cli : instantiates
    Binstub <.. Cli : instantiates
    Render --|> Job
    Binstub --|> Job
```
