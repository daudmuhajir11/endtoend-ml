import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'api_service.dart';
import 'clustering_page.dart';
import 'regression_page.dart';
import 'theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  ThemeMode _themeMode = ThemeMode.dark;
  String _apiUrl = '';

  @override
  void initState() {
    super.initState();
    _apiUrl = _getDefaultUrl();
  }

  String _getDefaultUrl() {
    if (kIsWeb) {
      return 'http://127.0.0.1:5000';
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:5000';
    }
    return 'http://127.0.0.1:5000';
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void _updateApiUrl(String newUrl) {
    setState(() {
      _apiUrl = newUrl;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ML Demo Mobile App',
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: _themeMode,
      home: DashboardScreen(
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
        apiUrl: _apiUrl,
        onUpdateApiUrl: _updateApiUrl,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DashboardScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final String apiUrl;
  final Function(String) onUpdateApiUrl;

  const DashboardScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
    required this.apiUrl,
    required this.onUpdateApiUrl,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  late ApiService _apiService;

  @override
  void initState() {
    super.initState();
    _apiService = ApiService(baseUrl: widget.apiUrl);
  }

  @override
  void didUpdateWidget(covariant DashboardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.apiUrl != widget.apiUrl) {
      _apiService = ApiService(baseUrl: widget.apiUrl);
    }
  }

  void _showSettingsSheet() {
    final controller = TextEditingController(text: widget.apiUrl);
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkBg : Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24.0),
                topRight: Radius.circular(24.0),
              ),
              border: Border.all(
                color: isDark ? AppTheme.darkSurface : AppTheme.lightSurface.withOpacity(0.5),
                width: 1.0,
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.settings_input_component_outlined,
                        color: AppTheme.primaryColor,
                        size: 24,
                      ),
                      const SizedBox(width: 12.0),
                      Text(
                        'Konfigurasi API Server',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Masukkan alamat base URL backend Flask Anda. Pastikan server Flask sudah berjalan.',
                    style: TextStyle(
                      fontSize: 13.0,
                      color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  TextFormField(
                    controller: controller,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'URL tidak boleh kosong';
                      }
                      final uri = Uri.tryParse(value.trim());
                      if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
                        return 'Format URL tidak valid (misal: http://10.0.2.2:5000)';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Flask API Base URL',
                      hintText: 'http://10.0.2.2:5000 atau http://localhost:5000',
                      prefixIcon: const Icon(Icons.link),
                      filled: true,
                      fillColor: isDark 
                          ? AppTheme.darkCard 
                          : AppTheme.lightSurface.withOpacity(0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          // Quick preset android emulator
                          controller.text = 'http://10.0.2.2:5000';
                        },
                        child: const Text('Android Emulator'),
                      ),
                      TextButton(
                        onPressed: () {
                          // Quick preset local host
                          controller.text = 'http://127.0.0.1:5000';
                        },
                        child: const Text('Localhost / Web'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24.0),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        widget.onUpdateApiUrl(controller.text.trim());
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('API Base URL berhasil diubah ke: ${controller.text.trim()}'),
                            backgroundColor: AppTheme.secondaryColor,
                          ),
                        );
                      }
                    },
                    child: const Text(
                      'Simpan Konfigurasi',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.themeMode == ThemeMode.dark;
    
    final List<Widget> pages = [
      RegressionPage(apiService: _apiService),
      ClusteringPage(apiService: _apiService),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: const Icon(
                Icons.psychology,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12.0),
            const Text('ML Demo App'),
          ],
        ),
        actions: [
          // Theme Toggle
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
            onPressed: widget.onToggleTheme,
            tooltip: isDark ? 'Mode Terang' : 'Mode Gelap',
          ),
          // Settings API
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: _showSettingsSheet,
            tooltip: 'Pengaturan API',
          ),
          const SizedBox(width: 8.0),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Status bar showing active API URL
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              color: isDark 
                  ? AppTheme.darkCard.withOpacity(0.5) 
                  : AppTheme.lightSurface.withOpacity(0.5),
              child: Row(
                children: [
                  Icon(
                    Icons.circle,
                    color: AppTheme.secondaryColor,
                    size: 10,
                  ),
                  const SizedBox(width: 8.0),
                  Expanded(
                    child: Text(
                      'API Server: ${widget.apiUrl}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  GestureDetector(
                    onTap: _showSettingsSheet,
                    child: const Text(
                      'Ubah',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: pages[_currentIndex],
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics, color: AppTheme.primaryColor),
            label: 'Regresi (Harga)',
          ),
          NavigationDestination(
            icon: Icon(Icons.bubble_chart_outlined),
            selectedIcon: Icon(Icons.bubble_chart, color: AppTheme.primaryColor),
            label: 'Kluster (Pelanggan)',
          ),
        ],
      ),
    );
  }
}
