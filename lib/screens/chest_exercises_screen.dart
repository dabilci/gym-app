import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import 'video_player_screen.dart';

class ChestExercisesScreen extends StatelessWidget {
  const ChestExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Göğüs Egzersizleri',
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
              'Göğüs Egzersizleri',
              style: TextStyle(
                color: AppTheme.primaryTextColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
            ),
            const SizedBox(height: 20),
            _buildExerciseCard(
              context,
              'Bench Press',
              'assets/videos/bench_press_short.mp4',
              'assets/videos/bench_press_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Chest Press',
              'assets/videos/bench_press_short.mp4',
              'assets/videos/bench_press_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Incline Dumbbell Press',
              'assets/videos/incline_dumbbell_press_short.mp4',
              'assets/videos/incline_dumbbell_press_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Incline Smith Matchine Press',
              'assets/videos/dumbbell_pullover_short.mp4',
              'assets/videos/dumbbell_pullover_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Decline Press',
              'assets/videos/decline_press_short.mp4',
              'assets/videos/decline_press_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Dumbell Flyes',
              'assets/videos/chest_flyes_short.mp4',
              'assets/videos/chest_flyes_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Push-ups',
              'assets/videos/push_ups_short.mp4',
              'assets/videos/push_ups_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Cable Flyes',
              'assets/videos/cable_flyes_short.mp4',
              'assets/videos/cable_flyes_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Pec Deck',
              'assets/videos/dumbbell_pullover_short.mp4',
              'assets/videos/dumbbell_pullover_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Dips',
              'assets/videos/dips_short.mp4',
              'assets/videos/dips_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Dumbbell Pullover',
              'assets/videos/dumbbell_pullover_short.mp4',
              'assets/videos/dumbbell_pullover_tutorial.mp4',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseCard(BuildContext context, String title,
      String shortVideoPath, String tutorialVideoPath) {
    return Card(
      color: Colors.grey[900],
      elevation: 5,
      margin: const EdgeInsets.only(bottom: 15),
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
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VideoPlayerScreen(
                                videoPath: shortVideoPath,
                                title: '$title - Kısa Video',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.play_circle_outline,
                            color: AppTheme.buttonTextColor),
                        label: const Text(
                          'Kısa Video',
                          style: TextStyle(
                            color: AppTheme.buttonTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        style: AppTheme.primaryButtonStyle.copyWith(
                          minimumSize: MaterialStateProperty.all(
                              const Size(double.infinity, 50)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VideoPlayerScreen(
                                videoPath: tutorialVideoPath,
                                title: '$title - Anlatımlı Video',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.video_library,
                            color: AppTheme.buttonTextColor),
                        label: const Text(
                          'Anlatımlı Video',
                          style: TextStyle(
                            color: AppTheme.buttonTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        style: AppTheme.primaryButtonStyle.copyWith(
                          minimumSize: MaterialStateProperty.all(
                              const Size(double.infinity, 50)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
