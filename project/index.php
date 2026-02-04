<?php

require_once __DIR__ . '/../vendor/autoload.php';

use Core\Validator;

$verifier = new Validator();

$emails = [
    'test@example.com',
    'user.name@example.com',
    'user_name@example.com',
    'user-name@example.com',
    'user+tag@example.com',
    'u@example.com',
    'test123@example.co',
    'test@example.co.uk',
    'plainaddress',
    '@example.com',
    'test@',
    'test@example',
    'test@.com'
];

$results = $verifier->massVerify($emails);

foreach ($results as $index => $result) {
    echo "Email: " . $emails[$index] . " - " .
        ($result->isValid() ? "VALID." : "INVALID.") .
        " Checks: " . json_encode($result->getChecks()) . "\n\n";
}
