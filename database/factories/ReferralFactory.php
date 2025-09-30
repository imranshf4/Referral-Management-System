<?php

namespace Database\Factories;

use App\Models\Referral;
use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;

class ReferralFactory extends Factory
{
    protected $model = Referral::class;

    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        $users = User::all();

        // Pick a random referrer
        $referrer = $users->random();

        // Decide if referred user exists or just email/phone
        $hasReferredUser = $this->faker->boolean;

        if ($hasReferredUser && $users->count() > 1) {
            $referred = $users->where('id', '!=', $referrer->id)->random();

            return [
                'referrer_id' => $referrer->id,
                'referred_user_id' => $referred->id,
                'referred_email' => $referred->email,
                'referred_phone' => $referred->phone,
                'status' => 'pending',
                'admin_note' => null,
            ];
        }

        // Otherwise, create a referral for non-registered user
        return [
            'referrer_id' => $referrer->id,
            'referred_user_id' => null,
            'referred_email' => $this->faker->unique()->safeEmail(),
            'referred_phone' => $this->faker->phoneNumber(),
            'status' => 'pending',
            'admin_note' => null,
        ];
    }
}
