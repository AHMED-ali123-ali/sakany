import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'results_screen.dart'; // استيراد صفحة النتائج

class SearchScreen extends StatefulWidget {
  final UserData? userData;

  SearchScreen({this.userData});

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // --- البيانات والتحكم ---
  String? selectedUniversity;
  String? selectedFaculty;
  String selectedType = 'فردي';
  int roomMateCount = 2;
  double baseBudget = 4000;
  bool isFlexibleBudget = false;
  List<String> selectedFeatures = [];

  final Color primaryTeal = Color(0xFF008080);
  final Color accentGold = Color(0xFFD60000);
  final Color bgGray = Color(0xFFF8FBFC);

  final List<Map<String, dynamic>> features = [
    {'name': 'وايفاي', 'icon': Icons.wifi, 'price': 150},
    {'name': 'تكييف', 'icon': Icons.ac_unit, 'price': 600},
    {'name': 'غسالة', 'icon': Icons.local_laundry_service, 'price': 200},
    {'name': 'مطبخ كامل', 'icon': Icons.flatware, 'price': 150},
    {'name': 'أثاث مودرن', 'icon': Icons.chair, 'price': 500},
    {'name': 'قريب من المترو', 'icon': Icons.directions_subway, 'price': 300},
  ];

  final Map<String, List<String>> universityData = {
    'Cairo University': ['Engineering', 'Medicine', 'Law','Pharmacy','Computers and Information'],
    'Ain Shams University': ['Medicine', 'Engineering', 'Computer Science', 'Arts'],
    'Alexandria University': ['Science', 'Agriculture', 'Dentistry', 'Nursing'],
    'The American University in Cairo (AUC)': ['Business', 'Engineering', 'Humanities'],
    'Higher Technological Institute (10th of Ramadan)': ['Engineering', 'Business', 'CS'],
  };

