import 'package:flutter/material.dart';
import '../constants/app_theme.dart';

class WomanTrainingScreen extends StatelessWidget {
  const WomanTrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Kadın Antrenman Programları',
          style: TextStyle(
            color: AppTheme.primaryTextColor,
            fontFamily: 'Poppins',
          ),
        ),
        iconTheme: const IconThemeData(color: AppTheme.appBarIconColor),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.appBarIconColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text(
              'Haftada kaç gün idmana gelmeyi düşünüyorsunuz?',
              style: TextStyle(
                color: AppTheme.primaryTextColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 50),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1.5,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  final days = index + 2;
                  return SizedBox(
                    child: ElevatedButton(
                      style: AppTheme.primaryButtonStyle.copyWith(
                        minimumSize: MaterialStateProperty.all(const Size(150, 100)),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WomanDaySelectionScreen(selectedDays: days),
                          ),
                        );
                      },
                      child: Text(
                        '$days Gün',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.buttonTextColor,
                          fontFamily: 'Poppins',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WomanDaySelectionScreen extends StatelessWidget {
  final int selectedDays;
  
  const WomanDaySelectionScreen({
    super.key,
    required this.selectedDays,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: Text(
          '$selectedDays Günlük Kadın Programı',
          style: const TextStyle(
            color: AppTheme.primaryTextColor,
            fontFamily: 'Poppins',
          ),
        ),
        iconTheme: const IconThemeData(color: AppTheme.appBarIconColor),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.appBarIconColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: _buildTrainingContent(selectedDays),
      ),
    );
  }

  Widget _buildTrainingContent(int days) {
    switch (days) {
      case 2:
        return _build2DayProgram();
      case 3:
        return _build3DayProgram();
      case 4:
        return _build4DayProgram();
      case 5:
        return _build5DayProgram();
      case 6:
        return _build6DayProgram();
      case 7:
        return _build7DayProgram();
      default:
        return const Center(
          child: Text(
            'Program bulunamadı',
            style: TextStyle(
              color: AppTheme.primaryTextColor,
              fontSize: 18,
              fontFamily: 'Poppins',
            ),
          ),
        );
    }
  }

  Widget _build2DayProgram() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDayCard('1. Gün - Üst Vücut', [
          'Bench Press: 3 set x 12 tekrar',
          'Dumbbell Row: 3 set x 12 tekrar',
          'Shoulder Press: 3 set x 10 tekrar',
          'Bicep Curl: 3 set x 12 tekrar',
          'Tricep Dips: 3 set x 10 tekrar',
          'Plank: 3 set x 30 saniye',
          'Cardio: 20 dakika yürüyüş',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('2. Gün - Alt Vücut', [
          'Squat: 3 set x 15 tekrar',
          'Lunges: 3 set x 12 tekrar (her bacak)',
          'Leg Press: 3 set x 12 tekrar',
          'Calf Raises: 3 set x 20 tekrar',
          'Glute Bridge: 3 set x 15 tekrar',
          'Russian Twist: 3 set x 20 tekrar',
          'Cardio: 20 dakika bisiklet',
        ]),
      ],
    );
  }

  Widget _build3DayProgram() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDayCard('1. Gün - Göğüs & Triceps', [
          'Bench Press: 4 set x 12 tekrar',
          'Incline Dumbbell Press: 3 set x 12 tekrar',
          'Chest Flyes: 3 set x 12 tekrar',
          'Tricep Dips: 3 set x 12 tekrar',
          'Tricep Pushdown: 3 set x 15 tekrar',
          'Plank: 3 set x 45 saniye',
          'Cardio: 15 dakika koşu',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('2. Gün - Sırt & Biceps', [
          'Pull-ups: 3 set x 8 tekrar',
          'Dumbbell Row: 4 set x 12 tekrar',
          'Lat Pulldown: 3 set x 12 tekrar',
          'Bicep Curl: 4 set x 12 tekrar',
          'Hammer Curl: 3 set x 12 tekrar',
          'Russian Twist: 3 set x 25 tekrar',
          'Cardio: 15 dakika yürüyüş',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('3. Gün - Bacak & Omuz', [
          'Squat: 4 set x 15 tekrar',
          'Leg Press: 3 set x 12 tekrar',
          'Shoulder Press: 3 set x 12 tekrar',
          'Lateral Raises: 3 set x 15 tekrar',
          'Calf Raises: 4 set x 20 tekrar',
          'Glute Bridge: 3 set x 20 tekrar',
          'Cardio: 20 dakika bisiklet',
        ]),
      ],
    );
  }

  Widget _build4DayProgram() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDayCard('1. Gün - Göğüs', [
          'Bench Press: 4 set x 12 tekrar',
          'Incline Dumbbell Press: 3 set x 12 tekrar',
          'Decline Press: 3 set x 12 tekrar',
          'Chest Flyes: 3 set x 15 tekrar',
          'Push-ups: 3 set x 15 tekrar',
          'Plank: 3 set x 60 saniye',
          'Cardio: 20 dakika koşu',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('2. Gün - Sırt', [
          'Pull-ups: 4 set x 8 tekrar',
          'Barbell Row: 4 set x 12 tekrar',
          'Lat Pulldown: 3 set x 12 tekrar',
          'Seated Row: 3 set x 12 tekrar',
          'Face Pulls: 3 set x 15 tekrar',
          'Russian Twist: 3 set x 30 tekrar',
          'Cardio: 15 dakika yürüyüş',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('3. Gün - Bacak', [
          'Squat: 4 set x 15 tekrar',
          'Leg Press: 3 set x 12 tekrar',
          'Lunges: 3 set x 15 tekrar (her bacak)',
          'Leg Extensions: 3 set x 15 tekrar',
          'Calf Raises: 4 set x 25 tekrar',
          'Glute Bridge: 3 set x 20 tekrar',
          'Cardio: 20 dakika bisiklet',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('4. Gün - Omuz & Kollar', [
          'Shoulder Press: 4 set x 12 tekrar',
          'Lateral Raises: 3 set x 15 tekrar',
          'Bicep Curl: 4 set x 12 tekrar',
          'Tricep Dips: 3 set x 12 tekrar',
          'Hammer Curl: 3 set x 12 tekrar',
          'Tricep Pushdown: 3 set x 15 tekrar',
          'Cardio: 15 dakika koşu',
        ]),
      ],
    );
  }

  Widget _build5DayProgram() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDayCard('1. Gün - Göğüs & Triceps', [
          'Bench Press: 4 set x 12 tekrar',
          'Incline Dumbbell Press: 3 set x 12 tekrar',
          'Chest Flyes: 3 set x 15 tekrar',
          'Tricep Dips: 4 set x 12 tekrar',
          'Tricep Pushdown: 3 set x 15 tekrar',
          'Plank: 3 set x 60 saniye',
          'Cardio: 20 dakika koşu',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('2. Gün - Sırt & Biceps', [
          'Pull-ups: 4 set x 8 tekrar',
          'Barbell Row: 4 set x 12 tekrar',
          'Lat Pulldown: 3 set x 12 tekrar',
          'Bicep Curl: 4 set x 12 tekrar',
          'Hammer Curl: 3 set x 12 tekrar',
          'Russian Twist: 3 set x 30 tekrar',
          'Cardio: 15 dakika yürüyüş',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('3. Gün - Bacak', [
          'Squat: 4 set x 15 tekrar',
          'Leg Press: 3 set x 12 tekrar',
          'Lunges: 3 set x 15 tekrar (her bacak)',
          'Leg Extensions: 3 set x 15 tekrar',
          'Calf Raises: 4 set x 25 tekrar',
          'Glute Bridge: 3 set x 20 tekrar',
          'Cardio: 20 dakika bisiklet',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('4. Gün - Omuz', [
          'Shoulder Press: 4 set x 12 tekrar',
          'Lateral Raises: 3 set x 15 tekrar',
          'Front Raises: 3 set x 15 tekrar',
          'Rear Delt Flyes: 3 set x 15 tekrar',
          'Shrugs: 3 set x 15 tekrar',
          'Plank: 3 set x 60 saniye',
          'Cardio: 15 dakika koşu',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('5. Gün - Kollar & Core', [
          'Bicep Curl: 4 set x 12 tekrar',
          'Tricep Dips: 4 set x 12 tekrar',
          'Hammer Curl: 3 set x 12 tekrar',
          'Tricep Pushdown: 3 set x 15 tekrar',
          'Russian Twist: 3 set x 30 tekrar',
          'Leg Raises: 3 set x 15 tekrar',
          'Cardio: 20 dakika yürüyüş',
        ]),
      ],
    );
  }

  Widget _build6DayProgram() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDayCard('1. Gün - Göğüs', [
          'Bench Press: 4 set x 12 tekrar',
          'Incline Dumbbell Press: 3 set x 12 tekrar',
          'Decline Press: 3 set x 12 tekrar',
          'Chest Flyes: 3 set x 15 tekrar',
          'Push-ups: 3 set x 15 tekrar',
          'Plank: 3 set x 60 saniye',
          'Cardio: 20 dakika koşu',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('2. Gün - Sırt', [
          'Pull-ups: 4 set x 8 tekrar',
          'Barbell Row: 4 set x 12 tekrar',
          'Lat Pulldown: 3 set x 12 tekrar',
          'Seated Row: 3 set x 12 tekrar',
          'Face Pulls: 3 set x 15 tekrar',
          'Russian Twist: 3 set x 30 tekrar',
          'Cardio: 15 dakika yürüyüş',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('3. Gün - Bacak', [
          'Squat: 4 set x 15 tekrar',
          'Leg Press: 3 set x 12 tekrar',
          'Lunges: 3 set x 15 tekrar (her bacak)',
          'Leg Extensions: 3 set x 15 tekrar',
          'Calf Raises: 4 set x 25 tekrar',
          'Glute Bridge: 3 set x 20 tekrar',
          'Cardio: 20 dakika bisiklet',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('4. Gün - Omuz', [
          'Shoulder Press: 4 set x 12 tekrar',
          'Lateral Raises: 3 set x 15 tekrar',
          'Front Raises: 3 set x 15 tekrar',
          'Rear Delt Flyes: 3 set x 15 tekrar',
          'Shrugs: 3 set x 15 tekrar',
          'Plank: 3 set x 60 saniye',
          'Cardio: 15 dakika koşu',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('5. Gün - Kollar', [
          'Bicep Curl: 4 set x 12 tekrar',
          'Tricep Dips: 4 set x 12 tekrar',
          'Hammer Curl: 3 set x 12 tekrar',
          'Tricep Pushdown: 3 set x 15 tekrar',
          'Preacher Curl: 3 set x 12 tekrar',
          'Skull Crushers: 3 set x 12 tekrar',
          'Cardio: 15 dakika yürüyüş',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('6. Gün - Core & Cardio', [
          'Plank: 3 set x 60 saniye',
          'Russian Twist: 3 set x 30 tekrar',
          'Leg Raises: 3 set x 15 tekrar',
          'Crunches: 3 set x 20 tekrar',
          'Mountain Climbers: 3 set x 30 tekrar',
          'Bicycle Crunches: 3 set x 20 tekrar',
          'Cardio: 30 dakika karışık',
        ]),
      ],
    );
  }

  Widget _build7DayProgram() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDayCard('1. Gün - Göğüs & Triceps', [
          'Bench Press: 4 set x 12 tekrar',
          'Incline Dumbbell Press: 3 set x 12 tekrar',
          'Chest Flyes: 3 set x 15 tekrar',
          'Tricep Dips: 4 set x 12 tekrar',
          'Tricep Pushdown: 3 set x 15 tekrar',
          'Plank: 3 set x 60 saniye',
          'Cardio: 20 dakika koşu',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('2. Gün - Sırt & Biceps', [
          'Pull-ups: 4 set x 8 tekrar',
          'Barbell Row: 4 set x 12 tekrar',
          'Lat Pulldown: 3 set x 12 tekrar',
          'Bicep Curl: 4 set x 12 tekrar',
          'Hammer Curl: 3 set x 12 tekrar',
          'Russian Twist: 3 set x 30 tekrar',
          'Cardio: 15 dakika yürüyüş',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('3. Gün - Bacak', [
          'Squat: 4 set x 15 tekrar',
          'Leg Press: 3 set x 12 tekrar',
          'Lunges: 3 set x 15 tekrar (her bacak)',
          'Leg Extensions: 3 set x 15 tekrar',
          'Calf Raises: 4 set x 25 tekrar',
          'Glute Bridge: 3 set x 20 tekrar',
          'Cardio: 20 dakika bisiklet',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('4. Gün - Omuz', [
          'Shoulder Press: 4 set x 12 tekrar',
          'Lateral Raises: 3 set x 15 tekrar',
          'Front Raises: 3 set x 15 tekrar',
          'Rear Delt Flyes: 3 set x 15 tekrar',
          'Shrugs: 3 set x 15 tekrar',
          'Plank: 3 set x 60 saniye',
          'Cardio: 15 dakika koşu',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('5. Gün - Kollar', [
          'Bicep Curl: 4 set x 12 tekrar',
          'Tricep Dips: 4 set x 12 tekrar',
          'Hammer Curl: 3 set x 12 tekrar',
          'Tricep Pushdown: 3 set x 15 tekrar',
          'Preacher Curl: 3 set x 12 tekrar',
          'Skull Crushers: 3 set x 12 tekrar',
          'Cardio: 15 dakika yürüyüş',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('6. Gün - Core', [
          'Plank: 3 set x 60 saniye',
          'Russian Twist: 3 set x 30 tekrar',
          'Leg Raises: 3 set x 15 tekrar',
          'Crunches: 3 set x 20 tekrar',
          'Mountain Climbers: 3 set x 30 tekrar',
          'Bicycle Crunches: 3 set x 20 tekrar',
          'Cardio: 20 dakika karışık',
        ]),
        const SizedBox(height: 20),
        _buildDayCard('7. Gün - Dinlenme & Esneme', [
          'Hafif yürüyüş: 30 dakika',
          'Esneme hareketleri: 15 dakika',
          'Yoga veya pilates: 20 dakika',
          'Meditasyon: 10 dakika',
          'Masaj veya foam rolling: 15 dakika',
          'Hidrasyon ve beslenme kontrolü',
          'Uyku düzeni kontrolü',
        ]),
      ],
    );
  }

  Widget _buildDayCard(String title, List<String> exercises) {
    return Card(
      color: Colors.grey[900],
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: AppTheme.buttonColor, width: 2),
      ),
      child: ExpansionTile(
        title: Text(
          title,
          style: const TextStyle(
            color: AppTheme.primaryTextColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins',
          ),
        ),
        iconColor: AppTheme.buttonColor,
        collapsedIconColor: AppTheme.buttonColor,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: exercises.map((exercise) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Text(
                  '• $exercise',
                  style: const TextStyle(
                    color: AppTheme.primaryTextColor,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                  ),
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
} 