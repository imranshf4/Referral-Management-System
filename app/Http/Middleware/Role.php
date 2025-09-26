<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class Role
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next, string $guard): Response
    {
        if (!auth()->guard($guard)->check()) {
            switch ($guard) {
                case 'admin':
                    return redirect('/admin/login');
                case 'user':
                    return redirect('/');
                default:
                    return redirect('/');
            }
        }

        return $next($request);
    }
}
