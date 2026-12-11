// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
part of 'teacher_details_state.dart';

mixin _$TeacherDetailsState {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType && other is TeacherDetailsState);
  @override
  int get hashCode => runtimeType.hashCode;
  @override
  String toString() => 'TeacherDetailsState()';
}

extension TeacherDetailsStatePatterns on TeacherDetailsState {
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(TeacherModelResponse data)? success,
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
    required TResult Function(TeacherModelResponse data) success,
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
}

class _Initial implements TeacherDetailsState {
  const _Initial();
  @override
  String toString() => 'TeacherDetailsState.initial()';
}

class _Loading implements TeacherDetailsState {
  const _Loading();
  @override
  String toString() => 'TeacherDetailsState.loading()';
}

class _Success implements TeacherDetailsState {
  const _Success(this.data);
  final TeacherModelResponse data;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _Success &&
          other.data == data);
  @override
  int get hashCode => Object.hash(runtimeType, data);
  @override
  String toString() => 'TeacherDetailsState.success(data: $data)';
}

class _Error implements TeacherDetailsState {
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
  String toString() => 'TeacherDetailsState.error(message: $message)';
}
