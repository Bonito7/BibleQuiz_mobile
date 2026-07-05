import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'privacy_policy_screen.dart';
import 'release_notes_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Barre de statut transparente, icônes claires sur fond sombre
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: Color(0xFF1A0F00), // Fond sombre ambre
    systemNavigationBarIconBrightness: Brightness.light,
  ));

  runApp(const BibliaQuizApp());
}

class BibliaQuizApp extends StatelessWidget {
  const BibliaQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biblia-Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC2861A), // Ambre doré hsl(36,72%,48%)
          primary: const Color(0xFFC2861A),
          surface: const Color(0xFF1C1410),
        ),
      ),
      home: const WebViewScreen(),
    );
  }
}

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  InAppWebViewController? _webViewController;
  final String _initialUrl = "https://biblia-quiz.netlify.app/";

  // États de l'application
  double _progress = 0;
  bool _isLoading = true;
  bool _isOffline = false;

  // Gestion de la connectivité
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  @override
  void initState() {
    super.initState();
    _checkInitialConnectivity();
    _subscribeToConnectivityChanges();
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  // Vérifier la connexion initiale
  Future<void> _checkInitialConnectivity() async {
    try {
      final List<ConnectivityResult> results =
          await _connectivity.checkConnectivity();
      _updateConnectionStatus(results);
    } on PlatformException catch (e) {
      debugPrint("Impossible de vérifier la connectivité: $e");
    }
  }

  // S'abonner aux changements de connexion
  void _subscribeToConnectivityChanges() {
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
      _updateConnectionStatus(results);
    });
  }

  // Mettre à jour l'état hors-ligne
  void _updateConnectionStatus(List<ConnectivityResult> results) {
    final bool offline =
        results.isEmpty || results.contains(ConnectivityResult.none);
    setState(() {
      _isOffline = offline;
    });

    // Si on retrouve la connexion, on recharge la WebView
    if (!offline && _webViewController != null) {
      _webViewController?.reload();
    }
  }

  // Tenter de recharger la page
  Future<void> _retryConnection() async {
    await _checkInitialConnectivity();
    if (!_isOffline && _webViewController != null) {
      _webViewController?.reload();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) return;

        final controller = _webViewController;
        if (controller != null && await controller.canGoBack()) {
          controller.goBack();
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF13100C),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1C1410),
          foregroundColor: Colors.white,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: const Color(0xFFC2861A).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Color(0xFFC2861A),
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Biblia-Quiz',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
              color: const Color(0xFF2A1F14),
              onSelected: (value) {
                if (value == 'privacy') {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const PrivacyPolicyScreen(),
                    ),
                  );
                } else if (value == 'release_notes') {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ReleaseNotesScreen(),
                    ),
                  );
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'privacy',
                  child: Row(
                    children: [
                      Icon(Icons.privacy_tip_rounded,
                          color: Color(0xFFC2861A), size: 20),
                      SizedBox(width: 10),
                      Text(
                        'Règles de confidentialité',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'release_notes',
                  child: Row(
                    children: [
                      Icon(Icons.history_rounded,
                          color: Color(0xFFC2861A), size: 20),
                      SizedBox(width: 10),
                      Text(
                        'Notes de version',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(
              color: const Color(0xFFC2861A).withOpacity(0.3),
              height: 1,
            ),
          ),
        ),
        body: SafeArea(
          child: Stack(
            children: [
              // 1. La WebView
              if (!_isOffline)
                InAppWebView(
                  initialUrlRequest:
                      URLRequest(url: WebUri(_initialUrl)),
                  initialSettings: InAppWebViewSettings(
                    javaScriptEnabled: true,
                    domStorageEnabled: true,
                    databaseEnabled: true,
                    useShouldOverrideUrlLoading: true,
                    mediaPlaybackRequiresUserGesture: false,
                    mixedContentMode:
                        MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW,
                    allowFileAccessFromFileURLs: true,
                    allowUniversalAccessFromFileURLs: true,
                    cacheMode: CacheMode.LOAD_DEFAULT,
                    supportZoom: false,
                  ),
                  onWebViewCreated: (controller) {
                    _webViewController = controller;
                  },
                  onProgressChanged: (controller, progress) {
                    setState(() {
                      _progress = progress / 100.0;
                      if (progress >= 100) {
                        _isLoading = false;
                      }
                    });
                  },
                  onLoadStop: (controller, url) async {
                    setState(() {
                      _isLoading = false;
                    });
                  },
                  onReceivedError: (controller, request, error) {
                    if (error.type ==
                            WebResourceErrorType.CANNOT_CONNECT_TO_HOST ||
                        error.type == WebResourceErrorType.HOST_LOOKUP ||
                        error.type == WebResourceErrorType.TIMEOUT ||
                        error.type ==
                            WebResourceErrorType.NETWORK_CONNECTION_LOST ||
                        error.type ==
                            WebResourceErrorType.NOT_CONNECTED_TO_INTERNET) {
                      setState(() {
                        _isOffline = true;
                      });
                    }
                  },
                ),

              // 2. Écran de chargement initial (Splash)
              if (_isLoading && !_isOffline)
                Positioned.fill(
                  child: Container(
                    color: const Color(0xFF13100C),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Icône dorée
                        Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            color: const Color(0xFFC2861A).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: const Color(0xFFC2861A).withOpacity(0.4),
                              width: 1.5,
                            ),
                          ),
                          child: const Icon(
                            Icons.menu_book_rounded,
                            size: 46,
                            color: Color(0xFFC2861A),
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          "Biblia-Quiz",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Quiz biblique — 7 rubriques · 3 niveaux",
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF9CA3AF),
                            letterSpacing: 0.3,
                          ),
                        ),
                        const SizedBox(height: 48),
                        // Barre de progression
                        SizedBox(
                          width: 160,
                          height: 3,
                          child: LinearProgressIndicator(
                            value: _progress > 0 ? _progress : null,
                            backgroundColor:
                                const Color(0xFFC2861A).withOpacity(0.2),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFFC2861A),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // 3. Écran Hors-ligne
              if (_isOffline)
                Positioned.fill(
                  child: Container(
                    color: const Color(0xFF13100C),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2A1F14),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFC2861A).withOpacity(0.3),
                            ),
                          ),
                          child: const Icon(
                            Icons.wifi_off_rounded,
                            size: 50,
                            color: Color(0xFFEF4444),
                          ),
                        ),
                        const SizedBox(height: 32),
                        const Text(
                          "Connexion perdue",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "Veuillez vérifier votre connexion Internet pour accéder au quiz biblique et à ses ressources.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF9CA3AF),
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 36),
                        ElevatedButton.icon(
                          onPressed: _retryConnection,
                          icon: const Icon(Icons.refresh_rounded,
                              color: Colors.white),
                          label: const Text(
                            "Réessayer",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFC2861A),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 32, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 4,
                            shadowColor:
                                const Color(0xFFC2861A).withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
