import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import 'video_player_screen.dart';

class AbsExercisesScreen extends StatelessWidget {
  const AbsExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Karın Egzersizleri',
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
              'Karın Egzersizleri',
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
              'Plank',
              'assets/videos/plank_short.mp4',
              'assets/videos/plank_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'V-Ups',
              'assets/videos/plank_short.mp4',
              'assets/videos/plank_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Mekik',
              'assets/videos/crunches_short.mp4',
              'assets/videos/crunches_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Russian Twist',
              'assets/videos/russian_twist_short.mp4',
              'assets/videos/russian_twist_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Hanging Leg Raises',
              'assets/videos/plank_short.mp4',
              'assets/videos/plank_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Hanging Knee Raises',
              'assets/videos/plank_short.mp4',
              'assets/videos/plank_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Leg Raises',
              'assets/videos/leg_raises_short.mp4',
              'assets/videos/leg_raises_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Bicycle Crunches',
              'assets/videos/bicycle_crunches_short.mp4',
              'assets/videos/bicycle_crunches_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Mountain Climbers',
              'assets/videos/mountain_climbers_short.mp4',
              'assets/videos/mountain_climbers_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Side Plank',
              'assets/videos/side_plank_short.mp4',
              'assets/videos/side_plank_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Cable Crunch',
              'assets/videos/plank_short.mp4',
              'assets/videos/plank_tutorial.mp4',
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
