import { create } from 'zustand';
import { persist, createJSONStorage } from 'zustand/middleware';
import AsyncStorage from '@react-native-async-storage/async-storage';
import type { Team } from '../features/teams/api/teamsApi';

// ─── Types ────────────────────────────────────────────────────────────────────

export type TeamRole = 'captain' | 'vice_captain' | 'member';

export interface MyTeamEntry {
  team: Team;
  role: TeamRole;
}

interface TeamStoreState {
  /** Équipes dont l'utilisateur est membre */
  myTeams: MyTeamEntry[];
  /** Équipe "active" (dernièrement consultée / principale) */
  activeTeamId: number | null;
  /** Filtres du listing public */
  filters: {
    sportId?: number;
    level?: 'beginner' | 'intermediate' | 'advanced';
    city?: string;
    lookingForOpponent?: boolean;
  };

  // Actions
  setMyTeams: (teams: MyTeamEntry[]) => void;
  addMyTeam: (entry: MyTeamEntry) => void;
  removeMyTeam: (teamId: number) => void;
  updateMyTeam: (teamId: number, updates: Partial<Team>) => void;
  setActiveTeam: (id: number | null) => void;
  setFilters: (f: Partial<TeamStoreState['filters']>) => void;
  resetFilters: () => void;
  clear: () => void;
}

// ─── Store ────────────────────────────────────────────────────────────────────

export const useTeamStore = create<TeamStoreState>()(
  persist(
    (set) => ({
      myTeams: [],
      activeTeamId: null,
      filters: {},

      setMyTeams: (teams) => set({ myTeams: teams }),

      addMyTeam: (entry) =>
        set((state) => {
          const exists = state.myTeams.some((e) => e.team.id === entry.team.id);
          if (exists) return state;
          return { myTeams: [...state.myTeams, entry] };
        }),

      removeMyTeam: (teamId) =>
        set((state) => ({
          myTeams: state.myTeams.filter((e) => e.team.id !== teamId),
          activeTeamId: state.activeTeamId === teamId ? null : state.activeTeamId,
        })),

      updateMyTeam: (teamId, updates) =>
        set((state) => ({
          myTeams: state.myTeams.map((e) =>
            e.team.id === teamId ? { ...e, team: { ...e.team, ...updates } } : e
          ),
        })),

      setActiveTeam: (id) => set({ activeTeamId: id }),

      setFilters: (f) =>
        set((state) => ({ filters: { ...state.filters, ...f } })),

      resetFilters: () => set({ filters: {} }),

      clear: () => set({ myTeams: [], activeTeamId: null, filters: {} }),
    }),
    {
      name: '@sportup_teams',
      storage: createJSONStorage(() => AsyncStorage),
      // Persister uniquement les identifiants — pas les objets Team complets
      partialize: (state) => ({
        activeTeamId: state.activeTeamId,
        myTeams: state.myTeams.map((e) => ({
          role: e.role,
          team: { id: e.team.id, name: e.team.name, invite_code: e.team.invite_code },
        })),
      }),
    }
  )
);

// ─── Sélecteurs ───────────────────────────────────────────────────────────────

/** Retourne les équipes dont l'user est capitaine ou co-capitaine */
export const selectManagedTeams = (state: TeamStoreState) =>
  state.myTeams.filter((e) => e.role === 'captain' || e.role === 'vice_captain');
