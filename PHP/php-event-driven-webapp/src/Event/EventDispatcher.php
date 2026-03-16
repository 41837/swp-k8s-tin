<?php

namespace TinT\PhpEventDrivenWebapp\Event;

class EventDispatcher
{
    private $listeners = [];

    public function listen($event, callable $listener)
    {
        $this->listeners[$event][] = $listener;
    }

    public function dispatch($event, $data = [])
    {
        if (!empty($this->listeners[$event])) {
            foreach ($this->listeners[$event] as $listener) {
                $listener($data);
            }
        }
    }
}