  // ميزانية محسوبة تشمل الخدمات والزيادة المرنة
  double get totalBudget {
    double featuresCost = 0;
    for (var f in features) {
      if (selectedFeatures.contains(f['name'])) featuresCost += f['price'];
    }
    double total = baseBudget + featuresCost;
    return isFlexibleBudget ? total * 1.15 : total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGray,
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildHeader(),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _sectionTitle("ابحث عن الجامعة الخاصة بك؟"),
                  _buildSearchableUni(),

                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 500),
                    child: selectedUniversity != null ? _buildFacultiesGrid() : SizedBox.shrink(),
                  ),

                  SizedBox(height: 30),
                  _sectionTitle("نوع السكن المفضل"),
                  _buildTypeSelector(),

                  AnimatedSize(
                    duration: Duration(milliseconds: 300),
                    child: selectedType == 'مشترك' ? _buildRoommateCounter() : SizedBox(height: 0),
                  ),

                  SizedBox(height: 30),
                  _sectionTitle("تخصيص الميزانية"),
                  _buildBudgetCard(),

                  SizedBox(height: 30),
                  _sectionTitle("الخدمات الإضافية (مدفوعة)"),
                  _buildFeaturesGrid(),

                  SizedBox(height: 50),
                  _buildSearchButton(),
                  SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 70, bottom: 40),
      decoration: BoxDecoration(
        color: primaryTeal,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(50)),
      ),
      child: Column(
        children: [
          Container(
            width: 220, height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 5),
              boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 25)],
            ),
            child: ClipOval(
              child: Image.asset('images/img_3.png', fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: Colors.white, child: Icon(Icons.school, size: 80, color: primaryTeal))),
            ),
          ),
          SizedBox(height: 25),
          const Text("ابحث عن راحتك في خطوات بسيطة", textAlign: TextAlign.center,
              style: TextStyle(fontFamily: 'Cairo', fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSearchableUni() {
    return Container(
      decoration: _cardDecoration(),
      child: Autocomplete<String>(
        optionsBuilder: (textValue) => textValue.text == '' ? const Iterable<String>.empty() :
        universityData.keys.where((opt) => opt.toLowerCase().contains(textValue.text.toLowerCase())),
        fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
          return TextField(
            controller: controller, focusNode: focusNode,
            textAlign: TextAlign.left, style: const TextStyle(fontSize: 22),
            decoration: InputDecoration(
              hintText: "Search University Name...",
              prefixIcon: Icon(Icons.search, color: primaryTeal, size: 33),
              border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            ),
          );
        },
        onSelected: (selection) => setState(() { selectedUniversity = selection; selectedFaculty = null; }),
      ),
    );
  }

  Widget _buildFacultiesGrid() {
    List<String> faculties = universityData[selectedUniversity!] ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const SizedBox(height: 25),
        _sectionTitle(": اختر كليتك"),
        Wrap(
          spacing: 10, runSpacing: 10, alignment: WrapAlignment.end,
          children: faculties.map((faculty) {
            bool isSelected = selectedFaculty == faculty;
            return ChoiceChip(
              label: Text(faculty, style: const TextStyle(fontFamily: 'Cairo', fontSize: 20, fontWeight: FontWeight.bold)),
              selected: isSelected, selectedColor: primaryTeal,
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
              backgroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: BorderSide(color: isSelected ? primaryTeal : Colors.black)),
              onSelected: (selected) => setState(() => selectedFaculty = selected ? faculty : null),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTypeSelector() {
    return Row(
      children: ['مشترك', 'فردي'].map((type) {
        bool isSelected = selectedType == type;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => selectedType = type),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300), margin: const EdgeInsets.symmetric(horizontal: 8), padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(color: isSelected ? primaryTeal : Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: isSelected ? primaryTeal : Colors.grey[200]!)),
              child: Center(child: Text(type, style: TextStyle(fontFamily: 'Cairo', fontSize: 21, color: isSelected ? Colors.white : Colors.blueGrey, fontWeight: FontWeight.bold))),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRoommateCounter() {
    return Container(
      margin: const EdgeInsets.only(top: 20), padding: const EdgeInsets.all(20),
      decoration: _cardDecoration().copyWith(color: primaryTeal.withOpacity(0.12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            _circleBtn(Icons.add, roomMateCount < 4 ? () => setState(() => roomMateCount++) : null),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 25), child: Text("$roomMateCount", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: primaryTeal))),
            _circleBtn(Icons.remove, roomMateCount > 2 ? () => setState(() => roomMateCount--) : null),
          ]),
          const Text("عدد الأفراد في السكن؟", style: TextStyle(fontFamily: 'Cairo', fontSize: 22, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap, borderRadius: BorderRadius.circular(50),
      child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: onTap == null ? Colors.grey[200] : Colors.white, shape: BoxShape.circle, border: Border.all(color: onTap == null ? Colors.transparent : primaryTeal, width: 2)),
          child: Icon(icon, size: 24, color: onTap == null ? Colors.grey : primaryTeal)),
    );
  }

  Widget _buildBudgetCard() {
    return Container(
      padding: const EdgeInsets.all(25), decoration: _cardDecoration(),
      child: Column(
        children: [
          const Icon(Icons.account_balance_wallet_outlined, color: Colors.teal, size: 55),
          Text("الميزانية الإجمالية", style: TextStyle(fontFamily: 'Cairo', fontSize: 25, color: Colors.blueGrey[700], fontWeight: FontWeight.bold)),
          Text("${totalBudget.round()}ج.م ", style: TextStyle(fontFamily: 'Cairo', fontSize: 42, fontWeight: FontWeight.w900, color: isFlexibleBudget ? accentGold : primaryTeal)),
          Slider(value: baseBudget, min: 1000, max: 6000, activeColor: isFlexibleBudget ? accentGold : primaryTeal, onChanged: (v) => setState(() => baseBudget = v)),
          _buildFlexibleToggle(),
        ],
      ),
    );
  }

  Widget _buildFlexibleToggle() {
    return InkWell(
      onTap: () => setState(() => isFlexibleBudget = !isFlexibleBudget),
      child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
        Text("ميزانية مرنة (+15%) لنتائج أفضل", style: TextStyle(fontFamily: 'Cairo', fontSize: 19, fontWeight: FontWeight.w600, color: isFlexibleBudget ? accentGold : Colors.black)),
        Checkbox(value: isFlexibleBudget, activeColor: accentGold, onChanged: (v) => setState(() => isFlexibleBudget = v!)),
      ]),
    );
  }

  Widget _buildFeaturesGrid() {
    return Wrap(
      spacing: 12, runSpacing: 12, alignment: WrapAlignment.end,
      children: features.map((f) {
        bool isSelected = selectedFeatures.contains(f['name']);
        return FilterChip(
          label: Text("${f['name']} (+${f['price']})", style: const TextStyle(fontFamily: 'Cairo', fontSize: 20, fontWeight: FontWeight.bold)),
          selected: isSelected, onSelected: (val) => setState(() => val ? selectedFeatures.add(f['name']) : selectedFeatures.remove(f['name'])),
          avatar: Icon(f['icon'], size: 30, color: isSelected ? Colors.white : primaryTeal),
          selectedColor: primaryTeal, checkmarkColor: Colors.white, backgroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: const BorderSide(color: Colors.black)),
        );
      }).toList(),
    );
  }

  Widget _buildSearchButton() {
    return SizedBox(
      width: double.infinity, height: 70,
      child: ElevatedButton(
        onPressed: () {
          // التنقل لصفحة النتائج وتمرير كافة الفلاتر المختارة
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ResultsScreen(
                    selectedUniversity: selectedUniversity,
                    selectedFaculty: selectedFaculty,
                    maxBudget: totalBudget, // تمرير الميزانية النهائية للفلترة
                    userData: widget.userData,
                  )
              )
          );
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: isFlexibleBudget ? accentGold : primaryTeal,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            elevation: 10
        ),
        child: const Text("ابدأ البحث الآن",
            style: TextStyle(fontFamily: 'Cairo', fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(padding: const EdgeInsets.only(bottom: 15, right: 5), child: Text(title, style: TextStyle(fontFamily: 'Cairo', fontSize: 26, fontWeight: FontWeight.bold, color: Colors.blueGrey[900])));

  BoxDecoration _cardDecoration() => BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 25, offset: const Offset(0, 12))]);
}
