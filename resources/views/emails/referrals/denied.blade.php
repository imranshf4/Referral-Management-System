@component('mail::message')
# Referral Denied

Hello {{ $referral->referrer->name }},

Unfortunately, your referral **#{{ $referral->id }}** has been denied.

@if($referral->reason)
**Reason:** {{ $referral->reason }}
@endif

Thank you for using our referral program.

Thanks,<br>
{{ config('app.name') }}
@endcomponent
