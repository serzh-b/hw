<?php

namespace Core;

class Validator
{
    private const MAX_EMAIL_LENGTH = 254;
    private const MAX_LOCAL_LENGTH = 64;
    private const MAX_DOMAIN_LENGTH = 255;
    private const MAX_LABEL_LENGTH = 63;

    public function verify(string $email): Result
    {
        $email = trim($email);

        $checks = [
            'format' => $this->checkFormat($email),
            'dns'    => $this->checkDns($email),
        ];

        return new Result(
            !in_array(false, $checks, true),
            $checks
        );
    }

    public function massVerify(array $emails): array
    {
        return array_map(
            fn (string $email) => $this->verify($email),
            $emails
        );
    }

    private function checkFormat(string $email): bool
    {
        if (strlen($email) > self::MAX_EMAIL_LENGTH) {
            return false;
        }

        if (!str_contains($email, '@')) {
            return false;
        }

        [$local, $domain] = explode('@', $email, 2);

        if (
            $local === '' ||
            $domain === '' ||
            strlen($local) > self::MAX_LOCAL_LENGTH ||
            strlen($domain) > self::MAX_DOMAIN_LENGTH
        ) {
            return false;
        }

        // Базовый regex для local-part
        if (!preg_match(
            '/^[a-zA-Z0-9.!#$%&\'*+\/=?^_`{|}~-]+$/',
            $local
        )) {
            return false;
        }

        // local-part не может начинаться / заканчиваться точкой
        if ($local[0] === '.' || str_ends_with($local, '.')) {
            return false;
        }

        // две точки подряд запрещены
        if (str_contains($local, '..') || str_contains($domain, '..')) {
            return false;
        }

        // Домен должен содержать точку
        if (!str_contains($domain, '.')) {
            return false;
        }

        return $this->isValidDomain($domain);
    }

    private function isValidDomain(string $domain): bool
    {
        $domain = strtolower($domain);
        $labels = explode('.', $domain);

        foreach ($labels as $label) {
            if (
                $label === '' ||
                strlen($label) > self::MAX_LABEL_LENGTH ||
                !preg_match('/^[a-z0-9-]+$/', $label) ||
                $label[0] === '-' ||
                str_ends_with($label, '-')
            ) {
                return false;
            }
        }

        return $this->isValidTld(end($labels));
    }

    private function isValidTld(string $tld): bool
    {
        // TLD не может быть только цифрами
        if (ctype_digit($tld)) {
            return false;
        }

        // должен содержать хотя бы одну букву
        return preg_match('/[a-z]/', $tld) === 1;
    }

    private function checkDns(string $email): bool
    {
        $domain = substr(strrchr($email, '@'), 1);

        if ($domain === false || $domain === '') {
            return false;
        }

        return checkdnsrr($domain, 'MX') || checkdnsrr($domain, 'A');
    }
}
