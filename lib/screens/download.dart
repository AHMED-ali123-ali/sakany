import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'search.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isIdUploaded = false;
  bool _isStudentCardUploaded = false;
  final TextEditingController _phoneController = TextEditingController();

  void _mockUpload(bool isIdCard) {
    setState(() {
      if (isIdCard) _isIdUploaded = true;
      else _isStudentCardUploaded = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isIdCard ? "تم حفظ بيانات البطاقة" : "تم حفظ بيانات الكارنيه",
          textAlign: TextAlign.center,
          style: TextStyle(fontFamily: 'Cairo', color: Colors.white,fontSize: 27),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor:Colors.black,
        margin: EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // تحديد الألوان الأساسية لسهولة التغيير
    final Color primaryTeal = Color(0xFF008080);
    final Color lightTealBackground = Color(0xFFF4F9F9);

    return Scaffold(
      backgroundColor: lightTealBackground,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 80,
            pinned: true,
            elevation: 0,
            backgroundColor: primaryTeal,
            centerTitle: true,
            title: Text(
              "اعداد ملف شخصي",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 37,
                fontFamily: 'Cairo',
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "خطوات التفعيل",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'Cairo',
                      color: primaryTeal,
                    ),
                  ),
                  Text(
                    "يرجى إرفاق المستندات المطلوبة لتفعيل حسابك",
                    textAlign: TextAlign.right,
                    style: TextStyle(fontSize: 22, color: Colors.black, fontFamily: 'Cairo',fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 30),

                  // بطاقة رفع البطاقة القومية
                  _buildProfessionalUploadCard(
                    title: "البطاقة القومية",
                    subtitle: "",
                    assetPath: 'images/img_5.png',
                    isUploaded: _isIdUploaded,
                    onTap: () => _mockUpload(true),
                    activeColor: primaryTeal,
                  ),

                  SizedBox(height: 16),

                  // بطاقة رفع الكارنيه
                  _buildProfessionalUploadCard(
                    title: "كارنيه الجامعة",
                    subtitle: "",
                    assetPath: 'images/img_4.png',
                    isUploaded: _isStudentCardUploaded,
                    onTap: () => _mockUpload(false),
                    activeColor: primaryTeal,
                  ),

                  SizedBox(height: 30),

                  _buildModernTextField(primaryTeal),

                  SizedBox(height: 40),

                  _buildGradientButton(primaryTeal),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalUploadCard({
    required String title,
    required String subtitle,
    required String assetPath,
    required bool isUploaded,
    required VoidCallback onTap,
    required Color activeColor,
  }) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isUploaded ? activeColor : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: Offset(0, 8),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Container(
                  width: 190,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Color(0xFFF0F4F8),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Opacity(
                      opacity: isUploaded ? 1.0 : 0.4,
                      child: Image.asset(assetPath, fit: BoxFit.cover),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23, fontFamily: 'Cairo', color: Colors.black87),
                ),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.black, fontSize: 19, fontFamily: 'Cairo'),
                ),
                SizedBox(height: 12),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: isUploaded
                      ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("تم الرفع بنجاح", style: TextStyle(color:Colors.red, fontWeight: FontWeight.bold, fontSize: 20, fontFamily: 'Cairo')),
                      SizedBox(width: 6),
                      Icon(Icons.check_circle, color:Colors.red, size: 50),
                    ],
                  )
                      : Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: activeColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text("إضغط للرفع", style: TextStyle(color: activeColor, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernTextField(Color primaryColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0, bottom: 8.0),
          child: Text("رقم الهاتف", style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, color: Colors.black,fontSize: 22)),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: Offset(0, 4))],
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextField(
              controller: _phoneController,
              cursorColor: primaryColor,
              keyboardType: TextInputType.phone,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 26,
              ),
              decoration: InputDecoration(
                hintText: '01XXXXXXXXX',
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 22),
                prefixIcon: Icon(Icons.phone, color: primaryColor),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGradientButton(Color primaryColor) {
    bool isReady = _isIdUploaded && _isStudentCardUploaded;

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: isReady ? [primaryColor, Color(0xFF00B2B2)] : [Colors.grey, Colors.grey[400]!],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: isReady ? [
          BoxShadow(color: primaryColor.withOpacity(0.3), blurRadius: 12, offset: Offset(0, 6))
        ] : [],
      ),
      child: ElevatedButton(
        onPressed: isReady ? () {
          if (_phoneController.text.isNotEmpty) {
            UserData userData = UserData(
              phoneNumber: _phoneController.text,
              idImagePath: 'images/img_5.png',
              studentCardImagePath: 'images/img_4.png',
            );
            Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen(userData: userData)));
          }
        } : null,
        style: ElevatedButton.styleFrom(
          backgroundColor:Color(0xFF0F766E),
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        child: Text(
          'حفظ واستمرار',
          style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
        ),
      ),
    );
  }
}
