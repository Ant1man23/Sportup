// ─── Sports ───────────────────────────────────────────────────────────────────

/** Miroir de la colonne `sports.slug` en base de données */
export type SportSlug =
  | 'football'
  | 'football-5v5'
  | 'basketball'
  | 'basketball-3x3'
  | 'volleyball'
  | 'table-tennis'
  | 'athletics';

// ─── Users & Roles ────────────────────────────────────────────────────────────

/** Miroir de l'enum `users.role` */
export type UserRole =
  | 'player'
  | 'team_manager'
  | 'organizer'
  | 'referee'
  | 'spectator'
  | 'admin';

/** Miroir de l'enum `users.level` */
export type SkillLevel = 'beginner' | 'intermediate' | 'advanced';

// ─── Match Events ─────────────────────────────────────────────────────────────

/**
 * Miroir de l'enum `match_events.type` — V1 + V2 (assists, rebounds, etc.)
 * ⚠️  Toute modification de l'enum SQL doit être reflétée ici.
 */
export type MatchEventType =
  | 'goal'
  | 'assist'
  | 'basket'
  | 'point'
  | 'rebound'
  | 'block'
  | 'steal'
  | 'foul'
  | 'card_yellow'
  | 'card_red'
  | 'substitution';

// ─── Notifications ────────────────────────────────────────────────────────────

/**
 * Miroir du champ `notifications.type` — V1 + V2.
 * ⚠️  Toute nouvelle notification côté serveur doit être ajoutée ici.
 */
export type NotificationType =
  | 'session_reminder'
  | 'session_invitation'
  | 'session_cancelled'
  | 'team_invitation'
  | 'tournament_invitation'
  | 'tournament_registration'
  | 'tournament_draw'
  | 'tournament_match_scheduled'
  | 'new_message'
  | 'match_result'
  | 'system'
  // Preference / notification-screen types
  | 'participant'
  | 'spots'
  | 'reminder'
  | 'match_start';

// ─── Sessions ─────────────────────────────────────────────────────────────────

export type SessionType = 'find_players' | 'find_opponent' | 'free_match';
export type SessionStatus = 'open' | 'full' | 'in_progress' | 'finished' | 'cancelled';

// ─── Tournaments ──────────────────────────────────────────────────────────────

export type TournamentFormat = 'groups' | 'knockout' | 'groups_then_knockout';
export type TournamentStatus = 'draft' | 'open' | 'registration' | 'in_progress' | 'finished' | 'cancelled';
export type TournamentStage = 'group' | 'round_of_16' | 'quarter' | 'semi' | 'final' | 'third_place';

export interface Tournament {
  id: number;
  name: string;
  format: TournamentFormat;
  sport?: {
    id: number;
    name: string;
    slug: SportSlug;
    color_hex?: string;
  };
  organizer?: {
    id: number;
    username: string;
  };
  starts_on?: string;
  start_date?: string;
  end_date?: string;
  location?: string;
  city?: string;
  max_teams: number;
  teams_count: number;
  prize_pool?: string;
  status: TournamentStatus;
  is_featured: boolean;
  description?: string;
  teams?: TournamentTeam[];
}

export interface TournamentTeam {
  id: number;
  name: string;
  initials: string;
  logo_path?: string;
  group_label?: string;
  seed?: number;
  pivot_status: string;
}

export interface TournamentStanding {
  team_id: number;
  team_name: string;
  team_logo?: string;
  played: number;
  wins: number;
  draws: number;
  losses: number;
  points_for: number;
  points_against: number;
  goal_diff: number;
  points: number;
}

export interface TournamentMatch {
  id: number;
  stage: TournamentStage;
  round_number: number;
  status: string;
  score_team_a: number;
  score_team_b: number;
  team_a?: { id: number; name: string };
  team_b?: { id: number; name: string };
}

// ─── Teams ────────────────────────────────────────────────────────────────────

export type TeamRole = 'captain' | 'vice_captain' | 'member';

export interface TeamInvitation {
  id: number;
  team_id: number;
  user_id: number;
  invited_by: number;
  status: 'pending' | 'accepted' | 'declined' | 'expired';
  team?: {
    id: number;
    name: string;
    sport?: { name: string; slug: string };
  };
  inviter?: {
    id: number;
    username: string;
  };
  created_at?: string;
}

// ─── Chat & Conversations ─────────────────────────────────────────────────────

export type ConversationType = 'session' | 'team' | 'direct';

export interface ConversationMessage {
  id: number;
  conversation_id?: number;
  body: string;
  image_url?: string | null;
  sender_id: number;
  sender: {
    id: number;
    username: string;
    photo_path?: string;
  };
  created_at: string;
}

// ─── Notifications ────────────────────────────────────────────────────────────

export interface NotificationPref {
  type: NotificationType;
  push_enabled: boolean;
}

// ─── Statistics ───────────────────────────────────────────────────────────────

export interface UserStatHistory {
  id: number;
  user_id: number;
  sport_id: number;
  match_id: number;
  stats_json: {
    goals?: number;
    points?: number;
    assists?: number;
    rebounds?: number;
    blocks?: number;
    steals?: number;
    result?: 'win' | 'loss' | 'draw';
  };
  played_at: string;
}

// ─── API Error ────────────────────────────────────────────────────────────────

export interface ApiError {
  error?: string;
  message: string;
  /** Présent si le serveur répond 426 Upgrade Required */
  min_version?: string;
  store_url?: string;
}

