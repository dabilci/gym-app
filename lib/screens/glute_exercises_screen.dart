import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import 'video_player_screen.dart';

class GluteExercisesScreen extends StatelessWidget {
  const GluteExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Kalça Egzersizleri',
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
              'Kalça Egzersizleri',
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
              'Squat',
              'assets/videos/squat_short.mp4',
              'assets/videos/squat_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Glute Bridge',
              'assets/videos/glute_bridge_short.mp4',
              'assets/videos/glute_bridge_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'HyperExtension',
              'assets/videos/calf_raises_short.mp4',
              'assets/videos/calf_raises_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Hip Thrust',
              'assets/videos/hip_thrust_short.mp4',
              'assets/videos/hip_thrust_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Lunges',
              'assets/videos/lunges_short.mp4',
              'assets/videos/lunges_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Step-ups',
              'assets/videos/step_ups_short.mp4',
              'assets/videos/step_ups_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Romanian Deadlift',
              'assets/videos/romanian_deadlift_short.mp4',
              'assets/videos/romanian_deadlift_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Donkey Kicks',
              'assets/videos/donkey_kicks_short.mp4',
              'assets/videos/donkey_kicks_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Fire Hydrants',
              'assets/videos/fire_hydrants_short.mp4',
              'assets/videos/fire_hydrants_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Lateral Band Walk',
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
