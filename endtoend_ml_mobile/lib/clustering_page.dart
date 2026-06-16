import 'package:flutter/material.dart';
import 'api_service.dart';
import 'theme.dart';
import 'widgets.dart';

class ClusteringPage extends StatefulWidget {
  final ApiService apiService;

  const ClusteringPage({super.key, required this.apiService});

  @override
  State<ClusteringPage> createState() => _ClusteringPageState();
}

class _ClusteringPageState extends State<ClusteringPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for 3 features
  final _ageController = TextEditingController(text: '35');
  final _incomeController = TextEditingController(text: '10');
  final _spendingController = TextEditingController(text: '10');

  bool _isLoading = false;
  int? _clusterResult;
  String? _errorMessage;
  String _selectedPreset = 'Default';

  // Presets mapping
  final Map<String, Map<String, String>> _presets = {
    'Default': {
      'Age': '35',
      'AnnualIncome': '10',
      'SpendingScore': '10',
    },
    'Cluster 0 - Careful Spenders': {
      'Age': '35',
      'AnnualIncome': '10',
      'SpendingScore': '10',
    },
    'Cluster 1 - Target (VIP)': {
      'Age': '32',
      'AnnualIncome': '95',
      'SpendingScore': '90',
    },
    'Cluster 2 - Sensible': {
      'Age': '25',
      'AnnualIncome': '25',
      'SpendingScore': '85',
    },
    'Cluster 3 - Potential': {
      'Age': '40',
      'AnnualIncome': '90',
      'SpendingScore': '20',
    }
  };

  void _applyPreset(String presetName) {
    final preset = _presets[presetName];
    if (preset != null) {
      setState(() {
        _selectedPreset = presetName;
        _ageController.text = preset['Age']!;
        _incomeController.text = preset['AnnualIncome']!;
        _spendingController.text = preset['SpendingScore']!;

        // Reset result on change
        _clusterResult = null;
        _errorMessage = null;
      });
    }
  }

  Future<void> _submitClustering() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _clusterResult = null;
      _errorMessage = null;
    });

    // Parse values
    final Map<String, dynamic> requestData = {
      'Age': int.parse(_ageController.text.trim()),
      'AnnualIncome': int.parse(_incomeController.text.trim()),
      'SpendingScore': int.parse(_spendingController.text.trim()),
    };

    final result = await widget.apiService.clusterCustomer(requestData);

    setState(() {
      _isLoading = false;
      if (result['success'] == true) {
        _clusterResult = result['cluster'];
      } else {
        _errorMessage = result['message'];
      }
    });
  }

  void _resetForm() {
    _applyPreset('Default');
  }

  // Segment Card Info Helper
  Widget _buildSegmentDetails(int clusterId, bool isDark) {
    String title = '';
    String subtitle = '';
    String description = '';
    List<String> actions = [];
    Color color = Colors.indigo;
    IconData icon = Icons.group;
    LinearGradient gradient = AppTheme.primaryGradient;

    switch (clusterId) {
      case 0:
        title = 'Pelanggan Hemat';
        subtitle = 'Low Income, Low Spending';
        description = 'Kelompok pelanggan berpendapatan rendah dengan aktivitas belanja yang minimal. Cenderung sensitif terhadap harga.';
        actions = ['Tawarkan diskon kupon belanja', 'Berikan opsi bundling produk ekonomis', 'Gunakan program poin loyalitas gratis'];
        color = Colors.amber;
        icon = Icons.savings_outlined;
        gradient = const LinearGradient(
          colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
        break;
      case 1:
        title = 'Sultan Premium';
        subtitle = 'High Income, High Spending';
        description = 'Segmen emas! Nasabah dengan pendapatan tinggi dan sangat loyal berbelanja tanpa ragu.';
        actions = ['Berikan layanan prioritas VIP', 'Undang ke rilis produk eksklusif', 'Tawarkan layanan personal shopper'];
        color = AppTheme.secondaryColor;
        icon = Icons.workspace_premium_outlined;
        gradient = const LinearGradient(
          colors: [Color(0xFF10B981), Color(0xFF047857)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
        break;
      case 2:
        title = 'Konsumer Impulsif';
        subtitle = 'Low Income, High Spending';
        description = 'Pelanggan berpendapatan rendah tetapi memiliki spending score tinggi. Cenderung membeli produk karena tren atau promo impulsif.';
        actions = ['Tawarkan diskon Flash Sale terbatas', 'Promosikan tren viral terkini', 'Sediakan program cicilan mudah / PayLater'];
        color = Colors.pink;
        icon = Icons.bolt;
        gradient = const LinearGradient(
          colors: [Color(0xFFEC4899), Color(0xFFBE185D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
        break;
      case 3:
        title = 'Nasabah Cerdas';
        subtitle = 'High Income, Low Spending';
        description = 'Kelompok mapan berpendapatan tinggi yang sangat berhati-hati dalam membelanjakan uangnya. Mengutamakan nilai jangka panjang.';
        actions = ['Edukasi nilai kegunaan produk secara detail', 'Tawarkan garansi panjang/asuransi gratis', 'Sediakan skema diskon cashback investasi'];
        color = Colors.indigo;
        icon = Icons.psychology_outlined;
        gradient = const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF4338CA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
        break;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Visual Badge Header
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(22.5),
              topRight: Radius.circular(22.5),
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 12.0),
              Text(
                'Cluster $clusterId: $title',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                subtitle.toUpperCase(),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),

        // Body Info
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Deskripsi Segmen:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ),
              const SizedBox(height: 6.0),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                ),
              ),
              const SizedBox(height: 20.0),
              Text(
                'Rekomendasi Strategi Pemasaran:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ),
              const SizedBox(height: 10.0),
              ...actions.map((action) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check_circle_outline, color: color, size: 18),
                        const SizedBox(width: 8.0),
                        Expanded(
                          child: Text(
                            action,
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Description
            Text(
              'Customer Segmentation',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 6.0),
            Text(
              'Gunakan algoritma K-Means Clustering untuk mengelompokkan pelanggan ke dalam 4 segmen perilaku berdasarkan usia, pendapatan tahunan, dan pengeluaran belanja.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20.0),

            // Presets Selector
            Text(
              'Gunakan Preset Sampel:',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 14,
                    color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                  ),
            ),
            const SizedBox(height: 10.0),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: _presets.keys.map((name) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: PresetChip(
                      label: name,
                      isSelected: _selectedPreset == name,
                      onTap: () => _applyPreset(name),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24.0),

            // Form Fields
            CustomTextField(
              controller: _ageController,
              label: 'Usia Pelanggan (Age)',
              hint: 'e.g. 25 (kisaran 18-70)',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 16.0),
            CustomTextField(
              controller: _incomeController,
              label: 'Pendapatan Tahunan (Annual Income - dalam \$1,000)',
              hint: 'e.g. 10 (kisaran \$15 - \$137)',
              icon: Icons.monetization_on_outlined,
            ),
            const SizedBox(height: 16.0),
            CustomTextField(
              controller: _spendingController,
              label: 'Skor Belanja (Spending Score)',
              hint: 'e.g. 75 (kisaran 1-100)',
              icon: Icons.shopping_bag_outlined,
            ),
            const SizedBox(height: 24.0),

            // Submit Buttons
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: GradientButton(
                    text: 'Segmentasikan Pelanggan',
                    isLoading: _isLoading,
                    icon: Icons.bubble_chart_outlined,
                    onPressed: _submitClustering,
                  ),
                ),
                const SizedBox(width: 12.0),
                Container(
                  width: 56.0,
                  height: 56.0,
                  decoration: BoxDecoration(
                    color: isDark ? AppTheme.darkCard : Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(
                      color: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
                    ),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.refresh, color: AppTheme.primaryColor),
                    onPressed: _isLoading ? null : _resetForm,
                    tooltip: 'Reset Form',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30.0),

            // Results Section
            if (_clusterResult != null) ...[
              PremiumCard(
                padding: 0, // Zero padding because header has its own padding
                borderGradient: _clusterResult == 0
                    ? const LinearGradient(colors: [Color(0xFFF59E0B), Color(0xFFD97706)])
                    : _clusterResult == 1
                        ? const LinearGradient(colors: [Color(0xFF10B981), Color(0xFF047857)])
                        : _clusterResult == 2
                            ? const LinearGradient(colors: [Color(0xFFEC4899), Color(0xFFBE185D)])
                            : const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF4338CA)]),
                child: _buildSegmentDetails(_clusterResult!, isDark),
              ),
              const SizedBox(height: 40.0),
            ],

            if (_errorMessage != null) ...[
              PremiumCard(
                borderGradient: AppTheme.warningGradient,
                child: Column(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.redAccent, size: 36),
                    const SizedBox(height: 12.0),
                    const Text(
                      'Terjadi Kesalahan',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.redAccent),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40.0),
            ],
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _ageController.dispose();
    _incomeController.dispose();
    _spendingController.dispose();
    super.dispose();
  }
}
