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
        return $this->hasOne(PointLedger::class, 'referral_id', 'id')->select('id', 'points', 'type', 'referral_id', 'transaction_id', 'meta')->withDefault([
            'points' => 0,
            'type' => null,
            'transaction_id' => null,
            'meta' => null,
        ]);;
    }
}
