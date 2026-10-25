import React, { useState } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  KeyboardAvoidingView,
  Platform,
  ScrollView,
  Alert,
} from 'react-native';
import { ChevronLeft, KeyRound, CheckCircle2, RefreshCw } from 'lucide-react-native';
import { colors } from '../../../theme/colors';
import { radius, shadows, spacing } from '../../../theme/spacing';
import { Button } from '../../../components/Button';
import { Input } from '../../../components/Input';
import { ErrorBanner } from '../../../components/ErrorBanner';
import { SportUpLogo } from '../../../components/SportUpLogo';
import { authApi } from '../api/authApi';

interface ResetPasswordScreenProps {
  initialEmail?: string;
  onNavigateLogin: () => void;
  onNavigateBack: () => void;
}

export const ResetPasswordScreen: React.FC<ResetPasswordScreenProps> = ({
  initialEmail = '',
  onNavigateLogin,
  onNavigateBack,
}) => {
  const [step, setStep] = useState<'request' | 'verify'>('request');
  const [email, setEmail] = useState(initialEmail);
  const [code, setCode] = useState('');
  const [password, setPassword] = useState('');
  const [passwordConfirmation, setPasswordConfirmation] = useState('');

  const [loading, setLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [successMessage, setSuccessMessage] = useState<string | null>(null);

  // ─── Étape 1 : Demande de code ──────────────────────────────────────────────
  const handleRequestCode = async () => {
    setErrorMessage(null);
    setSuccessMessage(null);

    const trimmedEmail = email.trim();
    if (!trimmedEmail) {
      setErrorMessage('Veuillez saisir votre adresse e-mail.');
      return;
    }

    setLoading(true);
    try {
      const res = await authApi.forgotPassword({ email: trimmedEmail });
      setSuccessMessage(res.message || 'Un code de réinitialisation vous a été envoyé.');
      setStep('verify');
    } catch (err: any) {
      setErrorMessage(err.message || 'Impossible d\'envoyer le code de réinitialisation.');
    } finally {
      setLoading(false);
    }
  };

  // ─── Étape 2 : Réinitialisation avec le code ────────────────────────────────
  const handleResetPassword = async () => {
    setErrorMessage(null);

    const trimmedCode = code.trim();
    if (!trimmedCode || trimmedCode.length < 4) {
      setErrorMessage('Veuillez saisir le code de sécurité reçu (6 chiffres).');
      return;
    }

    if (!password || password.length < 8) {
      setErrorMessage('Le nouveau mot de passe doit comporter au moins 8 caractères.');
      return;
    }

    if (password !== passwordConfirmation) {
      setErrorMessage('La confirmation du mot de passe ne correspond pas.');
      return;
    }

    setLoading(true);
    try {
      const res = await authApi.resetPassword({
        email: email.trim(),
        code: trimmedCode,
        password,
        password_confirmation: passwordConfirmation,
      });

      Alert.alert(
        'Succès !',
        res.message || 'Votre mot de passe a été mis à jour avec succès.',
        [
          {
            text: 'Se connecter',
            onPress: onNavigateLogin,
          },
        ]
      );
    } catch (err: any) {
      setErrorMessage(err.message || 'Échec de la réinitialisation du mot de passe.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <KeyboardAvoidingView
      behavior={Platform.OS === 'ios' ? 'padding' : undefined}
      style={styles.container}
    >
      <ScrollView
        contentContainerStyle={styles.scrollContent}
        keyboardShouldPersistTaps="handled"
        showsVerticalScrollIndicator={false}
      >
        {/* Barre de navigation */}
        <View style={styles.topNavRow}>
          <TouchableOpacity
            onPress={step === 'verify' ? () => setStep('request') : onNavigateBack}
            style={styles.backButton}
            activeOpacity={0.7}
          >
            <ChevronLeft size={20} color={colors.navy} />
            <Text style={styles.backButtonText}>
              {step === 'verify' ? 'Modifier l\'email' : 'Retour'}
            </Text>
          </TouchableOpacity>
        </View>

        {/* Logo SportUp */}
        <View style={styles.logoContainer}>
          <SportUpLogo size="md" />
        </View>

        {/* Titres */}
        <View style={styles.header}>
          <View style={styles.iconCircle}>
            <KeyRound size={26} color={colors.primary} />
          </View>
          <Text style={styles.title}>
            {step === 'request' ? 'Mot de passe oublié' : 'Nouveau mot de passe'}
          </Text>
          <Text style={styles.subtitle}>
            {step === 'request'
              ? 'Indique ton e-mail pour recevoir un code de sécurité à 6 chiffres.'
              : `Saisis le code reçu à ${email.trim()} ainsi que ton nouveau mot de passe.`}
          </Text>
        </View>

        {/* Messages d'erreur & succès */}
        {errorMessage && <ErrorBanner message={errorMessage} />}

        {successMessage && step === 'verify' && (
          <View style={styles.successBanner}>
            <CheckCircle2 size={18} color="#059669" style={{ marginRight: 8 }} />
            <Text style={styles.successBannerText}>{successMessage}</Text>
          </View>
        )}

        {/* Formulaire Carte */}
        <View style={styles.card}>
          {step === 'request' ? (
            <>
              <Input
                label="Adresse e-mail"
                placeholder="nom@exemple.com"
                keyboardType="email-address"
                autoCapitalize="none"
                value={email}
                onChangeText={setEmail}
              />

              <Button
                title="Recevoir le code de sécurité"
                onPress={handleRequestCode}
                loading={loading}
                style={styles.submitBtn}
              />
            </>
          ) : (
            <>
              <Input
                label="Code de sécurité (6 chiffres)"
                placeholder="123456"
                keyboardType="number-pad"
                maxLength={8}
                value={code}
                onChangeText={setCode}
              />

              <Input
                label="Nouveau mot de passe (8+ caractères)"
                placeholder="••••••••"
                secureTextEntry
                value={password}
                onChangeText={setPassword}
              />

              <Input
                label="Confirmer le nouveau mot de passe"
                placeholder="••••••••"
                secureTextEntry
                value={passwordConfirmation}
                onChangeText={setPasswordConfirmation}
              />

              <Button
                title="Mettre à jour mon mot de passe"
                onPress={handleResetPassword}
                loading={loading}
                style={styles.submitBtn}
              />

              <TouchableOpacity
                style={styles.resendRow}
                onPress={handleRequestCode}
                disabled={loading}
                activeOpacity={0.7}
              >
                <RefreshCw size={14} color={colors.primary} style={{ marginRight: 6 }} />
                <Text style={styles.resendText}>Renvoyer un nouveau code</Text>
              </TouchableOpacity>
            </>
          )}
        </View>

        {/* Footer retour login */}
        <View style={styles.footer}>
          <Text style={styles.footerText}>Tu te souviens de ton mot de passe ? </Text>
          <TouchableOpacity onPress={onNavigateLogin} activeOpacity={0.8}>
            <Text style={styles.loginLink}>Se connecter</Text>
          </TouchableOpacity>
        </View>
      </ScrollView>
    </KeyboardAvoidingView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#F8FAFC',
  },
  scrollContent: {
    paddingHorizontal: spacing.lg,
    paddingTop: Platform.OS === 'ios' ? 16 : 24,
    paddingBottom: spacing.xxl,
  },
  topNavRow: {
    marginBottom: spacing.sm,
  },
  backButton: {
    flexDirection: 'row',
    alignItems: 'center',
    alignSelf: 'flex-start',
    paddingVertical: spacing.xs,
    paddingHorizontal: spacing.sm,
    backgroundColor: colors.surface,
    borderRadius: radius.pill,
    borderWidth: 1,
    borderColor: '#E2E8F0',
  },
  backButtonText: {
    fontSize: 14,
    fontWeight: '600',
    color: colors.navy,
    marginLeft: 2,
  },
  logoContainer: {
    alignItems: 'center',
    marginVertical: spacing.md,
  },
  header: {
    alignItems: 'center',
    marginBottom: spacing.xl,
    paddingHorizontal: spacing.sm,
  },
  iconCircle: {
    width: 56,
    height: 56,
    borderRadius: 28,
    backgroundColor: colors.primarySoft,
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: spacing.md,
  },
  title: {
    fontSize: 22,
    fontWeight: '800',
    color: colors.navy,
    textAlign: 'center',
    marginBottom: spacing.xs,
  },
  subtitle: {
    fontSize: 14,
    color: colors.muted,
    textAlign: 'center',
    lineHeight: 20,
  },
  card: {
    backgroundColor: colors.surface,
    borderRadius: radius.xl,
    padding: spacing.lg,
    borderWidth: 1,
    borderColor: '#E2E8F0',
    ...shadows.card,
  },
  submitBtn: {
    marginTop: spacing.md,
  },
  successBanner: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#ECFDF5',
    borderWidth: 1,
    borderColor: '#A7F3D0',
    borderRadius: radius.md,
    padding: spacing.md,
    marginBottom: spacing.md,
  },
  successBannerText: {
    flex: 1,
    fontSize: 13,
    color: '#065F46',
    fontWeight: '500',
  },
  resendRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    marginTop: spacing.lg,
    paddingVertical: spacing.xs,
  },
  resendText: {
    fontSize: 13,
    fontWeight: '600',
    color: colors.primary,
  },
  footer: {
    flexDirection: 'row',
    justifyContent: 'center',
    alignItems: 'center',
    marginTop: spacing.xl,
  },
  footerText: {
    fontSize: 14,
    color: colors.muted,
  },
  loginLink: {
    fontSize: 14,
    fontWeight: '700',
    color: colors.primary,
  },
});
