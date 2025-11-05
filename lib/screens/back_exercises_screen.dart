import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import 'video_player_screen.dart';

class BackExercisesScreen extends StatelessWidget {
  const BackExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Sırt Egzersizleri',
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
              'Sırt Egzersizleri',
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
              'Pull-ups',
              'assets/videos/pull_ups_short.mp4',
              'assets/videos/pull_ups_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Barbell Row',
              'assets/videos/barbell_row_short.mp4',
              'assets/videos/barbell_row_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Lat Pulldown',
              'assets/videos/lat_pulldown_short.mp4',
              'assets/videos/lat_pulldown_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Reverse Lat Pulldown',
              'assets/videos/pull_ups_short.mp4',
              'assets/videos/pull_ups_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'V-Bar Lat Pulldown',
              'assets/videos/pull_ups_short.mp4',
              'assets/videos/pull_ups_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Seated Row',
              'assets/videos/seated_row_short.mp4',
              'assets/videos/seated_row_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Machine Row',
              'assets/videos/pull_ups_short.mp4',
              'assets/videos/pull_ups_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Deadlift',
              'assets/videos/deadlift_short.mp4',
              'assets/videos/deadlift_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Face Pulls',
              'assets/videos/face_pulls_short.mp4',
              'assets/videos/face_pulls_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'T-Bar Row',
              'assets/videos/t_bar_row_short.mp4',
              'assets/videos/t_bar_row_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Dumbbell Row',
              'assets/videos/dumbbell_row_short.mp4',
              'assets/videos/dumbbell_row_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'One-hand Cable Row',
              'assets/videos/pull_ups_short.mp4',
              'assets/videos/pull_ups_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Cable Pullover',
              'assets/videos/pull_ups_short.mp4',
              'assets/videos/pull_ups_tutorial.mp4',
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
