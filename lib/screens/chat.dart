import 'dart:async';
import 'package:flutter/material.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<Chat> with TickerProviderStateMixin {
  final Color primaryTeal = const Color(0xFF008080);
  final Color bgGray = const Color(0xFFF8F9FA);

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, String>> messages = [];

  bool showWelcomeImage = true;
  bool isTyping = false;

  // أسئلة موجهة للمعلن (صاحب الشقة)
  final Map<String, String> quickActions = {
    "ميعاد للمعاينة": "السلام عليكم حابب أحدد ميعاد عشان أشوف الشقة على الطبيعة",
    "موقع الشقة": "هل الشقة قريبة من المواصلات أو الجامعة؟",
    "تفاصيل التأمين": "بخصوص التأمين هل متاح تقسيط المبلغ ولا دفع كاش؟",
    "عدد السكان": "متاح كام فرد يسكن في الغرفة حالياً؟",
  };

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void handleResponse(String text, {bool isManual = false, String? autoReply}) {
    if (text.trim().isEmpty) return;

    if (showWelcomeImage) {
      setState(() => showWelcomeImage = false);
    }

    setState(() {
      messages.add({
        "type": "user",
        "text": text,
        "time": TimeOfDay.now().format(context)
      });
    });

    _controller.clear();
    _scrollToBottom();

    setState(() => isTyping = true);

    // محاكاة رد المعلن
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          isTyping = false;
          messages.add({
            "type": "bot",
            "text": isManual ? "تمام يا هندسة هراجع المواعيد وأرد عليك فوراً" : "أهلاً بك طبعاً متاح تحب تيجي تشرفنا إمتى؟",
            "time": TimeOfDay.now().format(context)
          });
        });
        _scrollToBottom();
      }
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(_scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGray,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: false, // مائل لليمين عشان يكون بروفايل شخصي
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text("احمد خالد ", style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, color: Colors.black, fontSize:22)),
                Row(
                  children: [
                    const Text("نشط الآن", style: TextStyle(fontFamily: 'Cairo', color: Colors.green, fontSize: 19)),
                    const SizedBox(width: 4),
                    Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 30, // اختياري تكبرها
              backgroundImage: AssetImage('images/img_24.png'),
              backgroundColor: primaryTeal.withOpacity(0.1),
            )
          ],
        ),
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
              ),
            ],
          ),
          child: IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, color:Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 150),
                  itemCount: messages.length + (isTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == messages.length && isTyping) return _buildTyping();
                    return _buildBubble(messages[index]);
                  },
                ),
              ),
            ],
          ),
          if (showWelcomeImage) _buildWelcomeSection(),
          _buildInput(),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // الصورة اللي أنت حطيتها في الـ assets
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: primaryTeal, width: 2),
            ),
            child:// ابحث عن الجزء ده في الكود وغيره
            ClipOval(
              child: Image.asset(
                'images/img_3.png', // المسار الصحيح حسب الـ pubspec بتاعك
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  // لو الصورة مش موجودة هيظهر الشكل ده بدل الـ Error
                  return Container(
                    width: 120,
                    height: 120,
                    color: Colors.grey[200],
                    child: Icon(Icons.person, size: 70, color: primaryTeal),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Text("تواصل مع المعلن مباشرة", style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize:24)),
          const Text("استفسر عن أي تفاصيل تخص الشقة", style: TextStyle(fontFamily: 'Cairo', fontSize: 22, color: Colors.black)),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _buildQuickActionsGrid(),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsGrid() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: quickActions.entries.map((entry) => _quickActionItem(entry.key, entry.value)).toList(),
    );
  }

  Widget _quickActionItem(String title, String fullText) {
    return GestureDetector(
      onTap: () => handleResponse(fullText),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: primaryTeal.withOpacity(0.3)),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4)],
        ),
        child: Text(title, style: TextStyle(fontFamily: 'Cairo', fontSize: 22, fontWeight: FontWeight.w600, color: primaryTeal)),
      ),
    );
  }

  Widget _buildBubble(Map<String, String> msg) {
    bool isMe = msg['type'] == 'user';
    return Align(
      alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isMe ? primaryTeal : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(isMe ? 0 : 18),
            bottomRight: Radius.circular(isMe ? 18 : 0),
          ),
        ),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.start : CrossAxisAlignment.end,
          children: [
            Text(msg['text']!, style: TextStyle(color: isMe ? Colors.white : Colors.black, fontFamily: 'Cairo', fontSize: 20)),
            const SizedBox(height: 4),
            Text(msg['time']!, style: TextStyle(fontSize: 16, color: isMe ? Colors.white : Colors.black,fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildTyping() {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
        child: const Text(" ...يكتب", style: TextStyle(fontFamily: 'Cairo', fontSize:20, color: Colors.black,fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildInput() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 20), // مهم علشان يبقى floating
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25), // 👈 الحواف هنا
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.20),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              backgroundColor: primaryTeal,
              radius: 22,
              child: IconButton(
                icon: Transform.rotate(
                  angle: 3.1416,
                  child: const Icon(Icons.send_rounded, color: Colors.white, size: 23),
                ),
                onPressed: () => handleResponse(_controller.text, isManual: true),
              ),
            ),

            Expanded(
              child: TextField(
                controller: _controller,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: "...اكتب رسالتك هنا",
                  hintStyle: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 22,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  border: InputBorder.none, // 👈 مهم جدًا
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}