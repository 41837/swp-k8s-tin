# a. Source Code

The main source code of the application is located in:

    src/main.rs

------------------------------------------------------------------------

# b. Package Manager

This project uses **Cargo** as the package manager.

Example commands:

    cargo build
    cargo run
    cargo build --release

------------------------------------------------------------------------

## c. Dependency File

All dependencies required by the project are defined in:

    Cargo.toml

This file specifies the external libraries used by the application such
as the web framework and logging libraries.

------------------------------------------------------------------------

## d. App Runtime / OS Executable

After building the project, the executable file will be generated in:

    target/release/

Example executable:

    target/release/rust-event-web.exe

This executable file can be run directly to start the web server.

------------------------------------------------------------------------