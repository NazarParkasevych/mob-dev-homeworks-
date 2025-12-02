import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Інстаграм',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProfileTopPage(),
    );
  }
}

class ProfileTopPage extends StatelessWidget {
  const ProfileTopPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.maybePop(context),
        ),

        title: const Text(
          'parkasevych_nazar',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),

        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black87),
            onPressed: () {},
          )
        ],
      ),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: ProfileTop(),
        ),
      ),
    );
  }
}

class ProfileTop extends StatelessWidget {
  const ProfileTop({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundImage: NetworkImage(
                  'data:image/png;base64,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'),            ),
            const SizedBox(width: 16),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center, // вирівнюємо по центру
                children: const [
                  _StatItem(count: '21', label: 'Posts'),
                  SizedBox(width: 130), // відстань між Posts та Subscribers
                  _StatItem(count: '581', label: 'Subscribers'),
                  SizedBox(width: 130), // відстань між Subscribers та Subscriptions
                  _StatItem(count: '502', label: 'Subscriptions'),
                ],
              ),
            )
          ],
        ),
        const SizedBox(height: 12),

        const Text(
          'parkasevych_nazar',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        const SizedBox(height: 10),

        const Text(
          'Про мене: Моє хоббі - футбол, Навчаюсь у Вищому Професійному Училищі #29 міста Львова',
          style: TextStyle(fontSize: 14, height: 1.35),
        ),
        const SizedBox(height: 8),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
                child: const Text('Edit Profile'),
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String count;
  final String label;
  const _StatItem({required this.count, required this.label, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          count,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: Colors.black54),
        ),
      ],
    );
  }
}