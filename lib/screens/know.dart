import 'package:flutter/material.dart';
import 'dart:ui';

class Know extends StatelessWidget {
  const Know({super.key});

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
          style: TextStyle(fontSize: 32,color: Colors.white,fontWeight: FontWeight.bold),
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
              child: const Icon(Icons.arrow_back_ios_new, color: primaryTeal, size: 23),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          // لمسات لونية خفيفة جداً في الخلفية لكسر جمود الأبيض
          Positioned(top: 20, right: -50, child: _blurSpot(200, primaryTeal.withOpacity(0.05))),
          Positioned(bottom: 100, left: -50, child: _blurSpot(150, accentOrange.withOpacity(0.05))),

          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF000000),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "ابحث بذكاء",
                            textAlign: TextAlign.center,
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
                        "نظام بحث ثوري يعتمد على خوارزميات ذكية لضمان وصولك لأفضل سكن جامعي في ثوانٍ",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontFamily: 'Cairo',
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 40),

                      // شبكة المميزات (ألوان فاتحة وخلفيات ناعمة)
                      Row(
                        children: [
                          Expanded(child: _buildModernTile("أقرب مسافة", "ربط ذكي لموقع كليتك", primaryTeal, Icons.gps_fixed)),
                          const SizedBox(width: 17),
                          Expanded(child: _buildModernTile("أقل سعر", "تحليل فوري للأسعار", accentOrange, Icons.bolt)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildWideTile("تحقق أمني", "فحص يدوي لكل وحدة سكنية.", Colors.blueAccent),
                      const SizedBox(height: 40),
                      Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey.withOpacity(0.1)),
                        ),
                        child: Column(
                          children: [
                            _buildStep("01", "حدد كليتك وميزانيتك", primaryTeal),
                            _buildDivider(),
                            _buildStep("02", "قارن بين أفضل العروض", primaryTeal),
                            _buildDivider(),
                            _buildStep("03", "احجز بضغطة زر واحدة", primaryTeal),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),

                      // زر الانطلاق
                      SizedBox(
                        width: double.infinity,
                        height: 57,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryTeal,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            elevation: 5,
                            shadowColor: primaryTeal.withOpacity(0.3),
                          ),
                          child: const Text(
                            "ابدأ التجربة",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _blurSpot(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }

  Widget _buildModernTile(String title, String desc, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 160,
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 38),
          const SizedBox(height: 15),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF1E293B), fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
          Text(desc, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black45, fontSize: 18, fontFamily: 'Cairo')),
        ],
      ),
    );
  }

  Widget _buildWideTile(String title, String desc, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.verified_user, color: color, size: 40),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 23,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
          const SizedBox(height: 6),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(String num, String text, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          num,
          style: TextStyle(
            color: color.withOpacity(0.7),
            fontSize: 29,
            fontWeight: FontWeight.bold,
          ),
        ),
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
    );
  }
  Widget _buildDivider() {
    return Container(height: 1, width: double.infinity, margin: const EdgeInsets.symmetric(vertical: 15), color: Colors.black.withOpacity(0.09));
  }
}