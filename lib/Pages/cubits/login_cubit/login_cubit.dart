import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> loginUser({
    required String emailAddress,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(  
      email: emailAddress.trim(),
      password: password,
      );
      emit(LoginSuccess());

    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(LoginError('No user found for that email.'));
      } else if (e.code == 'wrong-password') {
        emit(LoginError('Wrong password provided for that user.'));
      } else {
        emit(LoginError('there was an error from Firebase. $e'));
      }
    } catch (e) {
      emit(LoginError('there was an error. $e'));
    } 
    
  }

}
