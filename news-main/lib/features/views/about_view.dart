// TODO Implement this library.// lib/features/views/about_view.dart

import 'package:flutter/material.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('عن التطبيق')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.newspaper, size: 80, color: Colors.orange),
              SizedBox(height: 16),
              Text(
                'News App',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('الإصدار 1.0.0', style: TextStyle(color: Colors.grey)),
              SizedBox(height: 24),
              Text(
                'تطبيق بيعرض آخر الأخبار في مجالات مختلفة زي الرياضة والتكنولوجيا والصحة والأعمال.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 32),
              Divider(),
              SizedBox(height: 16),
              Text('تطوير: اسمك هنا', style: TextStyle(fontSize: 16)),
              SizedBox(height: 8),
              Text('الأخبار من NewsAPI', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}