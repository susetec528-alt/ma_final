@component('mail::message')
# Hello {{ $user->name }},

Please verify your email address by clicking the button below.

@component('mail::button', ['url' => $verificationUrl])
Verify Email
@endcomponent

If you did not create an account, you can ignore this email.

Thanks,<br>
{{ config('app.name') }}
@endcomponent