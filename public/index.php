<?php
declare(strict_types=1);
require __DIR__ . '/../vendor/autoload.php';

use Demo\RequestBuilder;

$req = RequestBuilder::get('https://example.com/api/orders', ['Accept' => 'application/json']);
header('Content-Type: text/plain');
echo "DevRER demo app\n", RequestBuilder::describe($req), "\n";
