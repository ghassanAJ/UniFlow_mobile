// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint

part of 'me_state.dart';

mixin _$MeState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MeState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'MeState()';
}

extension MeStatePatterns on MeState {
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(MeModelResponse data)? success,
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

  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(MeModelResponse data) success,
    required TResult Function(String message) error,
  }) {
    final that = this;
    switch (that) {
      case _Initial():
        return initial();
      case _Loading():
        return loading();
      case _Success():
        return success(that.data);
      case _Error():
        return error(that.message);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(MeModelResponse data)? success,
    TResult? Function(String message)? error,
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
        return null;
    }
  }
}

class _Initial implements MeState {
  const _Initial();

  @override
  String toString() => 'MeState.initial()';
}

class _Loading implements MeState {
  const _Loading();

  @override
  String toString() => 'MeState.loading()';
}

class _Success implements MeState {
  const _Success(this.data);

  final MeModelResponse data;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _Success &&
          other.data == data);

  @override
  int get hashCode => Object.hash(runtimeType, data);

  @override
  String toString() => 'MeState.success(data: $data)';
}

class _Error implements MeState {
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
  String toString() => 'MeState.error(message: $message)';
}
