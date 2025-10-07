import '../models/user_model.dart';

abstract class UserEvent{}
class LoginUserEvent extends UserEvent{
  final String email;
  final String pass;
  LoginUserEvent({ required this.email, required this.pass});
}
class RegistrationUserEvent extends UserEvent{
  UserModel user;
  RegistrationUserEvent({required this.user});
}