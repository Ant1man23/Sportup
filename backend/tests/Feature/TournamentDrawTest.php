<?php

namespace Tests\Feature;

use App\Models\Sport;
use App\Models\SportMatch;
use App\Models\SportSession;
use App\Models\Team;
use App\Models\Tournament;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/**
 * Tests du tirage au sort des tournois (formats knockout, groups, groups_then_knockout).
 *
 * Vérifie que :
 * - Le tirage génère les bons matchs selon le format.
 * - Le statut du tournoi passe à in_progress.
 * - Les graines / groupes sont bien assignés.
 * - Un non-organisateur ne peut pas déclencher le tirage.
 * - On ne peut pas retirer si le tournoi n'a pas assez d'équipes.
 */
class TournamentDrawTest extends TestCase
{
    use RefreshDatabase;

    private User $organizer;
    private Sport $sport;
    private Tournament $tournament;

    protected function setUp(): void
    {
        parent::setUp();

        $this->organizer = User::factory()->create(['role' => 'organizer']);
        $this->sport     = Sport::firstOrCreate(['slug' => 'football'], [
            'name'      => 'Football',
            'icon'      => 'football',
            'is_active' => true,
        ]);
    }

    // ─── Helpers ──────────────────────────────────────────────────────────────

    private function createTournamentWithTeams(string $format, int $teamCount): Tournament
    {
        $tournament = Tournament::factory()->create([
            'organizer_id' => $this->organizer->id,
            'sport_id'     => $this->sport->id,
            'format'       => $format,
            'status'       => 'open',
            'max_teams'    => $teamCount,
        ]);

        for ($i = 0; $i < $teamCount; $i++) {
            $captain = User::factory()->create();
            $team    = Team::factory()->create([
                'captain_id' => $captain->id,
                'sport_id'   => $this->sport->id,
            ]);
            $tournament->teams()->attach($team->id, ['status' => 'accepted']);
        }

        return $tournament;
    }

    // ─── Format Knockout ──────────────────────────────────────────────────────

    public function test_knockout_draw_creates_correct_number_of_matches(): void
    {
        $tournament = $this->createTournamentWithTeams('knockout', 8);

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        $response->assertStatus(200);

        // 8 équipes → 4 matchs au premier tour
        $matchCount = \App\Models\SportMatch::where('tournament_id', $tournament->id)->count();
        $this->assertEquals(4, $matchCount);
    }

    public function test_knockout_draw_assigns_seeds_to_teams(): void
    {
        $tournament = $this->createTournamentWithTeams('knockout', 4);

        $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        // Vérifier que des graines ont été attribuées
        $pivot = \Illuminate\Support\Facades\DB::table('tournament_teams')
            ->where('tournament_id', $tournament->id)
            ->whereNotNull('seed')
            ->count();

        $this->assertGreaterThan(0, $pivot, 'Seeds should be assigned for knockout format');
    }

    public function test_knockout_draw_sets_tournament_status_to_in_progress(): void
    {
        $tournament = $this->createTournamentWithTeams('knockout', 4);

        $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        $this->assertDatabaseHas('tournaments', [
            'id'     => $tournament->id,
            'status' => 'in_progress',
        ]);
    }

    // ─── Format Groups ────────────────────────────────────────────────────────

    public function test_groups_draw_assigns_group_labels(): void
    {
        $tournament = $this->createTournamentWithTeams('groups', 8);

        $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        $groupLabels = \Illuminate\Support\Facades\DB::table('tournament_teams')
            ->where('tournament_id', $tournament->id)
            ->whereNotNull('group_label')
            ->distinct()
            ->pluck('group_label')
            ->sort()
            ->values()
            ->toArray();

        // 8 équipes → au moins 2 groupes (A, B)
        $this->assertContains('A', $groupLabels);
        $this->assertContains('B', $groupLabels);
    }

    public function test_groups_draw_creates_matches_for_each_group_pair(): void
    {
        $tournament = $this->createTournamentWithTeams('groups', 4);

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        $response->assertStatus(200);

        $matchCount = \App\Models\SportMatch::where('tournament_id', $tournament->id)->count();
        // 4 équipes → 2 matchs au premier tour
        $this->assertEquals(2, $matchCount);
    }

    // ─── Sécurité ─────────────────────────────────────────────────────────────

    public function test_non_organizer_cannot_trigger_draw(): void
    {
        $tournament = $this->createTournamentWithTeams('knockout', 4);
        $imposter   = User::factory()->create(['role' => 'player']);

        $response = $this->actingAs($imposter, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        $response->assertStatus(403);
    }

    public function test_another_organizer_cannot_trigger_draw(): void
    {
        $tournament = $this->createTournamentWithTeams('knockout', 4);
        $otherOrg   = User::factory()->create(['role' => 'organizer']);

        $response = $this->actingAs($otherOrg, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        $response->assertStatus(403);
    }

    public function test_draw_requires_minimum_2_teams(): void
    {
        $tournament = Tournament::factory()->create([
            'organizer_id' => $this->organizer->id,
            'sport_id'     => $this->sport->id,
            'format'       => 'knockout',
            'status'       => 'open',
        ]);

        // Seule 1 équipe
        $captain = User::factory()->create();
        $team    = Team::factory()->create(['captain_id' => $captain->id, 'sport_id' => $this->sport->id]);
        $tournament->teams()->attach($team->id, ['status' => 'accepted']);

        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        // Doit échouer avec 422 (pas assez d'équipes)
        $response->assertStatus(422);
    }

    public function test_cannot_draw_twice(): void
    {
        $tournament = $this->createTournamentWithTeams('knockout', 4);

        // Premier tirage
        $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw")
            ->assertStatus(200);

        // Deuxième tirage → doit être refusé (tournoi déjà in_progress)
        $response = $this->actingAs($this->organizer, 'sanctum')
            ->postJson("/api/v1/tournaments/{$tournament->id}/draw");

        $response->assertStatus(422);
    }
}
