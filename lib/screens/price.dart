import 'package:flutter/material.dart';

class Price extends StatelessWidget {
  const Price({super.key});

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
          style: TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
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
          Positioned(top: 20, right: -50, child: _blurSpot(200, primaryTeal.withOpacity(0.05))),
          Positioned(bottom: 100, left: -50, child: _blurSpot(150, accentOrange.withOpacity(0.05))),

          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF000000),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const FittedBox(
                      fit: BoxFit.scaleDown, // تم تصحيحها هنا
                      child: Text(
                        "شفافية الأسعار",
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
                    width: 140,
                    decoration: BoxDecoration(
                      color: accentOrange,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "نظام ذكي لمقارنة أسعار السكن الجامعي يساعدك على اختيار أفضل سعر مناسب لميزانيتك بدون أي رسوم خفية أو استغلال",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontFamily: 'Cairo',
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // تم استخدام Wrap بدل Row لو حصل ضيق في المساحة
                  Row(
                    children: [
                      Expanded(child: _buildModernTile("أفضل سعر", "مقارنة الأسعار", primaryTeal, Icons.price_check)),
                      const SizedBox(width: 15),
                      Expanded(child: _buildModernTile("بدون وسطاء", "أسعار حقيقية", accentOrange, Icons.person_off_rounded)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildWideTile("شفافية كاملة", "نضمن لك أسعار واضحة بدون أي رسوم إضافية أو إعلانات مضللة", Colors.blueAccent),

                  const SizedBox(height: 40),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey.withOpacity(0.1)),
                    ),
                    child: Column(
                      children: [
                        _buildStep("01", "حدد ميزانيتك المناسبة", primaryTeal),
                        _buildDivider(),
                        _buildStep("02", "قارن بين أسعار السكن", primaryTeal),
                        _buildDivider(),
                        _buildStep("03", "اختر أفضل سعر واحجز", primaryTeal),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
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
                        "لا تفوّت الفرصة الآن ",
                        style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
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
      // شيلنا الارتفاع الثابت علشان الـ Overflow
      constraints: const BoxConstraints(minHeight: 150),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // مهم جداً لمنع الـ Overflow
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown, // التصحيح هنا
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
          Icon(Icons.verified_user, color: color, size: 36),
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
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            num,
            style: TextStyle(
              color: color.withOpacity(0.6),
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 20),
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