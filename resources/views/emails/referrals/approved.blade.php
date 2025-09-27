@component('mail::message')
# Referral Approved 🎉

Hello {{ $referral->referrer->name }},

Good news! Your referral **#{{ $referral->id }}** has been approved. ✅

@if($referral->bonus_points)
You’ve also earned **{{ $referral->bonus_points }} points** as a reward!
@endif

Thank you for participating in our referral program.

Thanks,  
{{ config('app.name') }}
@endcomponent
