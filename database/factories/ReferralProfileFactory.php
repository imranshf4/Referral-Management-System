<?php

namespace Database\Factories;

use App\Models\ReferralProfile;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

class ReferralProfileFactory extends Factory
{
    protected $model = ReferralProfile::class;

    public function definition(): array
    {
        $user = User::inRandomOrder()->first();
        return [
            'user_id' => $user ? $user->id : User::factory(), 
            'referral_code' => strtoupper(Str::random(8)),   
            'referral_url' => $this->faker->url(),         
        ];
    }
}
