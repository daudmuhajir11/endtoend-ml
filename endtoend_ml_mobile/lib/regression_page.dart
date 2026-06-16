import 'package:flutter/material.dart';
import 'api_service.dart';
import 'theme.dart';
import 'widgets.dart';

class RegressionPage extends StatefulWidget {
  final ApiService apiService;

  const RegressionPage({super.key, required this.apiService});

  @override
  State<RegressionPage> createState() => _RegressionPageState();
}

class _RegressionPageState extends State<RegressionPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers for 8 features
  final _medIncController = TextEditingController(text: '6.8');
  final _houseAgeController = TextEditingController(text: '27');
  final _aveRoomsController = TextEditingController(text: '9.3333');
  final _aveBedrmsController = TextEditingController(text: '0.971880');
  final _populationController = TextEditingController(text: '2401');
  final _aveOccupController = TextEditingController(text: '1.4');
  final _latitudeController = TextEditingController(text: '34');
  final _longitudeController = TextEditingController(text: '-100');

  bool _isLoading = false;
  String? _predictionResult;
  String? _errorMessage;
  String _selectedPreset = 'Default';

  // Presets mapping
  final Map<String, Map<String, String>> _presets = {
    'Default': {
      'MedInc': '6.8',
      'HouseAge': '27',
      'AveRooms': '9.3333',
      'AveBedrms': '0.971880',
      'Population': '2401',
      'AveOccup': '1.4',
      'Latitude': '34',
      'Longitude': '-100',
    },
    'Apartemen Kota': {
      'MedInc': '3.2',
      'HouseAge': '45.0',
      'AveRooms': '3.8',
      'AveBedrms': '1.0',
      'Population': '3200.0',
      'AveOccup': '2.1',
      'Latitude': '37.77',
      'Longitude': '-122.41',
    },
    'Kawasan Mewah': {
      'MedInc': '12.5',
      'HouseAge': '8.0',
      'AveRooms': '8.5',
      'AveBedrms': '1.1',
      'Population': '950.0',
      'AveOccup': '2.8',
      'Latitude': '33.68',
      'Longitude': '-117.82',
    },
    'Suburban Biasa': {
      'MedInc': '4.5',
      'HouseAge': '20.0',
      'AveRooms': '5.2',
      'AveBedrms': '1.0',
      'Population': '1800.0',
      'AveOccup': '3.0',
      'Latitude': '34.05',
      'Longitude': '-118.24',
    }
  };

  void _applyPreset(String presetName) {
    final preset = _presets[presetName];
    if (preset != null) {
      setState(() {
        _selectedPreset = presetName;
        _medIncController.text = preset['MedInc']!;
        _houseAgeController.text = preset['HouseAge']!;
        _aveRoomsController.text = preset['AveRooms']!;
        _aveBedrmsController.text = preset['AveBedrms']!;
        _populationController.text = preset['Population']!;
        _aveOccupController.text = preset['AveOccup']!;
        _latitudeController.text = preset['Latitude']!;
        _longitudeController.text = preset['Longitude']!;
        
        // Reset result on change
        _predictionResult = null;
        _errorMessage = null;
      });
    }
  }

  Future<void> _submitPrediction() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _predictionResult = null;
      _errorMessage = null;
    });

    // Parse values
    final Map<String, dynamic> requestData = {
      'MedInc': double.parse(_medIncController.text.trim()),
      'HouseAge': double.parse(_houseAgeController.text.trim()),
      'AveRooms': double.parse(_aveRoomsController.text.trim()),
      'AveBedrms': double.parse(_aveBedrmsController.text.trim()),
      'Population': double.parse(_populationController.text.trim()),
      'AveOccup': double.parse(_aveOccupController.text.trim()),
      'Latitude': double.parse(_latitudeController.text.trim()),
      'Longitude': double.parse(_longitudeController.text.trim()),
    };

    final result = await widget.apiService.predictHousePrice(requestData);

    setState(() {
      _isLoading = false;
      if (result['success'] == true) {
        _predictionResult = result['prediction'];
      } else {
        _errorMessage = result['message'];
      }
    });
  }

  void _resetForm() {
    _applyPreset('Default');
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
            // Top Description
            Text(
              'California Housing Predictor',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 6.0),
            Text(
              'Prediksi harga rumah menggunakan model Random Forest Regression berdasarkan 8 parameter geografis dan demografis.',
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

            // Form Fields Grid (using columns and rows)
            CustomTextField(
              controller: _medIncController,
              label: 'Median Income (MedInc)',
              hint: 'e.g. 6.8 (dalam puluhan ribu USD/tahun)',
              icon: Icons.monetization_on_outlined,
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _houseAgeController,
                    label: 'Umur Rumah (Age)',
                    hint: 'e.g. 27',
                    icon: Icons.calendar_today_outlined,
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: CustomTextField(
                    controller: _populationController,
                    label: 'Populasi (Pop)',
                    hint: 'e.g. 2401',
                    icon: Icons.people_outline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _aveRoomsController,
                    label: 'Rata-rata Kamar',
                    hint: 'e.g. 9.3333',
                    icon: Icons.meeting_room_outlined,
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: CustomTextField(
                    controller: _aveBedrmsController,
                    label: 'Rata-rata K. Tidur',
                    hint: 'e.g. 0.971880',
                    icon: Icons.bed_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            CustomTextField(
              controller: _aveOccupController,
              label: 'Kepadatan Penghuni (AveOccup)',
              hint: 'e.g. 1.4 (rata-rata orang per rumah)',
              icon: Icons.home_work_outlined,
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _latitudeController,
                    label: 'Latitude',
                    hint: 'e.g. 34',
                    icon: Icons.map_outlined,
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: CustomTextField(
                    controller: _longitudeController,
                    label: 'Longitude',
                    hint: 'e.g. -100',
                    icon: Icons.explore_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24.0),

            // Submit Buttons
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: GradientButton(
                    text: 'Prediksi Harga',
                    isLoading: _isLoading,
                    icon: Icons.analytics_outlined,
                    onPressed: _submitPrediction,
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
            if (_predictionResult != null) ...[
              PremiumCard(
                borderGradient: AppTheme.primaryGradient,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.check_circle, color: AppTheme.secondaryColor, size: 24),
                        SizedBox(width: 8.0),
                        Text(
                          'Prediksi Sukses!',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.secondaryColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16.0),
                    Text(
                      'Estimasi Nilai Rumah Median:',
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      '\$${(double.parse(_predictionResult!) * 100000).toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      'Skor Model Raw: $_predictionResult (dalam \$100,000)',
                      style: TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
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
    _medIncController.dispose();
    _houseAgeController.dispose();
    _aveRoomsController.dispose();
    _aveBedrmsController.dispose();
    _populationController.dispose();
    _aveOccupController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    super.dispose();
  }
}
