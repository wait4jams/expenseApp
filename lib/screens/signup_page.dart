import 'package:expense_app/app_routes/app_routes.dart';
import 'package:expense_app/bloc/user_bloc.dart';
import 'package:expense_app/bloc/user_event.dart';
import 'package:expense_app/bloc/user_state.dart';
import 'package:expense_app/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupScreen extends StatefulWidget {
   SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool isLoading=false;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController mobNoController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  bool isSignUp=false;
  GlobalKey<FormState>formKey=GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child:Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF43C6AC), Color(0xFF191654)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 40),

                // Full Name
                TextFormField(
                  validator: (value){
                    if(value==null ||value.isEmpty){
                      return "please enter your name";
                    }
                  },
                  controller: nameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.person, color: Colors.white),
                    labelText: "Full Name",
                    labelStyle: const TextStyle(color: Colors.white70),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white38),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Email
                TextFormField(
                  validator: (value){
                    RegExp emailRegex=RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
                    if(value==null ||value.isEmpty){
                      return "please enter email";
                    }else if(!emailRegex.hasMatch(value)){
                      return "please enter valid email";
                    }else{
                      return null;
                    }
                  },
                  controller: emailController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.email, color: Colors.white),
                    labelText: "Email",
                    labelStyle: const TextStyle(color: Colors.white70),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white38),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Password
                TextFormField(
                  validator: (value){
                    if(value==null ||value.isEmpty){
                      return "please enter password";
                    }else if(value.length<8) {
                      return "Password must be at least 8 characters";
                    }else{
                      return null;
                    }
                  },
                  controller: passwordController,
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock, color: Colors.white),
                    labelText: "Password",
                    labelStyle: const TextStyle(color: Colors.white70),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white38),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Mobile No
                TextFormField(
                  validator: (value){
                    if(value==null ||value.isEmpty){
                      return "please enter mobile no";
                    }else if(value.length!=10){
                      return "please enter valid number";
                    }else{
                      return null;
                    }
                  },
                  controller: mobNoController,
                  style: const TextStyle(color: Colors.white),
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.phone, color: Colors.white),
                    labelText: "Mobile No",
                    labelStyle: const TextStyle(color: Colors.white70),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white38),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Gender
                TextFormField(
                  validator: (value){
                    if(value==null ||value.isEmpty){
                      return "please enter your gender";
                    }else if(value!="male" && value!="female"&& value!="other"){
                      return "please enter valid gender";
                    }else{
                      return null;
                    }
                  },
                  controller: genderController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.person_outline, color: Colors.white),
                    labelText: "Gender",
                    labelStyle: const TextStyle(color: Colors.white70),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white38),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Sign Up Button
                BlocConsumer<UserBloc,UserState>(
                    buildWhen: (ps,cs){
                      return isSignUp;
                    },
                    listenWhen: (ps,cs){
                      return isSignUp;},
                    builder:(_,state){
                  return  ElevatedButton(
                    onPressed: () {
               if(formKey.currentState!.validate()){
                 isSignUp=true;
                 UserModel user=UserModel(name: nameController.text,
                     email: emailController.text,
                     pass: passwordController.text,
                     mobNo: mobNoController.text,
                     gender: genderController.text,
                     createdAt:DateTime.now().millisecondsSinceEpoch.toString());
                 context.read<UserBloc>().add(RegistrationUserEvent(user: user));
               }

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.deepPurple,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: isLoading ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
                          strokeWidth: 2,
                          color: Colors.white,),
                        SizedBox(width: 10,),
                        Text(
                          'Signing Up...',
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ) : Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }, listener:(_,state){
                  if(state is UserLoadingState){
                    isLoading=true;
                  }if(state is UserSuccessState){
                    isLoading=false;
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Registered Successful"),backgroundColor: Colors.green,));
                  }if(state is UserErrorState){
                    isLoading=false;
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errMsg),backgroundColor: Colors.red,));
                  }
                }),
                const SizedBox(height: 12),

                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.LOGIN_SCREEN);
                  },
                  child: const Text(
                    "Already have an account? Log in",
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
