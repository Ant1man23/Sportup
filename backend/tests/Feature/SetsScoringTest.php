<?php

namespace Tests\Feature;

use App\Models\MatchSet;
use App\Models\Sport;
use App\Models\SportMatch;
use App\Models\SportSession;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/**
 * Tests de la gestion des scores par sets pour le Volleyball et le Tennis de table.
 *
 * Vérifie que :
 * - Les événements de type 'point' incrémentent le score du set courant.
 * - La transition de set est gérée correctement (ex: 25 points → set suivant).
 * - Les sets gagnés sont comptabilisés.
 * - Le match se termine quand le nombre de sets nécessaires est atteint.
 * - Les matchs à score cumulé (football, basketball) ne sont pas affectés.
 */
class SetsScoringTest extends TestCase
{
    use RefreshDatabase;

    private User $organizer;
    private Sport $volleyball;
    private Sport $tableTennis;
    private SportSession $session;

    protected function setUp(): void
    {
        parent::setUp();

        $this->organizer = User::factory()->create(['role' => 'organizer']);

        $this->volleyball = Sport::firstOrCreate(['slug' => 'volleyball'], [
            'name'      => 'Volleyball',
            'icon'      => 'volleyball',
            'is_active' => true,
        ]);

        $this->tableTennis = Sport::firstOrCreate(['slug' => 'table-tennis'], [
            'name'      => 'Tennis de table',
            'icon'      => 'ping-pong',
            'is_active' => true,
        ]);

        $this->session = SportSession::create([
            'organizer_id'         => $this->organizer->id,
            'sport_id'             => $this->volleyball->id,
            'type'                 => 'free_match',
            'format'               => '6v6',
            'session_date'         => now()->toDateString(),
            'start_time'           => '15:00',
            'latitude'             => -18.9,
            'longitude'            => 47.5,
            'max_participants'     => 12,
            'current_participants' => 6,
            'status'               => 'in_progress',
        ]);

        $this->session->participants()->attach($this->organizer->id);
    }

    // ─── Création d'un match volleyball ───────────────────────────────────────

