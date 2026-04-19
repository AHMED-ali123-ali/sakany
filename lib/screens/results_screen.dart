import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'property_details_screen.dart';

class ResultsScreen extends StatefulWidget {
  final String? selectedUniversity;
  final String? selectedFaculty;
  final double? maxBudget;
  final UserData? userData;

  ResultsScreen({this.selectedUniversity, this.selectedFaculty, this.maxBudget, this.userData});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  bool isDescending = false;
  final Color primaryTeal = const Color(0xFF008080);
  final Color darkBlue = const Color(0xFF1A202C);
  final Color bgGray = const Color(0xFFF8FAFB);

  final List<Map<String, dynamic>> allProperties = [
    {
      'id': '1',
      'title': 'استوديو VIP - بين السرايات',
      'price': '3,500',
      'rating': 4.9,
      'distance': '0.1 كم',
      'time': '2 دقيقة',
      'image': 'images/img_6.png',
      'isTrusted': true,
      'location': 'بين السرايات - أمام باب تجارة',
      'uniTag': 'Cairo University',
      'features': ['تكييف', 'وايفاي سريع', 'مكتب'],
      'description': 'أقرب سكن ممكن لجامعة القاهرة، تشطيب فندقي وهدوء تام للمذاكرة'
    },
    {
      'id': '2',
      'title': 'غرفة فردية اقتصادية',
      'price': '1,800',
      'rating': 4.2,
      'distance': '0.3 كم',
      'time': '5 دقائق',
      'image': 'images/img_7.png',
      'isTrusted': false,
      'location': 'بين السرايات - خلف المكتبة',
      'uniTag': 'Cairo University',
      'features': ['سخان غاز', 'سرير مريح'],
      'description': 'غرفة في شقة طلابية هادئة، تتميز بالسعر المناسب والقرب الشديد'
    },
    {
      'id': '3',
      'title': 'شقة- الدقي الرئيسي',
      'price': '2,800',
      'rating': 4.7,
      'distance': '0.8 كم',
      'time': '10 دقائق',
      'image': 'images/img_8.png',
      'isTrusted': true,
      'location': 'الدقي - بجوار محطة المترو',
      'uniTag': 'Cairo University',
      'features': ['أمن 24 ساعة', 'تكييف'],
      'description': 'سكن طالبات آمن جداً في قلب الدقي، قريب من المواصلات والجامعة'
    },
    {
      'id': '4',
      'title': 'غرفة ماستر - شارع التحرير',
      'price': '3,000',
      'rating': 4.6,
      'distance': '0.6 كم',
      'time': '8 دقائق',
      'image': 'images/img_9.png',
      'isTrusted': true,
      'location': 'الدقي - ميدان الجلاء',
      'uniTag': 'Cairo University',
      'features': ['حمام خاص', 'تكييف', 'بلكونة'],
      'description': 'غرفة واسعة جداً بحمام خاص في شقة راقية، مثالية للخصوصية'
    },
    {
      'id': '5',
      'title': 'سرير في غرفة ثلاثية',
      'price': '1,100',
      'rating': 3.8,
      'distance': '1.2 كم',
      'time': '15 دقيقة',
      'image': 'images/img_10.png',
      'isTrusted': false,
      'location': 'الجيزة - شارع الجامعة',
      'uniTag': 'Cairo University',
      'features': ['وايفاي', 'غسالة'],
      'description': 'خيار اقتصادي جداً للطلاب، شقة نظيفة وموقع حيوي'
    },

    // --- جامعة عين شمس (Ain Shams University) ---
    {
      'id': '6',
      'title': 'سكن طالبات - العباسية',
      'price': '2,200',
      'rating': 4.5,
      'distance': '0.4 كم',
      'time': '6 دقائق',
      'image': 'images/img_11.png',
      'isTrusted': true,
      'location': 'العباسية - بجوار كلية طب',
      'uniTag': 'Ain Shams University',
      'features': ['أمن', 'مطبخ كامل'],
      'description': 'سكن هادئ ونظيف جداً مخصص للطالبات فقط، قريب من المترو'
    },
    {
      'id': '7',
      'title': 'شقة شباب - روكسي',
      'price': '4,500',
      'rating': 4.8,
      'distance': '0.9 كم',
      'time': '12 دقيقة',
      'image': 'images/img_13.png',
      'isTrusted': true,
      'location': 'مصر الجديدة - روكسي',
      'uniTag': 'Ain Shams University',
      'features': ['تكييف', 'أثاث مودرن', 'جيم قريب'],
      'description': 'شقة فاخرة في موقع راقي، مثالية لمن يبحث عن الرفاهية'
    },
    {
      'id': '8',
      'title': 'غرفة فردية - منشية الصدر',
      'price': '1,500',
      'rating': 4.0,
      'distance': '0.2 كم',
      'time': '3 دقائق',
      'image': 'images/img_14.png',
      'isTrusted': false,
      'location': 'العباسية - شارع السرجاني',
      'uniTag': 'Ain Shams University',
      'features': ['قريب جداً', 'سخان'],
      'description': 'غرفة بسيطة ومريحة بجوار سور الجامعة مباشرة'
    },

    // --- الجامعة الأمريكية (AUC) ---
    {
      'id': '9',
      'title': 'استوديو فاخر - التجمع الخامس',
      'price': '5,500',
      'rating': 4.9,
      'distance': '1.5 كم',
      'time': '5 دقائق بالسيارة',
      'image': 'images/img_15.png',
      'isTrusted': true,
      'location': 'التجمع - بجوار AUC',
      'uniTag': 'The American University in Cairo (AUC)',
      'features': ['باركينج', 'تكييف مركزي', 'حمام سباحة'],
      'description': 'استوديو فندقي مجهز بالكامل في كمبوند هادئ'
    },
    {
      'id': '10',
      'title': 'غرفة مشتركة - سكن الـ 90',
      'price': '3,200',
      'rating': 4.3,
      'distance': '2.0 كم',
      'time': '10 دقائق',
      'image': 'images/img_16.png',
      'isTrusted': true,
      'location': 'شارع التسعين الشمالي',
      'uniTag': 'The American University in Cairo (AUC)',
      'features': ['وايفاي', 'مطبخ كامل'],
      'description': 'شقة مشتركة للطلاب في موقع ممتاز قريب من الخدمات'
    },

    // --- المعهد العالي للتكنولوجيا (HTI) ---
    {
      'id': '11',
      'title': 'غرفة مهندسين - العاشر',
      'price': '1,600',
      'rating': 4.4,
      'distance': '0.5 كم',
      'time': '7 دقائق',
      'image': 'images/img_17.png',
      'isTrusted': true,
      'location': 'العاشر من رمضان - المجاورة 30',
      'uniTag': 'Higher Technological Institute (10th of Ramadan)',
      'features': ['هدوء تام', 'فرش جديد'],
      'description': 'غرفة مثالية للمذاكرة، قريبة من المعهد والمنطقة الصناعية'
    },
    {
      'id': '12',
      'title': 'شقة مشتركة - المجاورة 33',
      'price': '1,200',
      'rating': 4.1,
      'distance': '1.0 كم',
      'time': '12 دقيقة',
      'image': 'images/img_18.png',
      'isTrusted': false,
      'location': 'العاشر من رمضان',
      'uniTag': 'Higher Technological Institute (10th of Ramadan)',
      'features': ['سعر اقتصادي', 'تلفزيون'],
      'description': 'سكن طلابي مريح في العاشر من رمضان بسعر مناسب'
    },

    // --- جامعة الإسكندرية (Alexandria University) ---
    {
      'id': '13',
      'title': 'استوديو',
      'price': '4,000',
      'rating': 4.8,
      'distance': '0.8 كم',
      'time': '10 دقائق',
      'image': 'images/img_19.png',
      'isTrusted': true,
      'location': 'الإسكندرية - كامب شيزار',
      'uniTag': 'Alexandria University',
      'features': ['فيو بحر', 'تكييف', 'بلكونة'],
      'description': 'استمتع بهواء البحر أثناء المذاكرة في أرقى مناطق الإسكندرية'
    },
    {
      'id': '14',
      'title': 'غرفة فردية',
      'price': '2,000',
      'rating': 4.6,
      'distance': '0.2 كم',
      'time': '3 دقائق',
      'image': 'images/img_20.png',
      'isTrusted': true,
      'location': 'الإسكندرية - الأزاريطة',
      'uniTag': 'Alexandria University',
      'features': ['قريب جداً', 'أثاث قديم'],
      'description': 'خيار كلاسيكي ومريح بجوار المجمع النظري مباشرة'
    },

    // --- عناصر إضافية لمختلف الميزانيات ---
    {
      'id': '15',
      'title': 'غرفة في فيلا - مدينتي',
      'price': '6,000',
      'rating': 5.0,
      'distance': '5.0 كم',
      'time': '15 دقيقة باس',
      'image': 'images/img_21.png',
      'isTrusted': true,
      'location': 'مدينتي - مجموعة 120',
      'uniTag': 'The American University in Cairo (AUC)',
      'features': ['حديقة', 'أمن فائق', 'هدوء'],
      'description': 'سكن راقي جداً بعيداً عن صخب المدينة'
    },
    {
      'id': '16',
      'title': 'غرفة مشتركة اقتصادية',
      'price': '850',
      'rating': 3.5,
      'distance': '2.5 كم',
      'time': '20 دقيقة',
      'image': 'images/img_23.png',
      'isTrusted': false,
      'location': 'فيصل - محطة الطوابق',
      'uniTag': 'Cairo University',
      'features': ['سعر لقطة', 'مواصلات متوفرة'],
      'description': 'أقل سعر متاح، مناسب جداً للميزانيات المحدودة'
    },
    {
      'id': '17',
      'title': 'شقة دور كامل - العجوزة',
      'price': '5,800',
      'rating': 4.7,
      'distance': '1.5 كم',
      'time': '15 دقيقة',
      'image': 'images/img_22.png',
      'isTrusted': true,
      'location': 'العجوزة - خلف مسرح البالون',
      'uniTag': 'Cairo University',
      'features': ['واسعة جداً', 'تكييف', 'أسانسير'],
      'description': 'شقة كبيرة تصلح لمجموعة أصدقاء (4-5 أفراد)'
    },
    {
      'id': '18',
      'title': 'غرفة هادئة - الدقي',
      'price': '2,100',
      'rating': 4.4,
      'distance': '0.5 كم',
      'time': '7 دقائق',
      'image': 'images/img_22.png',
      'isTrusted': false,
      'location': 'الدقي - شارع مصدق',
      'uniTag': 'Cairo University',
      'features': ['مكتب دراسة', 'وايفاي'],
      'description': 'غرفة نظيفة في منطقة حيوية بالقرب من كليات الهندسة والطب'
    },
    {
      'id': '19',
      'title': 'غرفة في سكن خيري',
      'price': '500',
      'rating': 3.2,
      'distance': '3.0 كم',
      'time': '25 دقيقة',
      'image': 'images/img_22.png',
      'isTrusted': true,
      'location': 'الجيزة - المنيب',
      'uniTag': 'Cairo University',
      'features': ['أساسي فقط'],
      'description': 'سكن للطلاب المغتربين ذوي الحالات الخاصة'
    },
    {
      'id': '20',
      'title': 'بنتهاوس - هليوبوليس',
      'price': '4,200',
      'rating': 4.8,
      'distance': '1.2 كم',
      'time': '15 دقيقة',
      'image': 'images/img_22.png',
      'isTrusted': true,
      'location': 'مصر الجديدة - الميريلاند',
      'uniTag': 'Ain Shams University',
      'features': ['روف واسع', 'باربكيو'],
      'description': 'سكن فريد من نوعه مع إطلالة رائعة ومساحة خارجية'
    },
  ];

