<?php

declare(strict_types=1);

namespace App\Tests\Integration;

use Symfony\Bundle\FrameworkBundle\Test\WebTestCase;

final class HealthControllerTestTest extends WebTestCase
{
    public function testSomething(): void
    {
        self::createClient()->request('GET', '/api/health');

        $this->assertResponseIsSuccessful();
    }
}
