import 'dart:convert';

import 'package:blink_chat/core/cache/secure_cache_helper.dart';
import 'package:blink_chat/core/constants/base_status.dart';
import 'package:blink_chat/domain/repositories/firebase_repository.dart';
import 'package:blink_chat/domain/repositories/sendbird_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final FirebaseRepository firebaseRepository;
  final SendbirdRepository sendbirdRepository;

  LoginBloc(this.firebaseRepository, this.sendbirdRepository) : super(const LoginState()) {
    on<LoginEmailChanged>(_onEmailChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onSubmitted);
  }

  void _onEmailChanged(
    LoginEmailChanged event,
    Emitter<LoginState> emit,
  ) {
    emit(state.copyWith(username: event.email));
  }

  void _onPasswordChanged(
    LoginPasswordChanged event,
    Emitter<LoginState> emit,
  ) {
    emit(state.copyWith(password: event.password));
  }

  Future<void> _onSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {

    emit(state.copyWith(baseStatus: BaseStatus.loading));
    try {

      final user = await firebaseRepository.loginUser(
        state.email,
        state.password,
      );

      await sendbirdRepository.connect(user.id);

      SecureCacheHelper().setAuthToken(user.id);
      emit(state.copyWith(baseStatus: BaseStatus.success));
    } catch (e) {
      emit(state.copyWith(
        baseStatus: BaseStatus.failure,
        errorMessage: 'Đã có lỗi xảy ra. Vui lòng thử lại.',
      ));
    }
  }
}
