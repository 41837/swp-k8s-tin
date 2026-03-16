<?php

namespace TinT\PhpEventDrivenWebapp\Logger;

class Logger
{
    public static function log($message)
    {
        $file = __DIR__ . '/../../logs/app.log';
        $time = date("Y-m-d H:i:s");

        file_put_contents($file, "[$time] $message\n", FILE_APPEND);
    }
}