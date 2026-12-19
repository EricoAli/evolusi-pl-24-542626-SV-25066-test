<?php

test('api status endpoint returns ok json', function () {
    $response = $this->getJson('/api/status');

    $response->assertStatus(200)
        ->assertJsonStructure([
            'status',
            'service',
            'course',
            'framework',
            'php_version',
            'environment',
            'timestamp',
        ])
        ->assertJson([
            'status' => 'ok',
            'course' => 'Konstruksi dan Evolusi Perangkat Lunak',
        ]);
});
