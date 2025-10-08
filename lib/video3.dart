import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final textProvider = StateProvider((Ref ref) => '');

class StatefulConsumerTutorial extends ConsumerStatefulWidget {
  const StatefulConsumerTutorial({super.key});

  @override
  ConsumerState<StatefulConsumerTutorial> createState() =>
      _StatefulConsumerTutorialState();
}

class _StatefulConsumerTutorialState
    extends ConsumerState<StatefulConsumerTutorial> {
  late final TextEditingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller.addListener(() {
      ref.read(textProvider.notifier).state = _controller.text;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('build method loaded');
    return Scaffold(
      appBar: AppBar(title: Text('Stateful Consumer Tutorial')),
      body: Center(
        child: Column(
          children: [
            TextFormField(controller: _controller),
            SizedBox(height: 20),
            Consumer(
              builder: (context, ref, child) {
                return Text('You have typed:${ref.watch(textProvider)}');
              },
            ),
          ],
        ),
      ),
    );
  }
}
