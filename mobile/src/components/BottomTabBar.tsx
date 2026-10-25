/**
 * BottomTabBar — barre d'onglets du bas.
 * Extraite de App.tsx pour réduire la taille du composant racine.
 */
import React from 'react';
import { View, Text, TouchableOpacity, Platform, StyleSheet } from 'react-native';
import { Home, Compass, Plus, Users, User } from 'lucide-react-native';
import { colors } from '../theme/colors';
import { spacing, shadows } from '../theme/spacing';

export type TabType = 'home' | 'map' | 'teams' | 'profile';

interface BottomTabBarProps {
  currentTab: TabType;
  onSwitchTab: (tab: TabType) => void;
  onCreateSession: () => void;
}

export const BottomTabBar: React.FC<BottomTabBarProps> = ({
  currentTab,
  onSwitchTab,
  onCreateSession,
}) => (
  <View style={styles.tabBar}>
    {/* 1. ACCUEIL */}
    <TouchableOpacity
      style={styles.tabItem}
      onPress={() => onSwitchTab('home')}
      activeOpacity={0.8}
    >
      <Home
        size={22}
        color={currentTab === 'home' ? colors.primary : colors.muted}
        strokeWidth={currentTab === 'home' ? 2.4 : 1.8}
      />
      <Text style={[styles.tabLabel, currentTab === 'home' && styles.tabLabelActive]}>
        Accueil
      </Text>
      {currentTab === 'home' && <View style={styles.activeDot} />}
    </TouchableOpacity>

    {/* 2. CARTE */}
    <TouchableOpacity
      style={styles.tabItem}
      onPress={() => onSwitchTab('map')}
      activeOpacity={0.8}
    >
      <Compass
        size={22}
        color={currentTab === 'map' ? colors.primary : colors.muted}
        strokeWidth={currentTab === 'map' ? 2.4 : 1.8}
      />
      <Text style={[styles.tabLabel, currentTab === 'map' && styles.tabLabelActive]}>
        Carte
      </Text>
      {currentTab === 'map' && <View style={styles.activeDot} />}
    </TouchableOpacity>

    {/* 3. CRÉER (+) */}
    <View style={styles.createTabContainer}>
      <TouchableOpacity
        style={styles.createTabItem}
        onPress={onCreateSession}
        activeOpacity={0.88}
      >
        <Plus size={24} color="#FFFFFF" strokeWidth={2.8} />
      </TouchableOpacity>
    </View>

    {/* 4. ÉQUIPES */}
    <TouchableOpacity
      style={styles.tabItem}
      onPress={() => onSwitchTab('teams')}
      activeOpacity={0.8}
    >
      <Users
        size={22}
        color={currentTab === 'teams' ? colors.primary : colors.muted}
        strokeWidth={currentTab === 'teams' ? 2.4 : 1.8}
      />
      <Text style={[styles.tabLabel, currentTab === 'teams' && styles.tabLabelActive]}>
        Équipes
      </Text>
      {currentTab === 'teams' && <View style={styles.activeDot} />}
    </TouchableOpacity>

    {/* 5. PROFIL */}
    <TouchableOpacity
      style={styles.tabItem}
      onPress={() => onSwitchTab('profile')}
      activeOpacity={0.8}
    >
      <User
        size={22}
        color={currentTab === 'profile' ? colors.primary : colors.muted}
        strokeWidth={currentTab === 'profile' ? 2.4 : 1.8}
      />
      <Text style={[styles.tabLabel, currentTab === 'profile' && styles.tabLabelActive]}>
        Profil
      </Text>
      {currentTab === 'profile' && <View style={styles.activeDot} />}
    </TouchableOpacity>
  </View>
);

const styles = StyleSheet.create({
  tabBar: {
    flexDirection: 'row',
    height: 64,
    backgroundColor: colors.surface,
    borderTopWidth: 1,
    borderTopColor: colors.borderLight,
    alignItems: 'center',
    justifyContent: 'space-around',
    paddingHorizontal: spacing.xs,
    paddingBottom: Platform.OS === 'ios' ? 16 : 4,
    ...shadows.tabBar,
  },
  tabItem: {
    alignItems: 'center',
    justifyContent: 'center',
    flex: 1,
    paddingVertical: 6,
    position: 'relative',
  },
  tabLabel: {
    fontSize: 11,
    fontWeight: '600',
    color: colors.muted,
    marginTop: 4,
  },
  tabLabelActive: {
    color: colors.primary,
    fontWeight: '800',
  },
  activeDot: {
    width: 4,
    height: 4,
    borderRadius: 2,
    backgroundColor: colors.primary,
    marginTop: 2,
  },
  createTabContainer: {
    alignItems: 'center',
    justifyContent: 'center',
    width: 56,
  },
  createTabItem: {
    width: 46,
    height: 46,
    borderRadius: 23,
    backgroundColor: colors.primary,
    alignItems: 'center',
    justifyContent: 'center',
    shadowColor: colors.primary,
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.35,
    shadowRadius: 8,
    elevation: 6,
  },
});
