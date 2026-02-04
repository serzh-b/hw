<?php

namespace Core;

class Result
{
    public function __construct(
        private bool $isValid,
        private array $checks
    ) {}

    public function isValid(): bool
    {
        return $this->isValid;
    }

    public function checks(): array
    {
        return $this->checks;
    }

    public function toArray(): array
    {
        return [
            'is_valid' => $this->isValid,
            'checks'   => $this->checks,
        ];
    }
}
