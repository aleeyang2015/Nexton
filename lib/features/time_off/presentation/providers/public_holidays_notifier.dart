import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/public_holidays.dart';
import '../../time_off_providers.dart';

/// The company's public holidays (`GET /core_hr/holidays`, #130), for the
/// leave form's calendar, its day count and its return date.
///
/// A failed load is an error the form shows with a Retry. It never becomes
/// "no holidays": that would let the form count days the server will not
/// charge, and offer days it will charge for.
class PublicHolidaysNotifier extends AutoDisposeAsyncNotifier<PublicHolidays> {
  @override
  Future<PublicHolidays> build() => _load();

  /// Re-runs the fetch, after the user retries a failed load.
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(_load);
  }

  Future<PublicHolidays> _load() async {
    final result = await ref.read(getPublicHolidaysUseCaseProvider)();
    return result.fold((failure) => throw failure, (holidays) => holidays);
  }
}

final publicHolidaysNotifierProvider =
    AsyncNotifierProvider.autoDispose<PublicHolidaysNotifier, PublicHolidays>(
      PublicHolidaysNotifier.new,
    );