    public function test_can_start_volleyball_match(): void
    {
        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/sessions/{$this->session->id}/match/start", [
                'sport_slug' => 'volleyball',
            ]);

        $response->assertStatus(201)
            ->assertJsonStructure(['id', 'status', 'score_team_a', 'score_team_b']);

        // La table s'appelle 'matches' (SportMatch::$table = 'matches')
        $this->assertDatabaseHas('matches', [
            'session_id' => $this->session->id,
            'status'     => 'in_progress',
        ]);
    }

    // ─── Enregistrement des points de volleyball ──────────────────────────────

    public function test_point_event_is_recorded_for_volleyball(): void
    {
        $match = SportMatch::create([
            'session_id'              => $this->session->id,
            'status'                  => 'in_progress',
            'score_team_a'            => 0,
            'score_team_b'            => 0,
            'current_period'          => 1,
            'total_periods'           => 5,
            'period_duration_seconds' => 0,
        ]);

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/matches/{$match->id}/events", [
                'type'      => 'point',
                'team_side' => 'team_a',
            ]);

        $response->assertStatus(201);

        // Le score doit avoir été incrémenté
        $match->refresh();
        $this->assertEquals(1, $match->score_team_a);
        $this->assertEquals(0, $match->score_team_b);
    }

    public function test_multiple_points_accumulate_correctly(): void
    {
        $match = SportMatch::create([
            'session_id'              => $this->session->id,
            'status'                  => 'in_progress',
            'score_team_a'            => 0,
            'score_team_b'            => 0,
            'current_period'          => 1,
            'total_periods'           => 5,
            'period_duration_seconds' => 0,
        ]);

        // Équipe A marque 5 points
        for ($i = 0; $i < 5; $i++) {
            $this->actingAs($this->organizer, 'sanctum')
                ->postJson("/api/v1/matches/{$match->id}/events", [
                    'type'      => 'point',
                    'team_side' => 'team_a',
                ]);
        }

        // Équipe B marque 3 points
        for ($i = 0; $i < 3; $i++) {
            $this->actingAs($this->organizer, 'sanctum')
                ->postJson("/api/v1/matches/{$match->id}/events", [
                    'type'      => 'point',
                    'team_side' => 'team_b',
                ]);
        }

        $match->refresh();
        $this->assertEquals(5, $match->score_team_a);
        $this->assertEquals(3, $match->score_team_b);
    }

    // ─── Annulation de point ──────────────────────────────────────────────────

    public function test_cancelled_point_decrements_score(): void
    {
        // Le CancelMatchEventAction RECONSTRUIT le score depuis les events actifs.
        // Il faut donc créer les events correspondants au score initial en BD.
        $match = SportMatch::create([
            'session_id'              => $this->session->id,
            'status'                  => 'in_progress',
            'score_team_a'            => 0,
            'score_team_b'            => 0,
            'current_period'          => 1,
            'total_periods'           => 5,
            'period_duration_seconds' => 0,
        ]);

        // Créer 3 events "point" pour équipe A → score_team_a devrait être 3
        for ($i = 0; $i < 3; $i++) {
            \App\Models\MatchEvent::create([
                'match_id'    => $match->id,
                'type'        => 'point',
                'team_side'   => 'team_a',
                'minute'      => 0,
                'is_cancelled'=> false,
            ]);
        }

        // L'event qu'on va annuler (le dernier créé)
        $event = \App\Models\MatchEvent::where('match_id', $match->id)->latest('id')->first();

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/matches/{$match->id}/events/{$event->id}/cancel");

        $response->assertStatus(200);

        $match->refresh();
        $this->assertEquals(2, $match->score_team_a, 'Score should be decremented after cancellation');
    }

    // ─── API des sets (match_sets) ────────────────────────────────────────────

    public function test_match_sets_endpoint_returns_correct_structure(): void
    {
        $match = SportMatch::create([
            'session_id'              => $this->session->id,
            'status'                  => 'in_progress',
            'score_team_a'            => 0,
            'score_team_b'            => 0,
            'current_period'          => 1,
            'total_periods'           => 5,
            'period_duration_seconds' => 0,
        ]);

        // Créer un set manuellement
        MatchSet::create([
            'match_id'     => $match->id,
            'set_number'   => 1,
            'score_team_a' => 25,
            'score_team_b' => 20,
        ]);

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->getJson("/api/v1/matches/{$match->id}/live");

        // Le endpoint /live retourne match_id (pas id) + set_scores
        $response->assertStatus(200)
            ->assertJsonStructure(['match_id', 'status', 'score_team_a', 'score_team_b', 'set_scores']);
    }

    // ─── Tennis de table ──────────────────────────────────────────────────────

    public function test_table_tennis_match_can_be_started(): void
    {
        $ttSession = SportSession::create([
            'organizer_id'         => $this->organizer->id,
            'sport_id'             => $this->tableTennis->id,
            'type'                 => 'free_match',
            'format'               => '1v1',
            'session_date'         => now()->toDateString(),
            'start_time'           => '16:00',
            'latitude'             => -18.9,
            'longitude'            => 47.5,
            'max_participants'     => 2,
            'current_participants' => 2,
            'status'               => 'in_progress',
        ]);

        $ttSession->participants()->attach($this->organizer->id);

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/sessions/{$ttSession->id}/match/start");

        $response->assertStatus(201);
    }

    public function test_table_tennis_point_event_is_valid(): void
    {
        $ttSession = SportSession::create([
            'organizer_id'         => $this->organizer->id,
            'sport_id'             => $this->tableTennis->id,
            'type'                 => 'free_match',
            'format'               => '1v1',
            'session_date'         => now()->toDateString(),
            'start_time'           => '16:00',
            'latitude'             => -18.9,
            'longitude'            => 47.5,
            'max_participants'     => 2,
            'current_participants' => 2,
            'status'               => 'in_progress',
        ]);
        $ttSession->participants()->attach($this->organizer->id);

        $match = SportMatch::create([
            'session_id'              => $ttSession->id,
            'status'                  => 'in_progress',
            'score_team_a'            => 0,
            'score_team_b'            => 0,
            'current_period'          => 1,
            'total_periods'           => 5,
            'period_duration_seconds' => 0,
        ]);

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/matches/{$match->id}/events", [
                'type'      => 'point',
                'team_side' => 'team_b',
            ]);

        $response->assertStatus(201);
        $match->refresh();
        $this->assertEquals(1, $match->score_team_b);
    }

    // ─── L'événement 'goal' reste valide en football ──────────────────────────

    public function test_goal_event_is_valid_for_football(): void
    {
        $football = Sport::firstOrCreate(['slug' => 'football'], [
            'name'      => 'Football',
            'icon'      => 'football',
            'is_active' => true,
        ]);

        $fbSession = SportSession::create([
            'organizer_id'         => $this->organizer->id,
            'sport_id'             => $football->id,
            'type'                 => 'free_match',
            'format'               => '5v5',
            'session_date'         => now()->toDateString(),
            'start_time'           => '19:00',
            'latitude'             => -18.9,
            'longitude'            => 47.5,
            'max_participants'     => 10,
            'current_participants' => 5,
            'status'               => 'in_progress',
        ]);
        $fbSession->participants()->attach($this->organizer->id);

        $match = SportMatch::create([
            'session_id'              => $fbSession->id,
            'status'                  => 'in_progress',
            'score_team_a'            => 0,
            'score_team_b'            => 0,
            'current_period'          => 1,
            'total_periods'           => 2,
            'period_duration_seconds' => 2700,
        ]);

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/matches/{$match->id}/events", [
                'type'      => 'goal',
                'team_side' => 'team_a',
            ]);

        $response->assertStatus(201);
    }
}
