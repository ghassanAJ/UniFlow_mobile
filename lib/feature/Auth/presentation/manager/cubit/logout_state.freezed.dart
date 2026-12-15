// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint

part of 'logout_state.dart';

mixin _$LogoutState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LogoutState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'LogoutState()';
}

extension LogoutStatePatterns on LogoutState {
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(String message)? success,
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
        return success(that.message);
      case _Error() when error != null:
        return error(that.message);
      case _:
        return orElse();
    }
  }

  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(String message) success,
    required TResult Function(String message) error,
  }) {
    final that = this;
    switch (that) {
      case _Initial():
        return initial();
      case _Loading():
        return loading();
      case _Success():
        return success(that.message);
      case _Error():
        return error(that.message);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(String message)? success,
    TResult? Function(String message)? error,
  }) {
    final that = this;
    switch (that) {
      case _Initial() when initial != null:
        return initial();
      case _Loading() when loading != null:
        return loading();
      case _Success() when success != null:
        return success(that.message);
      case _Error() when error != null:
        return error(that.message);
      case _:
        return null;
    }
  }
}

class _Initial implements LogoutState {
  const _Initial();

  @override
  String toString() => 'LogoutState.initial()';
}

class _Loading implements LogoutState {
  const _Loading();

  @override
  String toString() => 'LogoutState.loading()';
}

class _Success implements LogoutState {
  const _Success(this.message);

  final String message;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _Success &&
          other.message == message);

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() => 'LogoutState.success(message: $message)';
}

class _Error implements LogoutState {
  const _Error(this.message);

  final String message;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _Error &&
          other.message == message);

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() => 'LogoutState.error(message: $message)';
}
