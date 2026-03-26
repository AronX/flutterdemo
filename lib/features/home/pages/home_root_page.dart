import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../auth/auth_controller.dart';
import '../../auth/login_page.dart';
import '../data/home_repository.dart';
import '../models/remote_profile.dart';
import 'home_detail_page.dart';

class HomeRootPage extends StatelessWidget {
  const HomeRootPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('首页'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const LoginPage()),
                );
              },
              icon: auth.isLoggedIn
                  ? CircleAvatar(
                      radius: 14,
                      backgroundColor: auth.avatarColor(),
                      child: Text(
                        auth.avatarSeed,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  : const Icon(Icons.account_circle_outlined),
              tooltip: auth.isLoggedIn ? '查看登录信息' : '登录',
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _HeroCard(name: auth.displayName, isLoggedIn: auth.isLoggedIn),
          const SizedBox(height: 16),
          _SectionTitle(
            title: '基础能力',
            action: TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const HomeDetailPage(),
                  ),
                );
              },
              child: const Text('看结构'),
            ),
          ),
          const SizedBox(height: 12),
          const _PackageIntroList(),
          const SizedBox(height: 16),
          _RemoteProfileCard(
            future: context.read<HomeRepository>().fetchProfile(),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.name, required this.isLoggedIn});

  final String name;
  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0B7285), Color(0xFF1098AD)],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isLoggedIn ? '你好，$name' : '欢迎回来',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '首页整合了页面状态、网络请求、本地存储和数据模型等常见能力。',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
        ],
      ),
    );
  }
}

class _PackageIntroList extends StatelessWidget {
  const _PackageIntroList();

  @override
  Widget build(BuildContext context) {
    final packages = [
      ('provider', '轻量状态管理，用于统一维护登录信息。'),
      ('dio', '负责网络请求，首页会发一个用户资料请求。'),
      ('shared_preferences', '保存登录状态，重启 App 后仍能记住昵称。'),
      ('json_serializable', '把 JSON 自动映射成 Dart 模型。'),
    ];

    return Column(
      children: packages
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Text(item.$1),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(item.$2),
                ),
                leading: const Icon(Icons.extension_outlined),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _RemoteProfileCard extends StatelessWidget {
  const _RemoteProfileCard({required this.future});

  final Future<RemoteProfile> future;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: FutureBuilder<RemoteProfile>(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Text('Dio 请求失败：${snapshot.error}');
            }

            final profile = snapshot.data!;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dio + JSON 模型',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 14),
                Text('姓名：${profile.name}'),
                Text('邮箱：${profile.email}'),
                Text('网站：${profile.website}'),
                Text('公司：${profile.company.name}'),
                const SizedBox(height: 10),
                Text(
                  'Catch phrase: ${profile.company.catchPhrase}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.action});

  final String title;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        action,
      ],
    );
  }
}
