<?php
declare(strict_types=1);

namespace Demo\Tests;

use Demo\RequestBuilder;
use PHPUnit\Framework\TestCase;

final class RequestBuilderTest extends TestCase
{
    public function testBuildsGetRequest(): void
    {
        $r = RequestBuilder::get('https://example.com/x', ['Accept' => 'application/json']);
        $this->assertSame('GET', $r->getMethod());
        $this->assertSame('application/json', $r->getHeaderLine('Accept'));
    }

    public function testDescribe(): void
    {
        $r = RequestBuilder::get('https://example.com/x');
        $this->assertSame('GET https://example.com/x', RequestBuilder::describe($r));
    }
}
