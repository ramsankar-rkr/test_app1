<?php
declare(strict_types=1);

namespace Demo;

use GuzzleHttp\Psr7\Request;
use Psr\Http\Message\RequestInterface;

/** Tiny wrapper that builds PSR-7 requests using guzzlehttp/psr7. */
final class RequestBuilder
{
    public static function get(string $url, array $headers = []): RequestInterface
    {
        return new Request('GET', $url, $headers);
    }

    public static function describe(RequestInterface $r): string
    {
        return sprintf('%s %s', $r->getMethod(), $r->getUri());
    }
}
