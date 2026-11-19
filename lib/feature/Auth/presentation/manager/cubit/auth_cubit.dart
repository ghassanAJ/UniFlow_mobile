import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/Auth/data/model/auth_response_model.dart';
import 'package:uniflow/feature/Auth/data/source/remote/auth_remote_data_source_impl.dart';
import 'package:uniflow/feature/Auth/presentation/manager/state/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRemoteDataSource dataSource;

  AuthCubit(this.dataSource) : super(AuthState(dataUser: AuthResponseModel()));
  void loginUser({
    required String universityId,
    required String password,
  }) async {
    emit(state.copyWith(isLoadingAuth: true, error: null));
    var result = await dataSource.login(
      universityId: universityId,
      password: password,
    );
    result.fold(
      (error) {
        emit(state.copyWith(error: error.message, isLoadingAuth: false));
      },
      (dataUser) {
        emit(
          state.copyWith(
            dataUser: dataUser.body,
            error: null,
            isLoadingAuth: false,
          ),
        );
      },
    );
  }

  void clearError() => emit(state.copyWith(error: null));
}
