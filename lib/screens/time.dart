import 'package:flutter/material.dart';

class Time extends StatelessWidget {
  const Time({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryTeal = Color(0xFF0F766E);
    const Color accentOrange = Color(0xFFF59E0B);
    const Color bgWhite = Color(0xFFFFFFFF);

    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        backgroundColor: primaryTeal,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'سكني',
          style: TextStyle(
            fontSize: 32,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back_ios_new, color: primaryTeal, size: 20),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          // خلفية جمالية خفيفة
          Positioned(top: 20, right: -50, child: _blurSpot(200, primaryTeal.withOpacity(0.05))),
          Positioned(bottom: 100, left: -50, child: _blurSpot(150, accentOrange.withOpacity(0.05))),

          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // عنوان الصفحة
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF000000),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        "وفر وقتك مجهودك",
                        style: TextStyle(
                          fontSize: 30,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    height: 6,
                    width: 120,
                    decoration: BoxDecoration(
                      color: accentOrange,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    "وقتك ثمين، لذا صممنا لك أسرع تجربة حجز سكن في مصر لتتفرغ لدراستك ومستقبلك بدلاً من البحث التقليدي المرهق",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontFamily: 'Cairo',
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // مميزات السرعة وتوفير الوقت
                  Row(
                    children: [
                      Expanded(child: _buildModernTile("حجز فوري", "في أقل من دقيقتين", primaryTeal, Icons.timer_outlined)),
                      const SizedBox(width: 15),
                      Expanded(child: _buildModernTile("معاينة أونلاين", "  %صور واقعية 100", accentOrange, Icons.visibility_outlined)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildWideTile("وداعاً للفف والتدوير", "نحن نجمع لك كل خيارات السكن في تطبيق واحد بدلاً من السير لمسافات طويلة", Colors.blueAccent),

                  const SizedBox(height: 40),

                  // كيف توفر وقتك؟
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey.withOpacity(0.1)),
                    ),
                    child: Column(
                      children: [
                        _buildStep("01", "ابحث عن كليتك بضغطة زر", primaryTeal),
                        _buildDivider(),
                        _buildStep("02", "شاهد تفاصيل السكن فوراً", primaryTeal),
                        _buildDivider(),
                        _buildStep("03", "تواصل مباشرة مع المالك", primaryTeal),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // زر الانطلاق
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryTeal,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        elevation: 5,
                        shadowColor: primaryTeal.withOpacity(0.3),
                      ),
                      child: const Text(
                        "ابدأ الآن",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _blurSpot(double size, Color color) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }

  Widget _buildModernTile(String title, String desc, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      constraints: const BoxConstraints(minHeight: 150),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 36),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(title, style: const TextStyle(color: Color(0xFF1E293B), fontSize: 23, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
          ),
          const SizedBox(height: 4),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.black, fontSize: 20, fontFamily: 'Cairo'),
          ),
        ],
      ),
    );
  }

  Widget _buildWideTile(String title, String desc, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Icon(Icons.flash_on_rounded, color: color, size: 36),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(color: Color(0xFF1E293B), fontSize: 23, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
          const SizedBox(height: 5),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.black, fontSize: 20, fontFamily: 'Cairo'),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(String num, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(num, style: TextStyle(color: color.withOpacity(0.6), fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF1E293B),
                fontSize: 23,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(height: 1, width: double.infinity, margin: const EdgeInsets.symmetric(vertical: 10), color: Colors.black.withOpacity(0.05));
  }
}