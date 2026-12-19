<?php

use Illuminate\Support\Facades\Route;

Route::get('/status', function () {
    return response()->json([
        'status' => 'ok',
        'service' => config('app.name', 'Laravel'),
        'course' => 'Konstruksi dan Evolusi Perangkat Lunak',
        'framework' => 'Laravel '.app()->version(),
        'php_version' => PHP_VERSION,
        'environment' => app()->environment(),
        'timestamp' => now()->toIso8601String(),
    ]);
});
