<?php

require_once __DIR__ . '/../vendor/autoload.php';

use TinT\PhpEventDrivenWebapp\Event\EventDispatcher;
use TinT\PhpEventDrivenWebapp\Controller\EventController;

header("Content-Type: application/json");

$dispatcher = new EventDispatcher();
$controller = new EventController();

$response = $controller->handle($dispatcher);

echo json_encode($response);