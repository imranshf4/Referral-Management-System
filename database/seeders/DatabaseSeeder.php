<?php

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\ReferralProfile;
use App\Models\Referral;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // Step 1: Create 10 users
        $users = User::factory(10)->create();
        $users->each(function ($user) {
            ReferralProfile::factory()->create(['user_id' => $user->id]);
        });
        $users = Referral::factory(20)->create();
    }
}
