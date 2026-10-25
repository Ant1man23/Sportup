/**
 * AuthNavigator — gère les écrans d'authentification (Welcome, Login, Register, ResetPassword).
 * Séparé de App.tsx pour garder le composant racine sous les 300 lignes.
 */
import React from 'react';
import { SafeAreaView, StatusBar, StyleSheet } from 'react-native';
import { colors } from '../../theme/colors';
import { WelcomeScreen } from './screens/WelcomeScreen';
import { LoginScreen } from './screens/LoginScreen';
import { RegisterScreen } from './screens/RegisterScreen';
import { ResetPasswordScreen } from './screens/ResetPasswordScreen';

export type AuthMode = 'welcome' | 'login' | 'register' | 'reset_password';

interface AuthNavigatorProps {
  authMode: AuthMode;
  setAuthMode: (mode: AuthMode) => void;
}

export const AuthNavigator: React.FC<AuthNavigatorProps> = ({ authMode, setAuthMode }) => {
  if (authMode === 'welcome') {
    return (
      <WelcomeScreen
        onNavigateLogin={() => setAuthMode('login')}
        onNavigateRegister={() => setAuthMode('register')}
      />
    );
  }

  return (
    <SafeAreaView style={styles.container}>
      <StatusBar barStyle="light-content" backgroundColor={colors.navy} />
      {authMode === 'login' ? (
        <LoginScreen
          onNavigateRegister={() => setAuthMode('register')}
          onNavigateBack={() => setAuthMode('welcome')}
          onNavigateForgotPassword={() => setAuthMode('reset_password')}
        />
      ) : authMode === 'register' ? (
        <RegisterScreen
          onNavigateLogin={() => setAuthMode('login')}
          onNavigateBack={() => setAuthMode('welcome')}
        />
      ) : (
        <ResetPasswordScreen
          onNavigateLogin={() => setAuthMode('login')}
          onNavigateBack={() => setAuthMode('login')}
        />
      )}
    </SafeAreaView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: colors.navy,
  },
});
