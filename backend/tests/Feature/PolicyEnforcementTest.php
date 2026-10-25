<?php

namespace Tests\Feature;

use App\Models\Sport;
use App\Models\SportMatch;
use App\Models\SportSession;
use App\Models\Team;
use App\Models\Tournament;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

/**
 * Tests de sécurité sur les Policies Laravel (SportMatchPolicy & SportSessionPolicy).
 *
 * Vérifie que :
 * - Seuls l'organisateur et l'arbitre assigné peuvent contrôler un match.
 * - Les spectateurs et joueurs non-autorisés reçoivent une 403.
 * - L'admin peut tout faire.
 */
class PolicyEnforcementTest extends TestCase
{
    use RefreshDatabase;

    private User $organizer;
    private User $assignedReferee;
    private User $randomPlayer;
    private User $admin;
    private Sport $sport;
    private SportSession $session;
    private SportMatch $match;

    protected function setUp(): void
    {
        parent::setUp();

        $this->organizer       = User::factory()->organizer()->create();
        $this->assignedReferee = User::factory()->referee()->create();
        $this->randomPlayer    = User::factory()->player()->create();
        $this->admin           = User::factory()->admin()->create();

        $this->sport = Sport::firstOrCreate(['slug' => 'football'], [
            'name'      => 'Football',
            'icon'      => 'football',
            'is_active' => true,
        ]);

        $this->session = SportSession::create([
            'organizer_id'         => $this->organizer->id,
            'referee_id'           => $this->assignedReferee->id,
            'sport_id'             => $this->sport->id,
            'type'                 => 'free_match',
            'format'               => '5v5',
            'session_date'         => now()->toDateString(),
            'start_time'           => '18:00',
            'latitude'             => -18.9,
            'longitude'            => 47.5,
            'max_participants'     => 10,
            'current_participants' => 5,
            'status'               => 'in_progress',
        ]);

        $this->match = SportMatch::create([
            'session_id'              => $this->session->id,
            'status'                  => 'in_progress',
            'score_team_a'            => 0,
            'score_team_b'            => 0,
            'current_period'          => 1,
            'total_periods'           => 2,
            'period_duration_seconds' => 2700,
        ]);
    }

    // ── Organisateur ──────────────────────────────────────────────────────────

    public function test_organizer_can_add_match_event(): void
    {
        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/matches/{$this->match->id}/events", [
                'type'      => 'goal',
                'team_side' => 'team_a',
            ]);

        $response->assertStatus(201);
    }

    public function test_organizer_can_finish_match(): void
    {
        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/matches/{$this->match->id}/finish");

        $response->assertStatus(200);
    }

    // ── Arbitre assigné ───────────────────────────────────────────────────────

    public function test_assigned_referee_can_add_match_event(): void
    {
        $response = $this->actingAs($this->assignedReferee, 'sanctum')
            ->postJson("/api/v1/matches/{$this->match->id}/events", [
                'type'      => 'card_yellow',
                'team_side' => 'team_b',
            ]);

        $response->assertStatus(201);
    }

    public function test_assigned_referee_can_pause_match(): void
    {
        $response = $this->actingAs($this->assignedReferee, 'sanctum')
            ->postJson("/api/v1/matches/{$this->match->id}/pause");

        $response->assertStatus(200);
    }

    // ── Joueur non autorisé ───────────────────────────────────────────────────

    public function test_random_player_cannot_add_match_event(): void
    {
        $response = $this->actingAs($this->randomPlayer, 'sanctum')
            ->postJson("/api/v1/matches/{$this->match->id}/events", [
                'type'      => 'goal',
                'team_side' => 'team_a',
            ]);

        $response->assertStatus(403);
    }

    public function test_random_player_cannot_finish_match(): void
    {
        $response = $this->actingAs($this->randomPlayer, 'sanctum')
            ->postJson("/api/v1/matches/{$this->match->id}/finish");

        $response->assertStatus(403);
    }

    public function test_random_player_cannot_pause_match(): void
    {
        $response = $this->actingAs($this->randomPlayer, 'sanctum')
            ->postJson("/api/v1/matches/{$this->match->id}/pause");

        $response->assertStatus(403);
    }

    public function test_random_player_cannot_cancel_event(): void
    {
        // Create an event first (as organizer)
        $event = \App\Models\MatchEvent::create([
            'match_id'           => $this->match->id,
            'type'               => 'goal',
            'team_side'          => 'team_a',
            'minute'             => 0,   // NOT NULL sans DEFAULT dans la BD
            'match_time_seconds' => 120,
            'is_cancelled'       => false,
        ]);

        $response = $this->actingAs($this->randomPlayer, 'sanctum')
            ->postJson("/api/v1/matches/{$this->match->id}/events/{$event->id}/cancel");

        $response->assertStatus(403);
    }

    // ── Admin ─────────────────────────────────────────────────────────────────

    public function test_admin_can_finish_any_match(): void
    {
        $response = $this->actingAs($this->admin, 'sanctum')
            ->postJson("/api/v1/matches/{$this->match->id}/finish");

        // Admin can always manage scores
        $response->assertStatus(200);
    }

    // ── Lecture publique ──────────────────────────────────────────────────────

    public function test_anyone_can_view_live_match_data(): void
    {
        $response = $this->actingAs($this->randomPlayer, 'sanctum')
            ->getJson("/api/v1/matches/{$this->match->id}/live");

        $response->assertStatus(200);
    }

    // ── Session Policy ────────────────────────────────────────────────────────

    public function test_non_participant_cannot_access_session_chat(): void
    {
        $outsider = User::factory()->create(['role' => 'player']);

        $response = $this->actingAs($outsider, 'sanctum')
            ->getJson("/api/v1/sessions/{$this->session->id}/conversation");

        // 403 si non participant — ou 404 si conversation inexistante (les deux sont acceptables)
        $this->assertTrue(
            in_array($response->status(), [403, 404]),
            "Expected 403 or 404 for non-participant chat access, got {$response->status()}"
        );
    }

    public function test_participant_can_access_session_chat(): void
    {
        $this->session->participants()->attach($this->organizer->id);

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->getJson("/api/v1/sessions/{$this->session->id}/conversation");

        // 200 si conversation créée, 404 si pas encore de conversation — les deux sont OK
        $this->assertTrue(
            in_array($response->status(), [200, 404]),
            "Expected 200 or 404 for participant, got {$response->status()}"
        );
    }

    // ── Tournoi : seul l'organisateur peut déclencher le tirage ──────────────

    public function test_only_organizer_can_trigger_tournament_draw(): void
    {
        $organizer  = User::factory()->create(['role' => 'organizer']);
        $imposter   = User::factory()->create(['role' => 'organizer']);
        $tournament = Tournament::factory()->create([
            'organizer_id' => $organizer->id,
            'sport_id'     => $this->sport->id,
            'status'       => 'open',
        ]);

        $response = $this->actingAs($imposter, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        $response->assertStatus(403);
    }
}
