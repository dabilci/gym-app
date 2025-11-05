import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import 'video_player_screen.dart';

class BicepsExercisesScreen extends StatelessWidget {
  const BicepsExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Biceps Egzersizleri',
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
              'Biceps Egzersizleri',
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
              'Barbell Curl',
              'assets/videos/barbell_curl_short.mp4',
              'assets/videos/barbell_curl_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Dumbbell Curl',
              'assets/videos/dumbbell_curl_short.mp4',
              'assets/videos/dumbbell_curl_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Hammer Curl',
              'assets/videos/hammer_curl_short.mp4',
              'assets/videos/hammer_curl_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Preacher Curl',
              'assets/videos/preacher_curl_short.mp4',
              'assets/videos/preacher_curl_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Cable Curl',
              'assets/videos/cable_curl_short.mp4',
              'assets/videos/cable_curl_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Concentration Curl',
              'assets/videos/concentration_curl_short.mp4',
              'assets/videos/concentration_curl_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Incline Dumbbell Curl',
              'assets/videos/incline_dumbbell_curl_short.mp4',
              'assets/videos/incline_dumbbell_curl_tutorial.mp4',
            ),
            _buildExerciseCard(
              context,
              'Spider Curl',
              'assets/videos/spider_curl_short.mp4',
              'assets/videos/spider_curl_tutorial.mp4',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseCard(BuildContext context, String title, String shortVideoPath, String tutorialVideoPath) {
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
                        icon: const Icon(Icons.play_circle_outline, color: AppTheme.buttonTextColor),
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
                          minimumSize: MaterialStateProperty.all(const Size(double.infinity, 50)),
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
                        icon: const Icon(Icons.video_library, color: AppTheme.buttonTextColor),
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
                          minimumSize: MaterialStateProperty.all(const Size(double.infinity, 50)),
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