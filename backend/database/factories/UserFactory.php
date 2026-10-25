<?php

namespace Database\Factories;

use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends Factory<User>
 */
class UserFactory extends Factory
{
    protected $model = User::class;

    public function definition(): array
    {
        return [
            'username'           => substr(fake()->userName(), 0, 30) . '_' . Str::lower(Str::random(6)),
            'email'              => fake()->unique()->safeEmail(),
            'email_verified_at'  => now(),
            'password'           => bcrypt('password'),
            'city'               => 'Antananarivo',
            'level'              => 'intermediate',
            'role'               => 'player',
            'remember_token'     => Str::random(10),
        ];
    }

    /**
     * State: create an admin user.
     */
    public function admin(): static
    {
        return $this->state(fn (array $attributes) => [
            'role' => 'admin',
        ]);
    }

    /**
     * State: create an organizer user.
     */
    public function organizer(): static
    {
        return $this->state(fn (array $attributes) => [
            'role' => 'organizer',
        ]);
    }

    /**
     * State: create a referee user.
     */
    public function referee(): static
    {
        return $this->state(fn (array $attributes) => [
            'role' => 'referee',
        ]);
    }

    /**
     * State: create a player user (default role, explicit for readability).
     */
    public function player(): static
    {
        return $this->state(fn (array $attributes) => [
            'role' => 'player',
        ]);
    }
}
