import { apiClient } from '../../../api/client';

export interface NotificationItem {
  id: number;
  /** V2 : tournament_match_scheduled | new_message | team_invitation | session_invitation */
  type:
    | 'participant'
    | 'spots'
    | 'reminder'
    | 'match_start'
    | 'tournament_match_scheduled'
    | 'new_message'
    | 'team_invitation'
    | 'session_invitation'
    | string;
  title: string;
  body: string;
  data?: Record<string, any> | null;
  is_read: boolean;
  time_ago: string;
}

export interface NotificationsResponse {
  data: NotificationItem[];
  unread_count: number;
  current_page?: number;
  last_page?: number;
  total?: number;
  has_more?: boolean;
}

export const notificationsApi = {
  getNotifications: async (page: number = 1, perPage: number = 20): Promise<NotificationsResponse> => {
    const response = await apiClient.get<NotificationsResponse>('/notifications', {
      params: { page, per_page: perPage },
    });
    return response.data;
  },

  markAllRead: async (): Promise<void> => {
    await apiClient.post('/notifications/read-all');
  },

  deleteNotification: async (id: number): Promise<void> => {
    await apiClient.delete(`/notifications/${id}`);
  },
};
