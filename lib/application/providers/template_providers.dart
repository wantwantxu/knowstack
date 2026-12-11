import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/pm_template.dart';
import 'core_providers.dart';

final savedTemplatesProvider = FutureProvider<List<SavedTemplate>>(
  (ref) => ref.watch(templateRepositoryProvider).list(),
);
