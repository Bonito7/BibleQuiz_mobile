import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  // Couleurs du thème Biblia-Quiz
  static const Color _primary = Color(0xFFC2861A);
  static const Color _bgDark = Color(0xFF13100C);
  static const Color _cardDark = Color(0xFF1C1410);
  static const Color _cardDarker = Color(0xFF2A1F14);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      appBar: AppBar(
        backgroundColor: _cardDark,
        foregroundColor: Colors.white,
        title: const Text(
          'Politique de confidentialité',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: _primary.withOpacity(0.3),
            height: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFC2861A), Color(0xFFD97706)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: _primary.withOpacity(0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.privacy_tip_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Biblia-Quiz',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Dernière mise à jour : Juillet 2026',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            _buildSection(
              icon: Icons.info_outline_rounded,
              title: '1. Introduction',
              content:
                  'Bienvenue dans l\'application "Biblia-Quiz". Nous respectons votre vie privée et nous nous engageons à protéger vos données personnelles. '
                  'Cette politique de confidentialité vous informe sur la façon dont nous traitons vos données lorsque vous utilisez notre application mobile.',
            ),

            _buildSection(
              icon: Icons.person_outline_rounded,
              title: '2. Responsable du traitement',
              content:
                  'L\'application "Biblia-Quiz" est développée par Amos Boni (Abidjan, Côte d\'Ivoire) dans le cadre d\'un projet à but culturel et éducatif, '
                  'dédié à la découverte des trésors de la Bible à travers un quiz interactif.',
            ),

            _buildSection(
              icon: Icons.data_usage_rounded,
              title: '3. Données collectées',
              content:
                  'L\'application fonctionne comme un navigateur web intégré (WebView) chargeant le site biblia-quiz.netlify.app.\n\n'
                  'Le site web peut collecter les données suivantes :\n'
                  '• Numéro de téléphone pour l\'authentification\n'
                  '• Scores et résultats de quiz (stockés localement)\n'
                  '• Préférences de thème (clair/sombre)\n\n'
                  'Ces données servent uniquement au fonctionnement de l\'application.',
            ),

            _buildSection(
              icon: Icons.lock_outline_rounded,
              title: '4. Authentification',
              content:
                  'Biblia-Quiz utilise un système d\'authentification par numéro de téléphone pour vous identifier. '
                  'Ce numéro est utilisé uniquement pour vous permettre d\'accéder à votre compte et suivre votre progression. '
                  'Il n\'est pas partagé avec des tiers.',
            ),

            _buildSection(
              icon: Icons.wifi_rounded,
              title: '5. Connectivité réseau',
              content:
                  'L\'application vérifie l\'état de votre connexion Internet uniquement pour vous informer lorsque vous êtes hors ligne '
                  'et pour recharger automatiquement le contenu lorsque la connexion est rétablie. '
                  'Ces vérifications sont effectuées localement sur votre appareil.',
            ),

            _buildSection(
              icon: Icons.web_rounded,
              title: '6. Contenu web et stockage local',
              content:
                  'Le contenu provient du site biblia-quiz.netlify.app. Ce site utilise le stockage local (LocalStorage) '
                  'pour conserver vos préférences et scores entre les sessions, sans nécessiter de compte externe.',
            ),

            _buildSection(
              icon: Icons.security_rounded,
              title: '7. Sécurité des données',
              content:
                  'Toutes les communications entre l\'application et le serveur utilisent le protocole HTTPS sécurisé. '
                  'Vos données de progression sont stockées de manière sécurisée et ne sont pas partagées avec des tiers.',
            ),

            _buildSection(
              icon: Icons.child_care_rounded,
              title: '8. Protection des mineurs',
              content:
                  'Biblia-Quiz est une application à contenu biblique destinée à tous les publics. '
                  'Nous ne collectons sciemment aucune donnée personnelle provenant d\'enfants de moins de 13 ans sans consentement parental.',
            ),

            _buildSection(
              icon: Icons.update_rounded,
              title: '9. Modifications de cette politique',
              content:
                  'Nous nous réservons le droit de modifier cette politique de confidentialité à tout moment. '
                  'En cas de modification substantielle, la date de "dernière mise à jour" sera actualisée.',
            ),

            _buildSection(
              icon: Icons.mail_outline_rounded,
              title: '10. Nous contacter',
              content:
                  'Pour toute question concernant cette politique de confidentialité, '
                  'vous pouvez nous contacter via le site web : biblia-quiz.netlify.app',
            ),

            const SizedBox(height: 16),

            // Pied de page
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _cardDarker,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _primary.withOpacity(0.25),
                ),
              ),
              child: const Text(
                '© 2026 Biblia-Quiz — Amos Boni, Abidjan-Côte d\'Ivoire.\nTous droits réservés.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9CA3AF),
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: _primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _cardDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _primary.withOpacity(0.12)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              content,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFFD1D5DB),
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
