import 'package:flutter/material.dart';
import '../constants/app_theme.dart';

class GymGuideScreen extends StatelessWidget {
  const GymGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        title: const Text(
          'Gym Rehberi',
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
              'Gym Rehberi',
              style: TextStyle(
                color: AppTheme.primaryTextColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            _buildBlogCard(
              'Başlangıç Seviyesi İçin Antrenman Rehberi',
              'Gym\'e yeni başlayanlar için temel kurallar ve öneriler. İlk olarak, vücudunuzu tanıyın ve gerçekçi hedefler belirleyin. Haftada 3-4 gün antrenman yaparak başlayın ve yavaş yavaş yoğunluğu artırın. Temel egzersizlere odaklanın: squat, deadlift, bench press ve pull-up gibi compound hareketler. Her antrenman öncesi mutlaka ısınma yapın ve formunuza dikkat edin. Ağırlık kaldırırken acele etmeyin, doğru teknik her zaman ağırlıktan önce gelir.',
            ),
            _buildBlogCard(
              'Fitness ve Faydaları',
              'Düzenli bir hayat: Fitness ile ilgilenmek uykumuzu, takvimimizi düzenler.\n\n'
                  'Özgüven: Kas kütlemizin artması, yağlarımızın kaybolması, kıyafetlerin yakışması ve sporun sağladığı hormonlar bizim özgüvenimizi artırır.\n\n'
                  'Kas kütlesi: Enerjimizi artıran, metabolizmamızı hızlandıran en önemli faktör kaslarımızın yoğunluğudur. Kas kütlemizin artması bizi daha sağlıklı kılar.\n\n'
                  'Kemiklerimizin güçlenmesi: Fitness ve egzersiz, kaslarımızı zorlayarak geliştirdiği gibi kemiklerimizi de geliştirir. Bu yüzden özellikle ilerleyen yaşlarda buna çok ihtiyacımız olacak, gençken yapılan spor ilerleyen yaşlarda bile bize faydalı olacak.\n\n'
                  'Kalp sağlığı: Fitness seviyemizin artması, kalbimizi daha güçlü yapar. Kalp problemleri ölümlerin başlıca sebeplerinden biridir ve uzmanlar bunun için spor alışkanlığı kazanmamızı önerir.\n\n'
                  'Güç ve enerji: Fitness ile ilgilenmemiz bizi daha güçlü yapar ve gündelik işlerimizde daha az yoruluruz. Eğer sürekli yorgun ve halsiz hissediyorsak, üzerimizdeki ölü toprağı atmamız için düzenli spor yapmalıyız.\n\n'
                  'İyi görünüm: Ağırlık çalışmak özellikle vücudumuzun iyi görünmesi, kas dokumuzun artması ve hatların belirginleşmesi için esastır. Yalnızca bu sebep için bile birçok insan spora gitmektedir.\n\n'
                  'Postür ve esneklik: Fitness ile ilgilenmek vücut duruşumuzu düzeltir, daha mobil ve esnek oluruz.\n\n'
                  'Hız: Fitness seviyemizin artması bizi daha hızlı yapar, ilgilendiğimiz diğer spor branşlarında bizi daha iyi yapar.\n',
            ),
            _buildBlogCard(
              'Isınma ve Soğumanı Atlama!',
              'Antrenman öncesi ısınma ve sonrası soğuma hayati önem taşır. Bu adımlar, sakatlanma riskini azaltır ve kaslarının daha hızlı toparlanmasına yardımcı olur.\n\n'
                  'Isınma (5-10 Dakika): Hafif kardiyo (koşu bandı, eliptik bisiklet) ve dinamik esneme hareketleri (kol çevirme, bacak sallama) ile kaslarını antrenmana hazırla.\n\n'
                  'Soğuma (5-10 Dakika): Antrenman sonrası statik esneme hareketleri (kası gerdirip o pozisyonda kalma) yaparak kaslarının rahatlamasını ve esnekliğini artırmasını sağla.',
            ),
            _buildBlogCard(
              'Form önemli , kaldırdığın ağırlık değil!',
              'Spor salonunda kendini kanıtlama dürtüsüyle ağır kiloların altına girmek yerine, doğru formda çalıştığından emin ol. Yanlış formda yapılan bir hareket hem sakatlanmana neden olabilir hem de kaslarını doğru şekilde çalıştırmaz.\n\n'
                  'Eğitmen Desteği: Yeni bir hareketi öğrenirken veya emin olmadığında bir spor salonu eğitmeninden yardım istemekten çekinme. Onlar sana doğru tekniği gösterecektir.\n\n'
                  'Video Kaydı: Kendi antrenmanını kısa videolarla kaydetmek ve sonradan izlemek, form hatalarını fark etmene yardımcı olabilir.\n\n'
                  'Ayna Kullanımı: Aynadan kendini izleyerek hareketleri doğru yapıp yapmadığını kontrol et.',
            ),
            _buildBlogCard(
              'Kendini başkalarıyla kıyaslama!',
              'Spor salonu, sosyal medya gönderileri veya arkadaşlarının ilerlemesi seni demoralize etmesin. Herkesin vücut tipi, hedefleri ve genetiği farklıdır. Senin yolculuğun sana özel.\n\n'
                  'Kendi İlerlemeni Kutla: Başkalarının ne yaptığına odaklanmak yerine, kendi küçük başarılarını kutla. Dün yapamadığın bir tekrarı bugün yapabildin mi? Harika! Bu, kutlanmaya değer.\n\n'
                  'İlham Al, Kopya Çekme: Başkalarından ilham alabilirsin, ancak onların programlarını veya alışkanlıklarını birebir kopyalamak yerine, kendine ve hedeflerine uygun olanı bulmaya çalış.',
            ),
            _buildBlogCard(
              'Beslenme ve Kas Gelişimi',
              'Kas gelişimi için beslenme, antrenman kadar önemlidir. Günlük protein ihtiyacınız vücut ağırlığınızın 1.6-2.2 gramı kadardır. Karbonhidratlar antrenman öncesi enerji kaynağınızdır. Yağlar hormon üretimi için gereklidir. Antrenman öncesi 2-3 saat önce yemek yiyin. Antrenman sonrası 30 dakika içinde protein ve karbonhidrat alın. Su tüketimine dikkat edin, günde en az 2-3 litre su için. Supplement kullanımı konusunda dikkatli olun ve önce temel beslenmenizi düzeltin.',
            ),
            _buildBlogCard(
              'Antrenman Sıklığı ve Dinlenme',
              'Kas gelişimi için dinlenme antrenman kadar önemlidir. Her kas grubu için haftada 2-3 kez antrenman yapın. Kaslarınızın tamamen iyileşmesi için 48-72 saat dinlenme verin. Uyku kalitesi kas gelişimini doğrudan etkiler, günde 7-9 saat uyuyun. Overtraining\'den kaçının, vücudunuzun sinyallerini dinleyin. Antrenman yoğunluğunu kademeli olarak artırın. Haftada en az 1 gün tam dinlenme günü yapın. Stretching ve foam rolling ile kaslarınızı rahatlatın.',
            ),
            _buildBlogCard(
              'Kardiyo ve Yağ Yakımı',
              'Kardiyo egzersizleri kalp sağlığı ve yağ yakımı için önemlidir. Haftada 3-5 kez 20-45 dakika kardiyo yapın. HIIT (Yüksek Yoğunluklu Interval Antrenman) yağ yakımı için etkilidir. Kardiyo seanslarınızı ağırlık antrenmanından sonra yapın. Yürüyüş, koşu, bisiklet ve yüzme gibi farklı kardiyo türlerini deneyin. Kardiyo sırasında kalp atış hızınızı takip edin. Yağ yakımı için aç karnına kardiyo yapmak tartışmalıdır, kendi vücudunuzu dinleyin.',
            ),
            _buildBlogCard(
              'Supplement Rehberi',
              'Supplementler beslenmenizi destekler, ancak temel beslenmenin yerini tutmaz. Whey protein kas gelişimi için en popüler supplementtir. Creatine güç artışı ve kas gelişimi için etkilidir. BCAA\'lar kas yıkımını önlemeye yardımcı olur. Multivitamin genel sağlık için faydalıdır. Omega-3 kalp sağlığı ve iltihap azaltma için önemlidir. Supplement kullanmadan önce doktorunuza danışın. Kaliteli markaları tercih edin ve dozajlara dikkat edin.',
            ),
            _buildBlogCard(
              'Mental Hazırlık',
              'Spor salonunda başarı sadece fiziksel güçle ilgili değildir; zihinsel dayanıklılık da çok önemlidir.\n\n'
                  'Pozitif Düşün: "Yapamam" yerine "Deneyeceğim" veya "Öğreneceğim" de. Olumlu bir zihniyet, zorlu anların üstesinden gelmene yardımcı olur.\n\n'
                  'Müzik Gücü: Doğru müzik, antrenman sırasında motivasyonunu artırabilir ve odaklanmanı sağlayabilir. Kendi antrenman çalma listeni oluştur.\n\n'
                  'Tutarlılık Anahtardır: Bazen motivasyonun düşük olabilir. Önemli olan o günlerde bile spor salonuna gitme alışkanlığını sürdürmektir. Küçük adımlarla bile olsa devam etmek, büyük fark yaratır.',
            ),
            _buildBlogCard(
              'Motivasyon ve Hedef Belirleme',
              'Gym yolculuğunuzda motivasyonu korumak için gerçekçi hedefler belirleyin. Kısa, orta ve uzun vadeli hedefler koyun. İlerlemenizi fotoğraf ve ölçümlerle takip edin. Antrenman günlüğü tutun. Kendinizi başkalarıyla karşılaştırmayın, kendi yolculuğunuza odaklanın. Zor günlerde bile antrenman yapın, kısa bile olsa. Başarılarınızı kutlayın ve kendinizi ödüllendirin. Gym topluluğuna katılın ve deneyimlerinizi paylaşın.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBlogCard(String title, String content) {
    return Card(
      color: Colors.grey[900],
      elevation: 5,
      margin: const EdgeInsets.only(bottom: 20),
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
            child: Text(
              content,
              style: const TextStyle(
                color: AppTheme.primaryTextColor,
                fontSize: 14,
                height: 1.6,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}
