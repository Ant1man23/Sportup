import { create } from 'zustand';
import { persist, createJSONStorage } from 'zustand/middleware';
import AsyncStorage from '@react-native-async-storage/async-storage';

// ─── Types ────────────────────────────────────────────────────────────────────

export type NotificationType =
  | 'session_reminder'
  | 'session_invitation'
  | 'team_invitation'
  | 'tournament_invitation'
  | 'tournament_draw'
  | 'tournament_match_scheduled'
  | 'new_message'
  | 'match_result'
  | 'participant'
  | 'spots'
  | 'reminder'
  | 'match_start'
  | 'system'
  | (string & {});

export interface AppNotification {
  id: number;
  type: NotificationType;
  title: string;
  body: string;
  is_read: boolean;
  created_at: string;
  data?: Record<string, any>;
}

interface NotificationStoreState {
  notifications: AppNotification[];
  unreadCount: number;
  lastFetchedAt: string | null;

  // Actions
  setNotifications: (list: AppNotification[]) => void;
  addNotification: (n: AppNotification) => void;
  markAsRead: (id: number) => void;
  markAllRead: () => void;
  removeNotification: (id: number) => void;
  incrementUnread: () => void;
  resetUnread: () => void;
  clear: () => void;
}

// ─── Store ────────────────────────────────────────────────────────────────────

export const useNotificationStore = create<NotificationStoreState>()(
  persist(
    (set) => ({
      notifications: [],
      unreadCount: 0,
      lastFetchedAt: null,

      setNotifications: (list) =>
        set({
          notifications: list,
          unreadCount: list.filter((n) => !n.is_read).length,
          lastFetchedAt: new Date().toISOString(),
        }),

      addNotification: (n) =>
        set((state) => ({
          notifications: [n, ...state.notifications],
          unreadCount: n.is_read ? state.unreadCount : state.unreadCount + 1,
        })),

      markAsRead: (id) =>
        set((state) => {
          const updated = state.notifications.map((n) =>
            n.id === id && !n.is_read ? { ...n, is_read: true } : n
          );
          return {
            notifications: updated,
            unreadCount: updated.filter((n) => !n.is_read).length,
          };
        }),

      markAllRead: () =>
        set((state) => ({
          notifications: state.notifications.map((n) => ({ ...n, is_read: true })),
          unreadCount: 0,
        })),

      removeNotification: (id) =>
        set((state) => {
          const filtered = state.notifications.filter((n) => n.id !== id);
          return {
            notifications: filtered,
            unreadCount: filtered.filter((n) => !n.is_read).length,
          };
        }),

      incrementUnread: () =>
        set((state) => ({ unreadCount: state.unreadCount + 1 })),

      resetUnread: () => set({ unreadCount: 0 }),

      clear: () => set({ notifications: [], unreadCount: 0, lastFetchedAt: null }),
    }),
    {
      name: '@sportup_notifications',
      storage: createJSONStorage(() => AsyncStorage),
      // Ne persister que le compteur non lu — pas toute la liste (trop lourd)
      partialize: (state) => ({
        unreadCount: state.unreadCount,
        lastFetchedAt: state.lastFetchedAt,
      }),
    }
  )
);
