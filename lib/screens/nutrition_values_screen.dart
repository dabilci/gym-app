import 'package:flutter/material.dart';
import '../constants/app_theme.dart';

class NutritionValuesScreen extends StatelessWidget {
  const NutritionValuesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Besin Değerleri',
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
              'Gym Yapanların Tercih Ettiği Besinler',
              style: TextStyle(
                color: AppTheme.primaryTextColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            _buildNutritionCard(
              'Tavuk Göğsü (100g)',
              '165 kcal',
              'Protein: 31g',
              'Yağ: 3.6g',
              'Karbonhidrat: 0g',
              'Sodyum: 74mg',
            ),
            _buildNutritionCard(
              'Kırmızı Et (100g)',
              '287 kcal',
              'Protein: 26.41g',
              'Yağ: 19.26g',
              'Karbonhidrat: 0g',
              'Sodyum: 384mg',
            ),
            _buildNutritionCard(
              'Kıyma (100g)',
              '276 kcal',
              'Protein: 25.35g',
              'Yağ: 18.58g',
              'Karbonhidrat: 0g',
              'Sodyum: 400mg',
            ),
            _buildNutritionCard(
              'Levrek (100g)',
              '148 kcal',
              'Protein: 22.16g',
              'Yağ: 5.82g',
              'Karbonhidrat: 0.49g',
              'Sodyum: 468mg',
            ),
            _buildNutritionCard(
              'Baldo Pirinç (Çiğ 100g)',
              '346 kcal',
              'Protein: 7g',
              'Yağ: 0.3g',
              'Karbonhidrat: 79g',
              'Fiber: 0.7g',
            ),
            _buildNutritionCard(
              'Makarna (Çiğ 100g)',
              '357 kcal',
              'Protein: 10.7g',
              'Yağ: 1.7g',
              'Karbonhidrat: 73.3g',
              'Fiber: 2.9g',
            ),
            _buildNutritionCard(
              'Yulaf (100g)',
              '389 kcal',
              'Protein: 16.9g',
              'Yağ: 6.9g',
              'Karbonhidrat: 66.3g',
              'Lif: 10.6g',
            ),
            _buildNutritionCard(
              'Süt (100ml)',
              '52 kcal',
              'Protein: 3.39g',
              'Yağ: 2.06g',
              'Karbonhidrat: 4.86g',
              'Sodyum: 42mg',
            ),
            _buildNutritionCard(
              'Tam Yağlı Yoğurt (100g)',
              '72 kcal',
              'Protein: 3g',
              'Yağ: 3.8g',
              'Karbonhidrat: 6g',
              'Sodyum: 100mg',
            ),
            _buildNutritionCard(
              'Muz (1 Orta Boy)',
              '105 kcal',
              'Protein: 1.29g',
              'Yağ: 0.39g',
              'Karbonhidrat: 26.95g',
              'Potasyum: 422mg',
            ),
            _buildNutritionCard(
              'Yumurta (1 adet)',
              '70 kcal',
              'Protein: 6.3g',
              'Yağ: 5g',
              'Karbonhidrat: 0.6g',
              'Kolesterol: 186mg',
            ),
            _buildNutritionCard(
              'Somon (100g)',
              '208 kcal',
              'Protein: 25g',
              'Yağ: 12g',
              'Karbonhidrat: 0g',
              'Omega-3: 2.3g',
            ),
            _buildNutritionCard(
              'Badem (10tane)',
              '70 kcal',
              'Protein: 1.82g',
              'Yağ: 4.27g',
              'Karbonhidrat: 1.68g',
              'Potasyum: 9mg',
            ),
            _buildNutritionCard(
              'Fındık (10tane)',
              '88 kcal',
              'Protein: 2.09g',
              'Yağ: 8.5g',
              'Karbonhidrat: 2.34g',
              'Potasyum: 95mg',
            ),
            _buildNutritionCard(
              'Süzme Peynir (100g)',
              '98 kcal',
              'Protein: 11.1g',
              'Yağ: 4.3g',
              'Karbonhidrat: 3.4g',
              'Kalsiyum: 83mg',
            ),
            _buildNutritionCard(
              'Tatlı Patates (100g)',
              '86 kcal',
              'Protein: 1.6g',
              'Yağ: 0.1g',
              'Karbonhidrat: 20g',
              'Lif: 3g',
            ),
            _buildNutritionCard(
              'Brokoli (100g)',
              '34 kcal',
              'Protein: 2.8g',
              'Yağ: 0.4g',
              'Karbonhidrat: 7g',
              'Lif: 2.6g',
            ),
            _buildNutritionCard(
              'Beyaz Ekmek (Orta kalınlıkta bir dilim)',
              '71 kcal',
              'Protein: 3.2g',
              'Yağ: 0.64g',
              'Karbonhidrat: 13.17g',
              'Lif: 2.76g',
            ),
            _buildNutritionCard(
              'Bal (1 Yemek Kaşığı)',
              '64 kcal',
              'Protein: 0.06g',
              'Yağ: 0g',
              'Karbonhidrat: 17.3g',
              'Şeker: 17.25g',
            ),
            _buildNutritionCard(
              'Pekmez (1 Yemek Kaşığı)',
              '58 kcal',
              'Protein: 0g',
              'Yağ: 0.02g',
              'Karbonhidrat: 14.95g',
              'Şeker: 11.1g',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionCard(String title, String calories, String protein,
      String fat, String carbs, String extra) {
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildNutritionRow('Kalori', calories),
                _buildNutritionRow('Protein', protein),
                _buildNutritionRow('Yağ', fat),
                _buildNutritionRow('Karbonhidrat', carbs),
                _buildNutritionRow('Ekstra', extra),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.primaryTextColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontFamily: 'Poppins',
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.buttonColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}
