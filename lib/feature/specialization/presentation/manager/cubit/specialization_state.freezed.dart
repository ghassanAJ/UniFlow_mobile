// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint

part of 'specialization_state.dart';

mixin _$SpecializationState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SpecializationState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'SpecializationState()';
}

extension SpecializationStatePatterns on SpecializationState {
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<SpecializationModelResponse> data)? success,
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
    required TResult Function(List<SpecializationModelResponse> data) success,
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
    TResult? Function(List<SpecializationModelResponse> data)? success,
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

class _Initial implements SpecializationState {
  const _Initial();

  @override
  String toString() => 'SpecializationState.initial()';
}

class _Loading implements SpecializationState {
  const _Loading();

  @override
  String toString() => 'SpecializationState.loading()';
}

class _Success implements SpecializationState {
  const _Success(this.data);

  final List<SpecializationModelResponse> data;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _Success &&
          other.data == data);

  @override
  int get hashCode => Object.hash(runtimeType, data);

  @override
  String toString() => 'SpecializationState.success(data: $data)';
}

class _Error implements SpecializationState {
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
  String toString() => 'SpecializationState.error(message: $message)';
}
