use actix_web::{get, App, HttpServer, Responder, HttpResponse};
use serde::Serialize;
use log::info;

#[derive(Serialize)]
struct ApiResponse {
    status: String,
    message: String,
}

#[get("/")]
async fn home() -> impl Responder {

    info!("Home API called");

    let response = ApiResponse {
        status: "success".to_string(),
        message: "Rust Event Driven Web API".to_string(),
    };

    HttpResponse::Ok().json(response)
}

#[actix_web::main]
async fn main() -> std::io::Result<()> {

    env_logger::init();

    info!("Server started at http://127.0.0.1:8080");

    HttpServer::new(|| {
        App::new()
            .service(home)
    })
    .bind(("127.0.0.1", 8080))?
    .run()
    .await
}   