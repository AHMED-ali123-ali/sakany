import 'package:flutter/material.dart';
import 'package:sakany/screens/price.dart';
import 'package:sakany/screens/time.dart';
import 'download.dart';
import 'know.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  double _pageOffset = 0;

  final Color primaryColor = const Color(0xFF0F766E);
  final Color accentColor = const Color(0xFFF59E0B);

  final List<Map<String, String>> _onboardingData = [
    {
      'title': 'ابحث بذكاء',
      'description': 'سكنك الجامعي المثالي ينتظرك ابحث بالقرب من كليتك بضغطة واحدة',
      'image':'images/img_2.png',
    },
    {
      'title': 'شفافية الأسعار',
      'description': 'قارن بين الاسعار واختر ما يناسب ميزانيتك دون أي تكاليف مخفية',
      'image': 'images/img_1.png',
    },
    {
      'title': 'وفر وقتك',
      'description': 'اعرف المسافة والوقت الدقيق للوصول لمحاضراتك من قلب سكنك',
      'image': 'images/img.png',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() => _pageOffset = _pageController.page!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F4),
      body: Stack(
        children: [
          Positioned(top: -100, left: -50, child: _buildBlurCircle(250, primaryColor.withOpacity(0.1))),
          Positioned(bottom: -50, right: -50, child: _buildBlurCircle(200, accentColor.withOpacity(0.1))),

          Column(
            children: [
              const SizedBox(height: 50),
              _buildAppBar(),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _onboardingData.length,
                  itemBuilder: (context, index) {
                    double angle = (_pageOffset - index) * 0.5;
                    double scale = (1 - (_pageOffset - index).abs() * 0.2).clamp(0.8, 1.0);

                    return Transform(
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(angle)
                        ..scale(scale),
                      alignment: Alignment.center,
                      child: OnboardingPage(
                        data: _onboardingData[index],
                        primaryColor: primaryColor,
                        accentColor: accentColor,
                        index: index,
                      ),
                    );
                  },
                ),
              ),
              _buildBottomSection(),
              const SizedBox(height: 40),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>  LoginScreen())),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text('تخطي', style: TextStyle(color:Colors.white, fontWeight: FontWeight.bold, fontSize: 19, fontFamily: 'Cairo')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: List.generate(_onboardingData.length, (index) {
              double selected = (1 - (_pageOffset - index).abs()).clamp(0, 1);
              return Container(
                height: 8,
                width: 8 + (20 * selected),
                margin: const EdgeInsets.only(right: 5),
                decoration: BoxDecoration(
                  color: selected > 0.5 ? accentColor : primaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),
          GestureDetector(
            onTap: () {
              if (_pageOffset.round() == _onboardingData.length - 1) {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>  LoginScreen()));
              } else {
                _pageController.nextPage(duration: const Duration(milliseconds: 600), curve: Curves.easeInOutBack);
              }
            },
            child: Container(
              height: 90, // زيادة الحجم قليلاً لتناسب الكلمة
              width: 90,
              alignment: Alignment.center, // لضمان توسط المحتوى
              decoration: BoxDecoration(
                color: primaryColor,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: primaryColor.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
              ),
              child: _pageOffset.round() == _onboardingData.length - 1
                  ? const Text(
                'تسجيل',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 23,
                  fontFamily: 'Cairo',
                ),
              )
                  : const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 25,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlurCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final Map<String, String> data;
  final Color primaryColor, accentColor;
  final int index;

  const OnboardingPage({
    super.key,
    required this.data,
    required this.primaryColor,
    required this.accentColor,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 25, offset: const Offset(0, 10)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Column(
          children: [
            Expanded(
              flex: 4,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(data['image']!, fit: BoxFit.cover),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  children: [
                    const SizedBox(height: 15), // مسافة بسيطة قبل العنوان
                    // العنوان داخل حاوية بلون الزرار (Primary)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        data['title']!,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                    const SizedBox(height: 40), // زيادة المسافة لينزل الكلام تحت
                    Text(
                      data['description']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.black,
                        fontFamily: 'Cairo',
                        height: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 38),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          if (index == 0) {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const Know()));
                          } else if (index == 1) {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const Price()));
                          } else if (index == 2) {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const Time()));
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                          decoration: BoxDecoration(
                            color: accentColor,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Text(
                            'اعرف أكثر',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,

                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Spacer(),
                    // استبدال الخط بلمسة جمالية بسيطة
                    Container(
                      height: 5,
                      width: 90,
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}