import 'package:flutter/material.dart';

class MessagesRootPage extends StatelessWidget {
  const MessagesRootPage({super.key});

  @override
  Widget build(BuildContext context) {
    const messages = [
      ('状态管理', 'Provider 负责把登录状态共享到多个页面。'),
      ('本地存储', 'SharedPreferences 保存昵称和头像首字母。'),
      ('网络请求', 'Dio 统一管理 baseUrl 和超时。'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('消息')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemBuilder: (context, index) {
          final item = messages[index];
          return ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            leading: const CircleAvatar(child: Icon(Icons.chat_bubble_outline)),
            title: Text(item.$1),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(item.$2),
            ),
          );
        },
        separatorBuilder: (_, index) => const SizedBox(height: 12),
        itemCount: messages.length,
      ),
    );
  }
}