  @override
  Widget build(BuildContext context) {
    // 1. عملية الفلترة
    List<Map<String, dynamic>> filteredList = allProperties.where((prop) {
      double propertyPrice = double.parse(prop['price'].replaceAll(',', ''));
      bool matchUni = widget.selectedUniversity == null || prop['uniTag'] == widget.selectedUniversity;
      bool matchPrice = widget.maxBudget == null || propertyPrice <= widget.maxBudget!;
      return matchUni && matchPrice;
    }).toList();

    // 2. عملية الترتيب
    filteredList.sort((a, b) {
      double priceA = double.parse(a['price'].replaceAll(',', ''));
      double priceB = double.parse(b['price'].replaceAll(',', ''));
      return isDescending ? priceB.compareTo(priceA) : priceA.compareTo(priceB);
    });

    return Scaffold(
      backgroundColor: bgGray,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'نتائج البحث',
          style: TextStyle(color:Colors.white, fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 33),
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
        actions: [
          IconButton(
            icon: Icon(isDescending ? Icons.arrow_downward : Icons.arrow_upward, color:Colors.white,size:33),
            onPressed: () => setState(() => isDescending = !isDescending),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildInfoBar(filteredList.length),
          Expanded(
            child: filteredList.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) => _buildUltraModernCard(filteredList[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBar(int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      margin: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'أفضل الخيارات المتاحة',
            style: TextStyle(color: Colors.black, fontFamily: 'Cairo', fontSize:20,fontWeight: FontWeight.bold),
          ),
          Text(
            'تم العثور على $count عقار',
            style: TextStyle(color:Colors.red, fontWeight: FontWeight.bold, fontFamily: 'Cairo', fontSize:20),
          ),
        ],
      ),
    );
  }

  Widget _buildUltraModernCard(Map<String, dynamic> property) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(25),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PropertyDetailsScreen(
                  propertyId: property['id'],
                  title: property['title'],
                  price: property['price'],
                  location: property['location'],
                  rating: property['rating'],
                  features: List<String>.from(property['features']),
                  description: property['description'],
                  imageUrl: property['image'],
                  userData: widget.userData,
                ),
              ),
            );
          },
          child: Column(
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                    child: Image.asset(
                      property['image'],
                      height: 240,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 15,
                    left: 15,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: primaryTeal,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${property['price']} ج.م',
                        style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                      ),
                    ),
                  ),
                  if (property['isTrusted'])
                    Positioned(
                      top: 20,
                      right: 15,
                      child: _buildBadge('موثوق', Icons.verified, Colors.blue),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildRatingBadge(property['rating']),
                        Expanded(
                          child: Text(
                            property['title'],
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: darkBlue,
                              fontSize: 27,
                              fontWeight: FontWeight.w900,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      property['location'],
                      textAlign: TextAlign.right,
                      style: const TextStyle(color: Colors.black, fontSize: 20, fontFamily: 'Cairo'),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: (property['features'] as List).map((f) => _buildQuickChip(f)).toList(),
                    ),
                    const Divider(height: 30),
                    Row(
                      children: [
                        _buildStat(property['time'], Icons.access_time),
                        const SizedBox(width: 15),
                        _buildStat(property['distance'], Icons.directions_walk),
                        const Spacer(),
                        Icon(Icons.arrow_forward_ios_rounded, size: 27, color: primaryTeal),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.sentiment_dissatisfied_rounded, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 15),
          const Text('لا توجد نتائج تناسب هذه الميزانية', style: TextStyle(fontFamily: 'Cairo', fontSize:20, fontWeight: FontWeight.bold)),
          const Text('جرب رفع الميزانية قليلاً للحصول على نتائج أفضل', style: TextStyle(fontFamily: 'Cairo', color: Colors.red)),
        ],
      ),
    );
  }

  Widget _buildQuickChip(String label) {
    return Container(
      margin: const EdgeInsets.only(left: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: primaryTeal.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: primaryTeal,
          fontSize: 20,
          fontWeight: FontWeight.w900,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }

  Widget _buildBadge(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.w900,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingBadge(double rating) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: Colors.amber.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          Text(
            '$rating',
            style: const TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
              fontSize: 21,
            ),
          ),
          const Icon(Icons.star_rounded, color: Colors.orange, size: 23)
        ],
      ),
    );
  }

  Widget _buildStat(String text, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 21, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.black),
        )
      ],
    );
  }
}
