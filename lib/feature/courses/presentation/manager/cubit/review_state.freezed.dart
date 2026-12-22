// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint

part of 'review_state.dart';

mixin _$ReviewState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReviewState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'ReviewState()';
}

extension ReviewStatePatterns on ReviewState {
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(CourseReviewsResponse data)? success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final that = this;
    switch (that) {
      case _Initial() when initial != null:
        return initial();
      case _Loading() when loading != null:
        return loading();
      case _Success() when success != null:
        return success(that.data);
      case _Error() when error != null:
        return error(that.message);
      case _:
        return orElse();
    }
  }
}

class _Initial implements ReviewState {
  const _Initial();
}

class _Loading implements ReviewState {
  const _Loading();
}

class _Success implements ReviewState {
  const _Success(this.data);

  final CourseReviewsResponse data;
}

class _Error implements ReviewState {
  const _Error(this.message);

  final String message;
}
