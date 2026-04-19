import 'package:flutter/material.dart';

import '../models/property_model.dart';
import '../models/user_data.dart';


class Booking extends StatelessWidget {
  final PropertyModel? property;
  final UserData? userData;

  const Booking({super.key, this.property, this.userData});

  @override
  Widget build(BuildContext context) {
    final Color primaryTeal = const Color(0xFF008080);
    final Color darkBlue = const Color(0xFF1A202C);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB),
      appBar: AppBar(
        backgroundColor: primaryTeal,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'تفاصيل الحجز',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 29, color: Colors.white),
        ),
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.teal,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (property != null) ...[
              _sectionTitle("تفاصيل السكن المختار"),
              const SizedBox(height: 15),
              _buildPropertyCard(property!, primaryTeal, darkBlue),
              const SizedBox(height: 30),
            ],
            if (userData != null) ...[
              _sectionTitle("بيانات الطالب"),
              const SizedBox(height: 15),
              _buildUserDetailCard(userData!, primaryTeal),
              const SizedBox(height: 20),
              _sectionTitle("المستندات المرفقة"),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: _buildDocumentView("صورة الكارنيه", userData!.studentCardImagePath)),
                  const SizedBox(width: 15),
                  Expanded(child: _buildDocumentView("صورة البطاقة", userData!.idImagePath)),
                ],
              ),
            ],
            const SizedBox(height: 40),
            _buildConfirmButton(primaryTeal),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontFamily: 'Cairo',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1A202C),
      ),
    );
  }

  Widget _buildPropertyCard(PropertyModel property, Color primaryTeal, Color darkBlue) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
              property.imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  property.title,
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 20, fontWeight: FontWeight.bold, color: darkBlue),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(property.location, style: const TextStyle(fontFamily: 'Cairo', fontSize: 20, color: Colors.black)),
                    const SizedBox(width: 7),
                    Icon(Icons.location_on, color: primaryTeal, size:22),
                  ],
                ),
                const Divider(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${property.price} ج.م / شهرياً",
                      style: TextStyle(fontFamily: 'Cairo', fontSize: 22, fontWeight: FontWeight.bold, color: primaryTeal),
                    ),
                    const Text("السعر المتفق عليه", style: TextStyle(fontFamily: 'Cairo', fontSize: 20, color: Colors.black,fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserDetailCard(UserData userData, Color primaryTeal) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text("رقم الهاتف للتواصل", style: TextStyle(fontFamily: 'Cairo', fontSize: 23, color: Colors.black)),
              Text(
                userData.phoneNumber,
                style: const TextStyle(fontFamily: 'Cairo', fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ],
          ),
          const SizedBox(width: 15),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: primaryTeal.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(Icons.phone_android_rounded, color: primaryTeal, size: 27),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentView(String title, String imagePath) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontFamily: 'Cairo', fontSize: 19, color: Colors.black87, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Container(
          height: 170,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade300),
            image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmButton(Color primaryTeal) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: () {
          // يمكن إضافة منطق تأكيد الحجز النهائي هنا
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryTeal,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 5,
        ),
        child: const Text(
          "بيانات المتقدم للحجز",
          style: TextStyle(fontFamily: 'Cairo', fontSize: 27, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
