<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        // Mantiene PHP, Carbon y Laravel alineados con la zona horaria de la
        // aplicación. El sistema operativo puede permanecer en UTC.
        date_default_timezone_set((string) config('app.timezone', 'America/Guayaquil'));
    }
}
