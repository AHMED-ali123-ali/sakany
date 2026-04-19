import 'package:flutter/material.dart';
import '../models/property_model.dart';
import '../models/user_data.dart';
import 'chat.dart';
import 'booking.dart';

class PropertyDetailsScreen extends StatelessWidget {
  final String title;
  final String price;
  final String location;
  final double rating;
  final List<String> features;
  final String description;
  final String imageUrl;
  final String propertyId;
  final UserData? userData;

  PropertyDetailsScreen({
    required this.title,
    required this.price,
    required this.location,
    required this.rating,
    required this.features,
    required this.description,
    required this.imageUrl,
    required this.propertyId,
    this.userData,
  });

  final Color primaryTeal = const Color(0xFF008080);
  final Color darkBlue = const Color(0xFF1A202C);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // Header مع الصورة وزر الرجوع
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            stretch: true,
            backgroundColor: primaryTeal,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.teal,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 22),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'prop_$title', // عشان يعمل Transition ناعم
                child: Image.asset(imageUrl, fit: BoxFit.cover),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // العنوان والسعر
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildPriceTag(),
                      _buildRatingBadge(),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text(title, textAlign: TextAlign.right, style: TextStyle(fontFamily: 'Cairo', fontSize: 30, fontWeight: FontWeight.bold, color: darkBlue)),
                  const SizedBox(height: 8),
                  Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                    Text(location, style: TextStyle(fontFamily: 'Cairo', color: Colors.grey[600], fontSize: 27)),
                    const SizedBox(width: 5),
                    Icon(Icons.location_on, color: primaryTeal, size: 25)
                  ]),

                  const Divider(height: 40, thickness: 1),


                  _buildQuickStats(),

                  const SizedBox(height: 30),
                  _sectionTitle("الخدمات والمميزات"),
                  const SizedBox(height: 15),
                  Wrap(
                    spacing: 10, runSpacing: 10, direction: Axis.horizontal, textDirection: TextDirection.rtl,
                    children: features.map((f) => _buildFeatureChip(f)).toList(),
                  ),

                  const SizedBox(height: 30),
                  _sectionTitle("عن السكن"),
                  const SizedBox(height: 10),
                  Text(
                    description,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.black,
                      fontFamily: 'Cairo',
                      height: 1.8,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 30),
                  _sectionTitle("الموقع على الخريطة"),
                  const SizedBox(height: 15),
                  _buildMiniMap(), // محاكاة للخريطة

                  const SizedBox(height: 30),
                  _sectionTitle("المُعلن"),
                  _buildOwnerCard(context),

                  const SizedBox(height: 120), // مساحة عشان الـ BottomSheet
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomAction(context),
    );
  }

  // Widget السعر
  Widget _buildPriceTag() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$price ج.م", style: TextStyle(fontFamily: 'Cairo', fontSize: 26, fontWeight: FontWeight.w900, color: primaryTeal)),
        const Text("شهرياً", style: TextStyle(fontFamily: 'Cairo', fontSize: 20, color: Colors.black,fontWeight: FontWeight.w900)),
      ],
    );
  }

  // Widget التقييم
  Widget _buildRatingBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: Colors.amber[50], borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          Text("$rating", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.orange)),
          const Icon(Icons.star_rounded, color: Colors.orange, size: 28),
        ],
      ),
    );
  }

  // إحصائيات سريعة (مساحة، غرف، إلخ)
  Widget _buildQuickStats() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: _statItem(Icons.bed_rounded, "غرفة نوم", "1")),
        Expanded(child: _statItem(Icons.bathtub_rounded, "حمام", "1")),
        Expanded(child: _statItem(Icons.square_foot_rounded, "المساحة", "65م")),
        Expanded(child: _statItem(Icons.layers_rounded, "الطابق", "3")),
      ],
    );
  }

  Widget _statItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.black, size: 36),
        const SizedBox(height: 5),
        Text(value, style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900, fontSize: 19, color: darkBlue)),
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize:21, fontWeight: FontWeight.bold, color: Colors.black)),
      ],
    );
  }

  Widget _sectionTitle(String title) => Text(
    title,
    style: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w900,
      fontFamily: 'Cairo',
      color: darkBlue,
    ),
  );

  Widget _buildFeatureChip(String name) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.teal.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: primaryTeal.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(name, style: TextStyle(fontFamily: 'Cairo', fontSize:19, fontWeight: FontWeight.w600, color: primaryTeal)),
          const SizedBox(width: 5),
          Icon(Icons.check_circle_outline, size: 18, color: primaryTeal),
        ],
      ),
    );
  }

  // خريطة مصغرة (Placeholder)
  Widget _buildMiniMap() {
    return Container(
      height: 190,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage('https://static-maps.yandex.ru/1.x/?lang=en_US&ll=31.2357,30.0444&z=14&l=map&size=600,300'),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Icon(Icons.location_on, color: primaryTeal, size: 40),
      ),
    );
  }

  // كارت صاحب السكن
  Widget _buildOwnerCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey[100]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.28),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // الجزء العلوي: الصورة والاسم والتقييم
          Row(
            children: [
              // أزرار التواصل السريع (اتصال)
              Container(
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.18),
                  shape: BoxShape.circle,
                  // إضافة ظل خفيف جداً لإعطاء عمق
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: IconButton(
                  onPressed: () => _showConfirmationDialog(context),
                  icon: const Icon(
                    Icons.phone_in_talk_rounded,
                    color: Colors.green,
                    size: 35,
                  ),
                ),
              ),
              const Spacer(),
              // بيانات المالك
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    "أحمد خالد",
                    style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900, fontSize: 22, color: Color(0xFF1A202C)),
                  ),
                  Row(
                    children: [
                      const Text("مُعلن موثوق", style: TextStyle(fontFamily: 'Cairo', fontSize: 20, color: Colors.green, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 4),
                      Icon(Icons.verified_user_rounded, size: 20, color: Colors.green[400]),
                    ],
                  ),
                ],
              ),
              const SizedBox(width: 15),
              Stack(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('images/img_3.png'),
                  ),
                  Positioned(
                    bottom: 2,
                    left: 2,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // تفاصيل إضافية عن المعلن
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _ownerStat("سرعة الرد", "خلال ساعة"),
                Container(width: 2, height: 50, color: Colors.black),
                _ownerStat("التقييم", "4.8/5"),
                Container(width: 2, height: 50, color: Colors.black),
                _ownerStat("عقارات تم تأجيرها", "+15"),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // زرار الدردشة (Chat Button)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) => Chat()));
              },
              icon: const Icon(Icons.chat_bubble_outline_rounded, color: Color(0xFF008080), size: 20),
              label: const Text(
                "بدء دردشة مع المعلن",
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 22, color: Color(0xFF008080)),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                  side: const BorderSide(color: Color(0xFF008080), width: 1.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

// Widget فرعي لعرض إحصائيات المالك
  Widget _ownerStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize:20, color: Color(0xFF1A202C))),
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 19, color: Colors.black)),
      ],
    );
  }

  Widget _buildBottomAction(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 30),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 15, offset: const Offset(0, -5))],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {
                PropertyModel property = PropertyModel(
                  title: title,
                  price: price,
                  location: location,
                  imageUrl: imageUrl,
                  description: description,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Booking(
                      property: property,
                      userData: userData,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryTeal,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                elevation: 5,
                shadowColor: primaryTeal.withOpacity(0.4),
              ),
              child: const Text('حجز السكن الآن', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white, fontFamily: 'Cairo')),
            ),
          ),
        ],
      ),
    );
  }

  void _showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.phone_enabled_rounded,
                    color: Colors.green,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "تواصل مع المعلن",
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2D3142),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "سيتم تحويلك الآن لإجراء مكالمة هاتفية مع صاحب الإعلان للاستفسار",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 23,
                    height: 1.5,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "ليس الآن",
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize:20),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          "اتصال",
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 20
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
