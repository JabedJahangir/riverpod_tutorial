import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/async_notifier_provider.dart/async_notifier_screen.dart';


void main() {
  runApp(ProviderScope(child: MaterialApp(home: AsyncNotifierScreen())));
}
