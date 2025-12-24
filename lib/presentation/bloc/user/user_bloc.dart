import 'package:bloc_practise/domain/usecases/get_users_usecase.dart';
import 'package:bloc_practise/presentation/bloc/user/user_event.dart';
import 'package:bloc_practise/presentation/bloc/user/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUsersUsecase getUsersUsecase;

  UserBloc(this.getUsersUsecase) : super(UserInitial()) {
    on<FetchUsersEvent>((event, emit) async {
      emit(UserLoading());
      try {
        final users = await getUsersUsecase();
        emit(UserLoaded(users));
      } catch (e) {
        emit(UserError(e.toString()));
      }
    });
  }
}
