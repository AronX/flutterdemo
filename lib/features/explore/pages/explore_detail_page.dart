import 'package:flutter/material.dart';

class ExploreDetailPage extends StatelessWidget {
  const ExploreDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('二级页面')),
      body: const Center(child: Text('当前页面位于发现页导航栈内。')),
    );
  }
}
