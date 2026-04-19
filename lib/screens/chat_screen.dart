import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  final String ownerName;

  ChatScreen({required this.ownerName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(ownerName, style: TextStyle(fontFamily: 'Cairo', color: Colors.white)),
        backgroundColor: Color(0xFF2196F3),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(20),
              children: [
                _buildMessage('مرحباً، هل الشقة لا تزال متاحة؟', true),
                _buildMessage('أهلاً بك، نعم الشقة متاحة للمعاينة في أي وقت.', false),
                _buildMessage('هل السعر يشمل فواتير الكهرباء والمياه؟', true),
                _buildMessage('نعم، السعر شامل كافة الخدمات.', false),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5, spreadRadius: 2)],
            ),
            child: Row(
              children: [
                IconButton(icon: Icon(Icons.send, color: Color(0xFF2196F3)), onPressed: () {}),
                Expanded(
                  child: TextField(
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      hintText: 'اكتب رسالتك هنا...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(fontFamily: 'Cairo'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: isMe ? Color(0xFF2196F3) : Colors.grey[200],
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isMe ? Colors.white : Colors.black,
            fontSize: 16,
            fontFamily: 'Cairo',
          ),
        ),
      ),
    );
  }
}
