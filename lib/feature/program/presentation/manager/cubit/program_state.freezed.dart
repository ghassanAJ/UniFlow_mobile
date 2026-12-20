// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint

part of 'program_state.dart';

mixin _$ProgramState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProgramState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'ProgramState()';
}

extension ProgramStatePatterns on ProgramState {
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

class _Initial implements ProgramState {
  const _Initial();
}

class _Loading implements ProgramState {
  const _Loading();
}

class _Success implements ProgramState {
  const _Success(this.message);

  final String message;
}

class _Error implements ProgramState {
  const _Error(this.message);

  final String message;
}
