import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'paged_value_notifier.freezed.dart';

abstract class PagedValueNotifier<Key, Value>
    extends ValueNotifier<PagedValue<Key, Value>> {
  PagedValueNotifier(this._initialValue) : super(_initialValue);

  final PagedValue<Key, Value> _initialValue;

  List<Value> get currentItems => value.asSuccess.items;

  void appendPage({required List<Value> newItems, required Key nextPageKey}) {
    final updatedItems = currentItems + newItems;
    value = PagedValue(items: updatedItems, nextPageKey: nextPageKey);
  }

  void appendLastPage(List<Value> newItems) {
    final updatedItems = currentItems + newItems;
    value = PagedValue(items: updatedItems);
  }

  Future<void> retry() {
    final lastValue = value.asSuccess;
    assert(lastValue.hasError, '');

    final nextPageKey = lastValue.nextPageKey;
    value = lastValue.copyWith(errorMessage: null);
    return loadMore(nextPageKey as Key);
  }

  Future<void> refresh({bool resetValue = true}) {
    if (resetValue) value = _initialValue;
    return doInitialLoad();
  }

  Future<void> doInitialLoad();

  Future<void> loadMore(Key nextPageKey);
}

@freezed
class PagedValue<Key, Value> with _$PagedValue<Key, Value> {
  const factory PagedValue({
    required List<Value> items,
    Key? nextPageKey,
    String? errorMessage,
  }) = Success<Key, Value>;

  const PagedValue._();

  const factory PagedValue.loading() = Loading;

  const factory PagedValue.error(String error) = Error;

  bool get isSuccess => this is Success<Key, Value>;

  bool get isNotSuccess => !isSuccess;

  Success<Key, Value> get asSuccess {
    assert(
      isSuccess,
      'Cannot get asSuccess if the PagedValue is not in the Success state',
    );
    return this as Success<Key, Value>;
  }

  bool get hasNextPage => asSuccess.nextPageKey != null;

  bool get hasError => asSuccess.errorMessage != null;

  int get itemCount {
    final count = asSuccess.items.length;
    if (hasNextPage || hasError) return count + 1;
    return count;
  }
}
