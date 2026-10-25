import { create } from 'zustand';

// ─── Types ────────────────────────────────────────────────────────────────────

export type MatchStatus = 'pending' | 'in_progress' | 'paused' | 'half_time' | 'finished';

export interface LiveEvent {
  id: number;
  type: string;
  player_name?: string;
  team: 'A' | 'B';
  time_seconds: number;
  cancelled?: boolean;
}

export interface LiveMatchState {
  matchId: number | null;
  status: MatchStatus;
  scoreA: number;
  scoreB: number;
  currentPeriod: number;
  totalPeriods: number;
  elapsedSeconds: number;
  events: LiveEvent[];
  // Sets (volleyball / ping-pong)
  sets: Array<{ set_number: number; score_a: number; score_b: number }>;
  setsWonA: number;
  setsWonB: number;
  isSetsSport: boolean;
}

interface MatchStoreState extends LiveMatchState {
  setMatch: (state: Partial<LiveMatchState>) => void;
  updateScore: (scoreA: number, scoreB: number) => void;
  addEvent: (event: LiveEvent) => void;
  cancelEvent: (eventId: number) => void;
  nextPeriod: () => void;
  setStatus: (status: MatchStatus) => void;
  tick: () => void;
  reset: () => void;
}

// ─── Initial state ────────────────────────────────────────────────────────────

const INITIAL: LiveMatchState = {
  matchId: null,
  status: 'pending',
  scoreA: 0,
  scoreB: 0,
  currentPeriod: 1,
  totalPeriods: 2,
  elapsedSeconds: 0,
  events: [],
  sets: [],
  setsWonA: 0,
  setsWonB: 0,
  isSetsSport: false,
};

// ─── Store ────────────────────────────────────────────────────────────────────

export const useMatchStore = create<MatchStoreState>((set, get) => ({
  ...INITIAL,

  setMatch: (state) => set((prev) => ({ ...prev, ...state })),

  updateScore: (scoreA, scoreB) => set({ scoreA, scoreB }),

  addEvent: (event) =>
    set((state) => ({ events: [event, ...state.events] })),

  cancelEvent: (eventId) =>
    set((state) => ({
      events: state.events.map((e) =>
        e.id === eventId ? { ...e, cancelled: true } : e
      ),
    })),

  nextPeriod: () =>
    set((state) => ({
      currentPeriod: Math.min(state.currentPeriod + 1, state.totalPeriods),
      elapsedSeconds: 0,
      status: state.currentPeriod >= state.totalPeriods ? 'finished' : 'in_progress',
    })),

  setStatus: (status) => set({ status }),

  /** Appelé par setInterval chaque seconde pendant le match live */
  tick: () => {
    const { status, elapsedSeconds } = get();
    if (status === 'in_progress') {
      set({ elapsedSeconds: elapsedSeconds + 1 });
    }
  },

  reset: () => set(INITIAL),
}));
