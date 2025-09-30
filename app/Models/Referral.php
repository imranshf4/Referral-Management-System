<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Referral extends Model
{
    use HasFactory;
    protected $guarded = ['id'];
    public function referrer()
    {
        return $this->belongsTo(User::class, 'referrer_id')->select('id', 'name', 'email', 'phone');
    }
    public function referredUser()
    {
        return $this->belongsTo(User::class, 'referred_user_id')->select('id', 'name', 'email', 'phone');
    }

    public function points()
    {
        return $this->hasOne(PointLedger::class, 'referral_id', 'id')
        ->select('id', 'points', 'referral_id') // only select needed fields
        ->withDefault([
            'points' => 0, // default 0 if no points
        ]);
}
}
