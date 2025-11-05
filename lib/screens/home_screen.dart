import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../widgets/menu_button.dart';
import 'training_programs_screen.dart';
import 'exercises_screen.dart';
import 'useful_information_screen.dart';
import 'about_us_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        toolbarHeight: 100, // AppBar yüksekliğini büyüt
        backgroundColor: AppTheme.appBarColor,
        elevation: 0,
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.only(top: 35.0), // üstten 12 piksel boşluk
          child: Image.asset(
            AppTheme.logoPath,
            height: 120,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const Text(
                'GYM LOGO',
                style: TextStyle(
                  color: AppTheme.primaryTextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                ),
              );
            },
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            iconSize: 32, // Tıklama alanını büyüt
            icon: Icon(
              Icons.menu,
              color: AppTheme.appBarIconColor,
              size: 32,
            ),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: _buildDrawer(context),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MenuButton(
                icon: Icons.analytics_outlined,
                text: 'Antrenman Programları',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const TrainingProgramsScreen()),
                ),
              ),
              const SizedBox(height: 30),
              MenuButton(
                icon: Icons.fitness_center,
                text: 'Egzersizler',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ExercisesScreen()),
                ),
              ),
              const SizedBox(height: 30),
              MenuButton(
                icon: Icons.info_outline,
                text: 'Faydalı Bilgiler',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const UsefulInformationScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.drawerBackgroundColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: AppTheme.backgroundColor,
            ),
            child: Text(
              'Menü',
              style: TextStyle(
                color: AppTheme.primaryTextColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
            ),
          ),
          _buildDrawerItem(
            context = context,
            icon: Icons.info,
            title: 'Hakkımızda',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AboutUsScreen()),
            ),
          ),
          _buildDrawerItem(
            context = context,
            icon: Icons.analytics_outlined,
            title: 'Antrenman Programları',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const TrainingProgramsScreen()),
            ),
          ),
          _buildDrawerItem(
            context = context,
            icon: Icons.fitness_center,
            title: 'Egzersizler',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ExercisesScreen()),
            ),
          ),
          _buildDrawerItem(
            context = context,
            icon: Icons.lightbulb_outline,
            title: 'Faydalı Bilgiler',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const UsefulInformationScreen()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: AppTheme.drawerItemTextColor,
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: AppTheme.drawerItemTextColor,
          fontSize: 16,
          fontFamily: 'Poppins',
        ),
      ),
      onTap: () {
        Navigator.of(context).pop(); // Close drawer first
        onTap(); // Then navigate
      },
    );
  }
}
