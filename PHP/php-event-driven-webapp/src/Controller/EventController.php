<?php

namespace TinT\PhpEventDrivenWebapp\Controller;

use TinT\PhpEventDrivenWebapp\Event\EventDispatcher;
use TinT\PhpEventDrivenWebapp\Logger\Logger;

class EventController
{
    public function handle(EventDispatcher $dispatcher)
    {
        $dispatcher->listen("api.visit", function ($data) {
            Logger::log("API visited: " . json_encode($data));
        });

        $dispatcher->dispatch("api.visit", [
            "ip" => $_SERVER['REMOTE_ADDR'],
            "time" => date("Y-m-d H:i:s")
        ]);

        return [
            "status" => "success",
            "message" => "Event handled"
        ];
    }
}