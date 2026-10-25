import { create } from 'zustand';

// ─── Types ────────────────────────────────────────────────────────────────────

export type MessageStatus = 'sending' | 'sent' | 'failed';

export interface PendingMessage {
  /** ID local temporaire (timestamp + random) */
  localId: string;
  conversationId: number;
  body: string;
  imagePath?: string;
  status: MessageStatus;
  createdAt: string;
}

export interface ConversationMeta {
  id: number;
  title: string;
  type: 'session' | 'team' | 'direct';
  session_id?: number;
  team_id?: number;
  unread_count: number;
  last_message?: string;
  last_message_at?: string;
}

interface ChatStoreState {
  conversations: ConversationMeta[];
  /** Messages en attente d'envoi (mode hors-ligne ou retry) */
  pendingMessages: PendingMessage[];
  /** ID de la conversation ouverte */
  activeConversationId: number | null;

  // Actions
  setConversations: (list: ConversationMeta[]) => void;
  updateConversationUnread: (conversationId: number, count: number) => void;
  markConversationRead: (conversationId: number) => void;
  setActiveConversation: (id: number | null) => void;

  // Offline queue
  queueMessage: (msg: Omit<PendingMessage, 'localId' | 'status' | 'createdAt'>) => string;
  markMessageSent: (localId: string, serverId: number) => void;
  markMessageFailed: (localId: string) => void;
  retryMessage: (localId: string) => void;
  removePendingMessage: (localId: string) => void;
  clearSentMessages: () => void;
}

// ─── Store ────────────────────────────────────────────────────────────────────

export const useChatStore = create<ChatStoreState>((set, get) => ({
  conversations: [],
  pendingMessages: [],
  activeConversationId: null,

  setConversations: (list) => set({ conversations: list }),

  updateConversationUnread: (conversationId, count) =>
    set((state) => ({
      conversations: state.conversations.map((c) =>
        c.id === conversationId ? { ...c, unread_count: count } : c
      ),
    })),

  markConversationRead: (conversationId) =>
    set((state) => ({
      conversations: state.conversations.map((c) =>
        c.id === conversationId ? { ...c, unread_count: 0 } : c
      ),
    })),

  setActiveConversation: (id) => {
    set({ activeConversationId: id });
    // Marquer comme lu automatiquement quand on ouvre une conversation
    if (id !== null) {
      get().markConversationRead(id);
    }
  },

  // ── Offline message queue ──────────────────────────────────────────────────

  queueMessage: (msg) => {
    const localId = `local_${Date.now()}_${Math.random().toString(36).slice(2, 7)}`;
    const pending: PendingMessage = {
      ...msg,
      localId,
      status: 'sending',
      createdAt: new Date().toISOString(),
    };
    set((state) => ({ pendingMessages: [...state.pendingMessages, pending] }));
    return localId;
  },

  markMessageSent: (localId) =>
    set((state) => ({
      pendingMessages: state.pendingMessages.map((m) =>
        m.localId === localId ? { ...m, status: 'sent' } : m
      ),
    })),

  markMessageFailed: (localId) =>
    set((state) => ({
      pendingMessages: state.pendingMessages.map((m) =>
        m.localId === localId ? { ...m, status: 'failed' } : m
      ),
    })),

  retryMessage: (localId) =>
    set((state) => ({
      pendingMessages: state.pendingMessages.map((m) =>
        m.localId === localId ? { ...m, status: 'sending' } : m
      ),
    })),

  removePendingMessage: (localId) =>
    set((state) => ({
      pendingMessages: state.pendingMessages.filter((m) => m.localId !== localId),
    })),

  clearSentMessages: () =>
    set((state) => ({
      pendingMessages: state.pendingMessages.filter((m) => m.status !== 'sent'),
    })),
}));

// ─── Sélecteurs utilitaires ───────────────────────────────────────────────────

/** Nombre total de messages non lus toutes conversations confondues */
export const selectTotalUnread = (state: ChatStoreState) =>
  state.conversations.reduce((sum, c) => sum + (c.unread_count ?? 0), 0);
