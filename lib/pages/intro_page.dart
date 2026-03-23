import 'dart:async';
import 'package:flutter/material.dart';
import 'login_page.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  void initState() {
    super.initState();

    // Tự động chuyển qua trang Login sau 10s
    Timer(const Duration(seconds: 10), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            const Text(
              "UTE BOOKSTORE MANAGER",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 10),
            const Text(
              "Giới thiệu thành viên nhóm",
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: const [
                  MemberCard(
                    name: "Phan Thị Thanh Trà",
                    role: "Dep gai",
                    id: "23110159",
                  ),
                  MemberCard(
                    name: "Phạm Thị Vân Ánh",
                    role: "De thuong",
                    id: "23110076",
                  ),
                  MemberCard(
                    name: "Huỳnh Gia Diễm Ngọc",
                    role: "Bo Giap",
                    id: "23110132",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "Tự động chuyển sang trang đăng nhập sau 10 giây...",
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class MemberCard extends StatelessWidget {
  final String name;
  final String role;
  final String id;

  const MemberCard({
    super.key,
    required this.name,
    required this.role,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const CircleAvatar(
          radius: 26,
          backgroundColor: Colors.blue,
          child: Icon(Icons.person, color: Colors.white),
        ),
        title: Text(
          name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text("$role • MSSV: $id"),
      ),
    );
  }
}