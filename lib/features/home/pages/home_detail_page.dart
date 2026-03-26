import 'package:flutter/material.dart';

class HomeDetailPage extends StatelessWidget {
  const HomeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('lib/main.dart', '程序入口，做依赖初始化'),
      ('lib/app/', '应用壳子、主题、全局 Provider'),
      ('lib/features/', '按业务拆分模块'),
      ('lib/core/', '网络和存储等公共能力'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('项目结构')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            contentPadding: const EdgeInsets.all(16),
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(item.$1),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(item.$2),
            ),
          );
        },
        separatorBuilder: (_, index) => const SizedBox(height: 12),
        itemCount: items.length,
      ),
    );
  }
}
