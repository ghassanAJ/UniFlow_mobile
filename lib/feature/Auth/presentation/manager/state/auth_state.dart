import 'package:freezed_annotation/freezed_annotation.dart';
// import 'package:uniflow/core/model/response_model/auth_response_model.dart';
import 'package:uniflow/feature/Auth/data/model/auth_response_model.dart';
part 'auth_state.freezed.dart';
@freezed
abstract class AuthState with _$AuthState {
   factory AuthState({required AuthResponseModel dataUser,
     String? error,
     @Default(false)  bool isLoadingAuth
   }) = _AuthState;
}
