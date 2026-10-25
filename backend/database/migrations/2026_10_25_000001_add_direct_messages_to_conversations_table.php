<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

/**
 * Ajoute le support des conversations directes (DM) entre deux utilisateurs.
 *
 * Modifications :
 *   - `type` : ajout de la valeur 'direct' à l'enum
 *   - `user_a_id` / `user_b_id` : identifiants triés de la paire DM (toujours user_a < user_b)
 *   - Contrainte d'unicité sur (type, user_a_id, user_b_id) pour éviter les doublons
 */
return new class extends Migration
{
    public function up(): void
    {
        // 1. Modifier l'enum type pour inclure 'direct'
        Schema::table('conversations', function (Blueprint $table) {
            $table->string('type', 20)->change(); // passe de ENUM à VARCHAR pour flexibilité
            $table->unsignedBigInteger('user_a_id')->nullable()->after('team_id');
            $table->unsignedBigInteger('user_b_id')->nullable()->after('user_a_id');

            $table->foreign('user_a_id')->references('id')->on('users')->onDelete('cascade');
            $table->foreign('user_b_id')->references('id')->on('users')->onDelete('cascade');

            // Contrainte d'unicité : une seule conversation directe par paire
            $table->unique(['user_a_id', 'user_b_id'], 'uq_direct_conversation');
        });
    }

    public function down(): void
    {
        Schema::table('conversations', function (Blueprint $table) {
            $table->dropForeign(['user_a_id']);
            $table->dropForeign(['user_b_id']);
            $table->dropUnique('uq_direct_conversation');
            $table->dropColumn(['user_a_id', 'user_b_id']);
        });
    }
};
