import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import 'video_player_screen.dart';

class TricepsExercisesScreen extends StatelessWidget {
  const TricepsExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Triceps Egzersizleri',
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
              'Triceps Egzersizleri',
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
              'Tricep Dips',
              'assets/videos/tricep_dips_short.mp4',
              'assets/videos/tricep_dips_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Tricep Pushdown',
              'assets/videos/tricep_pushdown_short.mp4',
              'assets/videos/tricep_pushdown_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Skull Crushers',
              'assets/videos/skull_crushers_short.mp4',
              'assets/videos/skull_crushers_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Overhead Tricep Extension',
              'assets/videos/overhead_tricep_extension_short.mp4',
              'assets/videos/overhead_tricep_extension_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Close-Grip Bench Press',
              'assets/videos/close_grip_bench_press_short.mp4',
              'assets/videos/close_grip_bench_press_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Diamond Push-ups',
              'assets/videos/diamond_push_ups_short.mp4',
              'assets/videos/diamond_push_ups_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Rope Tricep Extension',
              'assets/videos/rope_tricep_extension_short.mp4',
              'assets/videos/rope_tricep_extension_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Single-Arm Cable Tricep Extension',
              'assets/videos/single_arm_tricep_extension_short.mp4',
              'assets/videos/single_arm_tricep_extension_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Dumbell Triceps Kickback',
              'assets/videos/calf_raises_short.mp4',
              'assets/videos/calf_raises_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Single-Arm Dumbell Overhead Extension',
              'assets/videos/calf_raises_short.mp4',
              'assets/videos/calf_raises_tutorial.mp4',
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
