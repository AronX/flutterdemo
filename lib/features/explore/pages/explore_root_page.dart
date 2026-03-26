import 'package:flutter/material.dart';

import 'explore_detail_page.dart';

class ExploreRootPage extends StatelessWidget {
  const ExploreRootPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      'pages/: 负责界面',
      'data/: 负责请求或数据库',
      'models/: 负责数据结构',
      'widgets/: 可复用小组件',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('发现')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const _IntroCard(),
          const SizedBox(height: 16),
          ...sections.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Text(item),
              ),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ExploreDetailPage(),
                ),
              );
            },
            child: const Text('进入二级页面'),
          ),
        ],
      ),
    );
  }
}

class _IntroCard extends StatelessWidget {
  const _IntroCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          '模块按业务能力拆分，页面、数据、模型和组件职责清晰，便于后续维护和扩展。',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
