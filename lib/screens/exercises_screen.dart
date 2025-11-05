import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import 'chest_exercises_screen.dart';
import 'back_exercises_screen.dart';
import 'biceps_exercises_screen.dart';
import 'triceps_exercises_screen.dart';
import 'legs_exercises_screen.dart';
import 'shoulder_exercises_screen.dart';
import 'glute_exercises_screen.dart';
import 'abs_exercises_screen.dart';

class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Egzersizler',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Hangi kas grubunun egzersizlerini görmek istiyorsunuz?',
              style: TextStyle(
                color: AppTheme.primaryTextColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 1.2,
              children: [
                _buildMuscleGroupButton(
                  context,
                  'assets/images/chest.png',
                  'CHEST',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChestExercisesScreen()),
                  ),
                ),
                _buildMuscleGroupButton(
                  context,
                  'assets/images/back.png',
                  'BACK',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BackExercisesScreen()),
                  ),
                ),
                _buildMuscleGroupButton(
                  context,
                  'assets/images/biceps.png',
                  'BICEPS',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BicepsExercisesScreen()),
                  ),
                ),
                _buildMuscleGroupButton(
                  context,
                  'assets/images/triceps.png',
                  'TRICEPS',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TricepsExercisesScreen()),
                  ),
                ),
                _buildMuscleGroupButton(
                  context,
                  'assets/images/legs.png',
                  'LEGS',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LegsExercisesScreen()),
                  ),
                ),
                _buildMuscleGroupButton(
                  context,
                  'assets/images/shoulder.png',
                  'SHOULDER',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ShoulderExercisesScreen()),
                  ),
                ),
                _buildMuscleGroupButton(
                  context,
                  'assets/images/glute.png',
                  'GLUTE',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const GluteExercisesScreen()),
                  ),
                ),
                _buildMuscleGroupButton(
                  context,
                  'assets/images/abs.png',
                  'ABS',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AbsExercisesScreen()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMuscleGroupButton(
    BuildContext context,
    String imagePath,
    String title,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      child: ElevatedButton(
        style: AppTheme.primaryButtonStyle.copyWith(
          minimumSize: MaterialStateProperty.all(const Size(150, 120)),
        ),
        onPressed: onPressed,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(
                        Icons.fitness_center,
                        size: 30,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppTheme.buttonTextColor,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
