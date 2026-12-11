// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
part of 'chapter_state.dart';

mixin _$ChapterState {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType && other is ChapterState);
  @override
  int get hashCode => runtimeType.hashCode;
  @override
  String toString() => 'ChapterState()';
}

extension ChapterStatePatterns on ChapterState {
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<ChapterModelResponse> data)? success,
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
    required TResult Function(List<ChapterModelResponse> data) success,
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

  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Success value)? success,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    final that = this;
    switch (that) {
      case _Initial() when initial != null:
        return initial(that);
      case _Loading() when loading != null:
        return loading(that);
      case _Success() when success != null:
        return success(that);
      case _Error() when error != null:
        return error(that);
      case _:
        return orElse();
    }
  }

  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Success value) success,
    required TResult Function(_Error value) error,
  }) {
    final that = this;
    switch (that) {
      case _Initial():
        return initial(that);
      case _Loading():
        return loading(that);
      case _Success():
        return success(that);
      case _Error():
        return error(that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }
}

class _Initial implements ChapterState {
  const _Initial();
  @override
  String toString() => 'ChapterState.initial()';
}

class _Loading implements ChapterState {
  const _Loading();
  @override
  String toString() => 'ChapterState.loading()';
}

class _Success implements ChapterState {
  const _Success(this.data);
  final List<ChapterModelResponse> data;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _Success &&
          const DeepCollectionEquality().equals(other.data, data));
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));
  @override
  String toString() => 'ChapterState.success(data: $data)';
}

class _Error implements ChapterState {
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
  String toString() => 'ChapterState.error(message: $message)';
}
