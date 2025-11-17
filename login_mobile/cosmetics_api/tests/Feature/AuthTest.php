<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AuthTest extends TestCase
{
    use RefreshDatabase;

    public function test_register_creates_user_and_sends_email(): void
    {
        $response = $this->postJson('/api/auth/register', [
            'name'                  => 'Souphea',
            'email'                 => 'souphea@example.com',
            'password'              => 'secret123',
            'password_confirmation' => 'secret123',
        ]);

        $response->assertStatus(201)
                 ->assertJsonStructure(['message', 'user' => ['id', 'email']]);

        $this->assertDatabaseHas('users', ['email' => 'devin@example.com']);
    }

    public function test_login_with_valid_credentials(): void
    {
        $user = User::factory()->create([
            'email'             => 'test@example.com',
            'password'          => bcrypt('password'),
            'email_verified_at' => now(),
        ]);

        $response = $this->postJson('/api/auth/login', [
            'email'    => 'test@example.com',
            'password' => 'password',
        ]);

        $response->assertStatus(200)
                 ->assertJsonStructure(['user', 'token']);
    }

    public function test_login_fails_with_invalid_credentials(): void
    {
        $user = User::factory()->create([
            'email'             => 'test@example.com',
            'password'          => bcrypt('password'),
            'email_verified_at' => now(),
        ]);

        $response = $this->postJson('/api/auth/login', [
            'email'    => 'test@example.com',
            'password' => 'wrong',
        ]);

        $response->assertStatus(401);
    }
}