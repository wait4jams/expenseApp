import 'package:expense_app/app_routes/app_routes.dart';
import 'package:expense_app/bloc/user_bloc.dart';
import 'package:expense_app/bloc/user_event.dart';
import 'package:expense_app/bloc/user_state.dart';
import 'package:expense_app/screens/home_page.dart';
import 'package:expense_app/screens/onBoarding_page.dart';
import 'package:expense_app/screens/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  bool isLoading=false;
  bool isLogin=false;
  GlobalKey<FormState> formKey=GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body:
     Form(
       key: formKey,
       child:  Container(
       decoration: const BoxDecoration(
         gradient: LinearGradient(
           colors: [Color(0xFF43C6AC), Color(0xFF191654)],
           begin: Alignment.topLeft,
           end: Alignment.bottomRight,
         ),
       ),
       padding: const EdgeInsets.symmetric(horizontal: 24),
       child: Center(
         child: SingleChildScrollView(
           child: Column(
             children: [
               const Text(
                 "Login",
                 style: TextStyle(
                   fontSize: 32,
                   fontWeight: FontWeight.bold,
                   color: Colors.white,
                   letterSpacing: 1.2,
                 ),
               ),
               const SizedBox(height: 30),

               // Email TextField
               TextFormField(
                 validator: (value){
                   RegExp emailRegex=RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
                   if(value==null||value.isEmpty){
                     return "please enter email";
                   }else if(!emailRegex.hasMatch(value)){
                     return "please enter valid email";
                   }else{
                     return null;
                   }
                 },
                 style: const TextStyle(color: Colors.white),
                 controller: emailController,
                 decoration: InputDecoration(
                   labelText: "Email",
                   labelStyle: const TextStyle(color: Colors.white70),
                   prefixIcon: const Icon(Icons.email, color: Colors.white70),
                   enabledBorder: OutlineInputBorder(
                     borderSide: const BorderSide(color: Colors.white54),
                     borderRadius: BorderRadius.circular(12),
                   ),
                   focusedBorder: OutlineInputBorder(
                     borderSide: const BorderSide(color: Colors.white),
                     borderRadius: BorderRadius.circular(12),
                   ),
                 ),
               ),
               const SizedBox(height: 20),

               // Password TextField
               TextFormField(
                 validator: (value){
                   if(value==null ||value.isEmpty){
                     return "please enter password";
                   }
                 },
                 style: const TextStyle(color: Colors.white),
                 controller: passwordController,
                 obscureText: true,
                 decoration: InputDecoration(
                   labelText: "Password",
                   labelStyle: const TextStyle(color: Colors.white70),
                   prefixIcon: const Icon(Icons.lock, color: Colors.white70),
                   enabledBorder: OutlineInputBorder(
                     borderSide: const BorderSide(color: Colors.white54),
                     borderRadius: BorderRadius.circular(12),
                   ),
                   focusedBorder: OutlineInputBorder(
                     borderSide: const BorderSide(color: Colors.white),
                     borderRadius: BorderRadius.circular(12),
                   ),
                 ),
               ),
               const SizedBox(height: 30),

               // Login Button
               BlocConsumer<UserBloc,UserState>(
                   buildWhen: (ps,cs){
                     return isLogin;
                   },
                   listenWhen: (ps,cs){
                     return isLogin;
                   },
                   builder: (context,state){
                     return ElevatedButton(
                       onPressed: () {
                         if(formKey.currentState!.validate()){
                           isLogin=true;
                           context.read<UserBloc>().add(LoginUserEvent(email:emailController.text, pass: passwordController.text));
                         }
                         // Navigator.push(
                         //   context,
                         //   MaterialPageRoute(builder: (context) => OnBoardingScreen()),
                         // );
                       },
                       style: ElevatedButton.styleFrom(
                         backgroundColor: Colors.white,
                         foregroundColor: Colors.deepPurple,
                         minimumSize: const Size(double.infinity, 50),
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(12),
                         ),
                       ),
                       child: const Text("Login"),
                     );
                   }, listener:(context,state){
                 if(state is UserLoadingState ){
                   isLoading=true;
                 }if(state is UserSuccessState){
                   isLoading=false;
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Successful"),backgroundColor: Colors.green,));
                   Navigator.pushReplacementNamed(context, AppRoutes.ONBOARDING_SCREEN);
                 }if(state is UserErrorState){
                   isLoading=false;
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("login failed:${state.errMsg}"),backgroundColor:  Colors.red,));
                 }
               }),

               SizedBox(height: 10),

               // Sign Up Redirect
               TextButton(
                 onPressed: () {
                   Navigator.pushNamed(context, AppRoutes.SIGNUP_SCREEN);
                 },
                 child: const Text(
                   "Don't have an account? Sign up",
                   style: TextStyle(color: Colors.white),
                 ),
               )
             ],
           ),
         ),
       ),
     ),)
    );
  }
}
