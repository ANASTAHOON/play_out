import 'package:flutter/material.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  _InputScreenState createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  String selectedGender = 'male';
  double height = 177;
  double weight = 70;
  int age = 20;

  void _selectGender(String gender) {
    setState(() {
      selectedGender = gender;
    });
  }

  void _calculateBMI() {
    if (height <= 0 || weight <= 0) return;

    double heightM = height / 100;
    double bmi = weight / (heightM * heightM);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(bmi: bmi, height: height, weight: weight),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        backgroundColor: const Color(0xFF090C22),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: const Color(0xFF090C22),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => _selectGender('male'),
                    child: Container(
                      width: 180,
                      height: 200,
                      decoration: BoxDecoration(
                        color: selectedGender == 'male' ? const Color(0xFF2F2F81) : const Color(0xFF808080),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.male, color: Colors.white, size: 40),
                          Text('Male', style: TextStyle(color: Colors.white, fontSize: 16)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: () => _selectGender('female'),
                    child: Container(
                      width: 180,
                      height: 200,
                      decoration: BoxDecoration(
                        color: selectedGender == 'female' ? const Color(0xFFFF007F) : const Color(0xFF808080),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.female, color: Colors.white, size: 40),
                          Text('Female', style: TextStyle(color: Colors.white, fontSize: 16)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Container(
                height: 200,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF333244),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Height', style: TextStyle(color: Colors.white, fontSize: 18)),
                    Slider(
                      value: height,
                      min: 100,
                      max: 250,
                      activeColor: const Color(0xFFFF007F),
                      inactiveColor: const Color(0xFF666666),
                      onChanged: (value) => setState(() => height = value.roundToDouble()),
                    ),
                    Text('${height.toInt()} cm', style: const TextStyle(color: Colors.white, fontSize: 18)),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 180,
                    width: 180,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF333244),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Weight', style: TextStyle(color: Colors.white, fontSize: 18)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove, color: Colors.white),
                              onPressed: () => setState(() => weight > 30 ? weight-- : weight),
                            ),
                            Text('$weight', style: const TextStyle(color: Colors.white, fontSize: 18)),
                            IconButton(
                              icon: const Icon(Icons.add, color: Colors.white),
                              onPressed: () => setState(() => weight < 200 ? weight++ : weight),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  Container(
                    height: 180,
                    width: 180,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF333244),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Age', style: TextStyle(color: Colors.white, fontSize: 18)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove, color: Colors.white),
                              onPressed: () => setState(() => age > 10 ? age-- : age),
                            ),
                            Text('$age', style: const TextStyle(color: Colors.white, fontSize: 18)),
                            IconButton(
                              icon: const Icon(Icons.add, color: Colors.white),
                              onPressed: () => setState(() => age < 100 ? age++ : age),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _calculateBMI,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF007F),
                  padding: const EdgeInsets.symmetric(horizontal: 150, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Calculate', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultScreen extends StatelessWidget {
  final double bmi;
  final double height;
  final double weight;

   ResultScreen({super.key, required this.bmi, required this.height, required this.weight});

  final Map<String, Map<String, dynamic>> bmiCategories = {
    'UNDERWEIGHT': {'color': Colors.blue, 'message': 'You are underweight. Consider consulting a doctor.'},
    'NORMAL': {'color': Colors.green, 'message': 'You have a normal body weight.\nGood job!'},
    'OVERWEIGHT': {'color': Colors.yellow, 'message': 'You are overweight. Time to hit the gym!'},
    'OBESE': {'color': Colors.orange, 'message': 'You are obese. Please consult a healthcare professional.'},
    'EXTREMELY OBESE': {'color': Colors.red, 'message': 'You are extremely obese. Seek medical advice immediately.'},
  };

  String _getCategory(double bmi) {
    if (bmi < 18.5) return 'UNDERWEIGHT';
    if (bmi <= 24.9) return 'NORMAL';
    if (bmi <= 29.9) return 'OVERWEIGHT';
    if (bmi <= 34.9) return 'OBESE';
    return 'EXTREMELY OBESE';
  }

  @override
  Widget build(BuildContext context) {
    String category = _getCategory(bmi);
    Color categoryColor = bmiCategories[category]?['color'] ?? Colors.white;
    String message = bmiCategories[category]?['message'] ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        backgroundColor: const Color(0xFF090C22),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        color: const Color(0xFF090C22),
        padding: const EdgeInsets.all(100.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Your Result', style: TextStyle(color: Colors.white, fontSize: 24)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF090C22),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(category, style: TextStyle(color: categoryColor, fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      Text(bmi.toStringAsFixed(1), style: const TextStyle(color: Colors.white, fontSize: 48)),
                      const SizedBox(height: 20),
                      Text(message, style: const TextStyle(color: Colors.white, fontSize: 18), textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 39.0),
              child: ElevatedButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const InputScreen()),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF007F),
                  padding: const EdgeInsets.symmetric(horizontal: 67, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Re-Calculate', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ]///o
        ),
      ),
    );
  }
}