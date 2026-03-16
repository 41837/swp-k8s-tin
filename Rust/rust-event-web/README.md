# Rust Event Driven Web Application

This project is a simple **Web Application developed using Rust**.\
The application runs an HTTP server and returns data in **JSON format**
when users access the API.\
It also includes **logging functionality** in the terminal.

------------------------------------------------------------------------

# 1. Rust Project Structure

The project is implemented using the Rust programming language and
organized according to the following components.

## a. Source Code

The main source code of the application is located in:

    src/main.rs

This file contains the main logic of the web application, including:

-   HTTP server configuration
-   API route handling
-   JSON response generation
-   Logging functionality

------------------------------------------------------------------------

## b. Package Manager

This project uses **Cargo** as the package manager.

Cargo is responsible for:

-   Managing project dependencies
-   Building the project
-   Running the application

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

# 2. Web Application (Event Driven)

The project is implemented as an **Event Driven Web Application**.\
The server waits for incoming HTTP requests and responds when an event
occurs.

System flow:

    Client (Browser)
            ↓
    HTTP Request
            ↓
    Rust Web Server
            ↓
    Event Handler
            ↓
    JSON Response

------------------------------------------------------------------------

## a. JSON Structure

When the user accesses the following URL:

    http://localhost:8080/

The application returns data in **JSON format**:

``` json
{
  "status": "success",
  "message": "Rust Event Driven Web API"
}
```

------------------------------------------------------------------------

## b. Logging

The application also supports **logging in the terminal**.

Run the application with logging enabled:

    $env:RUST_LOG="info"
    cargo run

Example output in terminal:

    Finished `dev` profile [unoptimized + debuginfo] target(s) in 1.25s
    Running `target\debug\rust-event-web.exe`

    [2026-03-14T10:30:42Z INFO  rust_event_web] Server started at http://127.0.0.1:8080
    [2026-03-14T10:30:42Z INFO  actix_server::builder] starting 22 workers
    [2026-03-14T10:30:42Z INFO  actix_server::server] Actix runtime found; starting in Actix runtime
    [2026-03-14T10:30:42Z INFO  actix_server::server] starting service: "actix-web-service-127.0.0.1:8080"
    [2026-03-14T10:30:51Z INFO  rust_event_web] Home API called

The log shows that:

-   The server started successfully
-   The web service is listening on port **8080**
-   The API endpoint was called by a client request

------------------------------------------------------------------------

# Conclusion

This project demonstrates a simple **Rust-based Event Driven Web
Application** that includes:

-   Rust project structure
-   Package management with Cargo
-   Dependency management using Cargo.toml
-   Executable runtime
-   JSON API response
-   Terminal logging



ผมใช้ Copilot ช่วยนะครับอาจารย์ ขอบคุณสำหรับการสอนวันนี้ครับ