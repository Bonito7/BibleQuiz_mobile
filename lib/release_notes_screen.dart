import 'package:flutter/material.dart';

// Modèle de données pour une version
class AppVersion {
  final String version;
  final String date;
  final List<ReleaseNote> notes;

  const AppVersion({
    required this.version,
    required this.date,
    required this.notes,
  });
}

// Modèle pour une note individuelle
class ReleaseNote {
  final ReleaseNoteType type;
  final String description;

  const ReleaseNote({required this.type, required this.description});
}

// Types de changements
enum ReleaseNoteType { nouveaute, amelioration, correction }

class ReleaseNotesScreen extends StatelessWidget {
  const ReleaseNotesScreen({super.key});

  // Couleurs du thème Biblia-Quiz
  static const Color _primary = Color(0xFFC2861A);
  static const Color _bgDark = Color(0xFF13100C);
  static const Color _cardDark = Color(0xFF1C1410);

  // ─────────────────────────────────────────────
  // Liste des versions — à mettre à jour à chaque release
  // ─────────────────────────────────────────────
  static const List<AppVersion> _versions = [
    AppVersion(
      version: '1.0.0',
      date: 'Juillet 2026',
      notes: [
        ReleaseNote(
          type: ReleaseNoteType.nouveaute,
          description: 'Lancement officiel de l\'application Biblia-Quiz.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.nouveaute,
          description:
              'Quiz biblique interactif en 7 rubriques : Ancien Testament, Nouveau Testament, Prophètes, Psaumes, culture juive, noms de Dieu en hébreu, et plus.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.nouveaute,
          description:
              '3 niveaux de difficulté : Débutant, Intermédiaire, Expert.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.nouveaute,
          description:
              'Authentification par numéro de téléphone pour sauvegarder votre progression.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.nouveaute,
          description:
              'Tableau des scores pour suivre vos meilleures performances.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.nouveaute,
          description:
              'Section "Noms de Dieu" en langue hébraïque.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.nouveaute,
          description:
              'Section "Vie sociale juive" pour découvrir la culture biblique.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.nouveaute,
          description:
              'Cartes bibliques interactives.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.amelioration,
          description:
              'Mode sombre et mode clair selon vos préférences système.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.amelioration,
          description:
              'Détection automatique de la connexion Internet avec page hors-ligne dédiée.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.amelioration,
          description:
              'Navigation arrière intelligente dans le navigateur intégré.',
        ),
        ReleaseNote(
          type: ReleaseNoteType.nouveaute,
          description:
              'Règles de confidentialité et notes de version accessibles depuis le menu.',
        ),
      ],
    ),
    // Ajoutez les versions futures ici ↑
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      appBar: AppBar(
        backgroundColor: _cardDark,
        foregroundColor: Colors.white,
        title: const Text(
          'Notes de version',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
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
      body: CustomScrollView(
        slivers: [
          // En-tête
          SliverToBoxAdapter(
            child: _buildHeader(),
          ),
          // Liste des versions
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) =>
                  _buildVersionCard(_versions[index], index == 0),
              childCount: _versions.length,
            ),
          ),
          // Espace en bas
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFC2861A), Color(0xFFD97706)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: _primary.withOpacity(0.4),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.history_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Historique des mises à jour',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Suivez l\'évolution de l\'application',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVersionCard(AppVersion version, bool isLatest) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(16),
        border: isLatest
            ? Border.all(
                color: _primary.withOpacity(0.5), width: 1.5)
            : Border.all(color: _primary.withOpacity(0.15), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête de la carte
          _buildVersionHeader(version, isLatest),
          Divider(height: 1, color: _primary.withOpacity(0.12)),
          // Liste des notes
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              children: version.notes
                  .map((note) => _buildNoteItem(note))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVersionHeader(AppVersion version, bool isLatest) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        children: [
          // Badge version
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: _primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'v${version.version}',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Badge "Actuelle"
          if (isLatest)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF064E3B),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                    color: const Color(0xFF10B981).withOpacity(0.4)),
              ),
              child: const Text(
                'Actuelle',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF34D399),
                ),
              ),
            ),
          const Spacer(),
          // Date
          Row(
            children: [
              const Icon(
                Icons.calendar_today_rounded,
                size: 12,
                color: Color(0xFF6B7280),
              ),
              const SizedBox(width: 4),
              Text(
                version.date,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNoteItem(ReleaseNote note) {
    final config = _getNoteConfig(note.type);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Badge type
          Container(
            margin: const EdgeInsets.only(top: 1),
            padding:
                const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: config['bgColor'] as Color,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              config['label'] as String,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: config['textColor'] as Color,
                letterSpacing: 0.3,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Description
          Expanded(
            child: Text(
              note.description,
              style: const TextStyle(
                fontSize: 13.5,
                color: Color(0xFFD1D5DB),
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getNoteConfig(ReleaseNoteType type) {
    switch (type) {
      case ReleaseNoteType.nouveaute:
        return {
          'label': 'NOUVEAU',
          'bgColor': const Color(0xFF3B1F6A), // Violet sombre
          'textColor': const Color(0xFFC084FC), // Violet clair
        };
      case ReleaseNoteType.amelioration:
        return {
          'label': 'AMÉLIORÉ',
          'bgColor': const Color(0xFF1E3A5F), // Bleu sombre
          'textColor': const Color(0xFF60A5FA), // Bleu clair
        };
      case ReleaseNoteType.correction:
        return {
          'label': 'CORRIGÉ',
          'bgColor': const Color(0xFF4A1515), // Rouge sombre
          'textColor': const Color(0xFFF87171), // Rouge clair
        };
    }
  }
}
