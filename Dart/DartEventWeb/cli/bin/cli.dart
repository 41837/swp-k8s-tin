import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

void logMessage(String message) {
  print("[LOG] ${DateTime.now()} : $message");
}

Response getEvent(Request request) {

  logMessage("Event API called");

  final data = {
    "status": "success",
    "message": "Dart Event Driven API",
    "time": DateTime.now().toString()
  };

  return Response.ok(
    jsonEncode(data),
    headers: {'Content-Type': 'application/json'},
  );
}

void main() async {

  final router = Router();

  router.get('/event', getEvent);

  final handler = Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router);

  final server = await io.serve(handler, 'localhost', 8080);

  logMessage("Server started at port ${server.port}");
}