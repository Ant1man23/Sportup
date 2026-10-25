<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

/**
 * Middleware de contrôle de version minimale de l'application mobile.
 *
 * L'app mobile envoie le header X-App-Version (ex: "2.1.0") à chaque requête.
 * Si la version est inférieure à la version minimale requise, on retourne 426
 * Upgrade Required avec un message guidant l'utilisateur vers le Store.
 *
 * Configuration dans config/app.php :
 *   'min_client_version'     => env('MIN_CLIENT_VERSION', '1.0.0'),
 *   'current_client_version' => env('CURRENT_CLIENT_VERSION', '2.0.0'),
 *
 * Ce middleware est appliqué sur toutes les routes authentifiées,
 * sauf les routes d'auth elles-mêmes.
 */
class CheckAppVersion
{
    /**
     * Minimum app version required to access the API.
     */
    private const MIN_VERSION = '1.0.0';

    public function handle(Request $request, Closure $next): Response
    {
        $minVersion     = env('MIN_CLIENT_VERSION', self::MIN_VERSION);
        $clientVersion  = $request->header('X-App-Version');

        // Si aucun header version → on laisse passer (compatibilité Postman / dev)
        if (empty($clientVersion)) {
            return $next($request);
        }

        // Comparer les versions sémantiques (ex: "1.9.0" vs "2.0.0")
        if (version_compare($clientVersion, $minVersion, '<')) {
            return response()->json([
                'error'           => 'app_version_outdated',
                'message'         => 'Votre application est trop ancienne. Veuillez la mettre à jour depuis le store.',
                'min_version'     => $minVersion,
                'client_version'  => $clientVersion,
                'store_url'       => 'https://play.google.com/store/apps/details?id=mg.sportup',
            ], 426); // 426 Upgrade Required
        }

        return $next($request);
    }
}
