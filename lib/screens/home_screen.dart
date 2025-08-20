import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cropify/services/crop_predictor_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isDarkMode = false;
  bool hasError = false;
  String result = '';
  bool isLoading = false;

  final List<TextEditingController> controllers = List.generate(
    7,
    (index) => TextEditingController(),
  );

  final List<Map<String, dynamic>> inputFields = [
    {'label': 'Nitrogen', 'unit': 'Kg/ha', 'min': 0, 'max': 140},
    {'label': 'Phosphorus', 'unit': 'Kg/ha', 'min': 5, 'max': 145},
    {'label': 'Potassium', 'unit': 'Kg/ha', 'min': 5, 'max': 205},
    {'label': 'Temperature', 'unit': '°C', 'min': 8.8, 'max': 44},
    {'label': 'Humidity', 'unit': '%', 'min': 14, 'max': 100},
    {'label': 'pH value', 'unit': '', 'min': 3.5, 'max': 10},
    {'label': 'Rainfall', 'unit': 'mm', 'min': 20, 'max': 300},
  ];

  @override
  void initState() {
    super.initState();
    _initializeTensorFlow();
  }

  Future<void> _initializeTensorFlow() async {
    try {
      await CropPredictorService.initialize();
    } catch (e) {
      print('Failed to initialize TensorFlow: $e');
    }
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    CropPredictorService.dispose();
    super.dispose();
  }

  void _validateInput(String value, int index) {
    if (value.isEmpty) {
      setState(() {
        hasError = false;
      });
      return;
    }

    final double? numValue = double.tryParse(value);
    if (numValue == null) {
      setState(() {
        hasError = true;
      });
      return;
    }

    final field = inputFields[index];
    final bool isOutOfRange = numValue < field['min'] || numValue > field['max'];
    
    setState(() {
      hasError = isOutOfRange;
    });
  }

  Future<void> _predictCrop() async {
    if (hasError) {
      _showSnackBar('Please correct the input values');
      return;
    }

    final inputs = controllers.map((controller) {
      final value = double.tryParse(controller.text);
      if (value == null) {
        throw Exception('Invalid input values');
      }
      return value;
    }).toList();

    setState(() {
      isLoading = true;
      result = '';
    });

    try {
      final prediction = await CropPredictorService.predict(inputs);
      setState(() {
        result = 'Predicted Crop: ${prediction['crop']} (${prediction['confidence'].toStringAsFixed(2)}%)';
      });
    } catch (e) {
      setState(() {
        result = 'Prediction failed: ${e.toString()}';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _clearInputs() {
    for (var controller in controllers) {
      controller.clear();
    }
    setState(() {
      result = '';
      hasError = false;
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = isDarkMode ? ThemeData.dark() : ThemeData.light();
    
    return Theme(
      data: theme,
      child: Scaffold(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        appBar: AppBar(
          backgroundColor: isDarkMode ? Colors.black : Colors.white,
          elevation: 0,
          title: Text(
            'Crop Recommendation',
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black,
              fontSize: 22,
            ),
          ),
          actions: [
            _buildThemeToggle(),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ...List.generate(7, (index) => _buildInputField(index)),
              const SizedBox(height: 20),
              _buildActionButtons(),
              if (result.isNotEmpty) ...[
                const SizedBox(height: 20),
                _buildResultCard(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeToggle() {
    return Container(
      height: 40,
      width: 75,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDarkMode ? Colors.white : Colors.black,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => setState(() => isDarkMode = false),
            child: Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey : Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset(
                'assets/images/light1.png',
                height: 30,
                width: 30,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => isDarkMode = true),
            child: Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.black : Colors.grey,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset(
                'assets/images/dark1.png',
                height: 20,
                width: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(int index) {
    final field = inputFields[index];
    final controller = controllers[index];
    final value = controller.text;
    final double? numValue = double.tryParse(value);
    final bool isOutOfRange = numValue != null && 
        (numValue < field['min'] || numValue > field['max']);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '${field['label']}: ',
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            if (isOutOfRange)
              Text(
                'Out of Range (${field['min']} to ${field['max']})',
                style: const TextStyle(color: Colors.red),
              ),
          ],
        ),
        const SizedBox(height: 5),
        Container(
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            border: Border.all(
              color: isOutOfRange 
                  ? Colors.red 
                  : (isDarkMode ? Colors.white : Colors.black),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: ' ${field['min']} to ${field['max']}',
                    hintStyle: const TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onChanged: (value) => _validateInput(value, index),
                ),
              ),
              if (field['unit'].isNotEmpty)
                Container(
                  width: 50,
                  height: 40,
                  alignment: Alignment.center,
                  child: Text(
                    field['unit'],
                    style: TextStyle(
                      color: isDarkMode ? Colors.white : Colors.black,
                      fontSize: 15,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          onPressed: hasError || isLoading ? null : _predictCrop,
          style: ElevatedButton.styleFrom(
            backgroundColor: hasError ? Colors.red : (isDarkMode ? Colors.white : Colors.black),
            foregroundColor: isDarkMode ? Colors.black : Colors.white,
            minimumSize: const Size(150, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text(
                  'Predict',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
        ),
        ElevatedButton(
          onPressed: _clearInputs,
          style: ElevatedButton.styleFrom(
            backgroundColor: isDarkMode ? Colors.white : Colors.black,
            foregroundColor: isDarkMode ? Colors.black : Colors.white,
            minimumSize: const Size(150, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text(
            'Clear',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildResultCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[900] : Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDarkMode ? Colors.white : Colors.black,
        ),
      ),
      child: Text(
        result,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: isDarkMode ? Colors.white : Colors.black,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
} 