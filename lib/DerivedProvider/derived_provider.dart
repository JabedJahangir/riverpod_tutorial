import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final numberProvider = StateProvider<List<int>>((_) => [1, 2, 3, 4, 5]);

final sumProvider = Provider((Ref ref) {
  final list = ref.watch(numberProvider);
  return list.fold(10, (total, n) => total + n);
});
