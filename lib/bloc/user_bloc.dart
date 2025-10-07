import 'package:expense_app/bloc/user_event.dart';
import 'package:expense_app/bloc/user_state.dart';
import 'package:expense_app/repo/user_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent,UserState>{
  UserRepository userRepo;
  UserBloc({required this.userRepo}):super(UserInitialState()){
    on<RegistrationUserEvent>((event,emit)async{
      emit(UserLoadingState());
     int value=await userRepo.registration(user: event.user);
     if(value==1){
       emit(UserSuccessState());
     }else if(value==2){
       emit(UserErrorState(errMsg: "email already exits"));
     }else{
       emit(UserErrorState(errMsg: "something went wrong"));
     }
    });
    on<LoginUserEvent>((event,emit)async{
      emit(UserLoadingState());
      int value=await userRepo.authentication(email: event.email, pass:event.pass);
      if(value==1){
        emit(UserSuccessState());
      }else if(value==2){
        emit(UserErrorState(errMsg: "email invalid"));
      }else{
        emit(UserErrorState(errMsg: "password invalid"));
      }
    });
  }
}