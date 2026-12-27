import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      title: 'পড়ার মাঠ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0F7A45)),
      home: const TimerPage(),
    ));

class TimerPage extends StatefulWidget {
  const TimerPage({super.key});
  @override
  State<TimerPage> createState() => _TimerState();
}

class _TimerState extends State<TimerPage> {
  Timer? tick;
  int total = 1500, left = 1500;
  bool rest = false;

  void toggle() {
    if (tick != null) {
      tick!.cancel();
      setState(() => tick = null);
      return;
    }
    final end = DateTime.now().add(Duration(seconds: left));
    setState(() {
      tick = Timer.periodic(const Duration(milliseconds: 500), (t) {
        final s = (end.difference(DateTime.now()).inMilliseconds / 1000).ceil();
        setState(() {
          left = s;
          if (s <= 0) {
            t.cancel();
            tick = null;
            rest = !rest;
            total = left = rest ? 300 : 1500;
          }
        });
      });
    });
  }

  @override
  void dispose() {
    tick?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('পড়ার মাঠ')),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(rest ? 'বিরতি' : 'মন দিয়ে পড়ুন', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 24),
            SizedBox(
              width: 240,
              height: 240,
              child: Stack(fit: StackFit.expand, children: [
                CircularProgressIndicator(value: 1 - left / total, strokeWidth: 16),
                Center(
                    child: Text(
                        '${left ~/ 60}:${(left % 60).toString().padLeft(2, '0')}',
                        style: const TextStyle(fontSize: 52))),
              ]),
            ),
            const SizedBox(height: 32),
            FilledButton(onPressed: toggle, child: Text(tick == null ? 'শুরু করুন' : 'থামান')),
          ]),
        ),
      );
}
