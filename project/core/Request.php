<?php

namespace Core;

class Request
{
    private Validator $validator;

    public function __construct()
    {
        $this->validator = new Validator();
    }

    public function handle(): void
    {
        $input = $_POST['string'] ?? '';
        $this->validator->validate($input);
    }
}