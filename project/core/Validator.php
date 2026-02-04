<?php

namespace Core;

use InvalidArgumentException;

class Validator
{
    public function validate(string $input): void
    {
        if (!$this->validateNotEmpty($input)) {
            throw new InvalidArgumentException('Строка не может быть пустой');
        }

        if (!$this->validateBrackets($input)) {
            throw new InvalidArgumentException('Некорректное количество скобок или их расположение');
        }
    }

    private function validateNotEmpty(string $input): bool
    {
        return !empty(trim($input));
    }

    private function validateBrackets(string $input): bool
    {
        $openingBrackets  = [];

        $length = strlen($input);

        for ($i = 0; $i < $length; $i++) {
            $char = $input[$i];

            if ($char === '(') {
                $openingBrackets[] = $char;
            } elseif ($char === ')') {
                if (empty($openingBrackets)) {
                    return false;
                }

                array_pop($openingBrackets);
            }
        }

        return empty($stack);
    }
}