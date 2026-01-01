import 'package:flutter/material.dart';
import '../models/user.dart';
import '../widgets/user_info.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.user,
  });

  final User user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'الصفحة الرئيسية',
          style: TextStyle(
            color: Color(0xFF76499C),
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(
            color: const Color(0xFF76499C).withOpacity(0.15),
            height: 2,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: UserInfo(user: user),
        ),
      ),
    );
  }
}