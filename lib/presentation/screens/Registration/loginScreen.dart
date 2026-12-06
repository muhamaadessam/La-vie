import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:la_vie/core/di/injection.dart';
import 'package:la_vie/features/auth/presentation/cubit/auth_form_state.dart';
import 'package:la_vie/features/auth/presentation/cubit/sign_in_cubit.dart';
import '../../Components/navigation_bar.dart';
import 'components.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController? emailController = TextEditingController();
  TextEditingController? passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(Injection.signIn),
      child: BlocConsumer<SignInCubit, AuthFormState>(
        listener: (context, state) {
          if (state.status == FormStatus.success) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const BottomBar()),
            );
          } else if (state.status == FormStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? 'Login failed')),
            );
          }
        },
        builder: (context, state) => Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 24,
                    ),
                    CustomTextFormField(
                      title: 'Email',
                      keyboardType: TextInputType.emailAddress,
                      isPassword: false,
                      controller: emailController,
                      validation: (String? value) {
                        if (value!.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomTextFormField(
                      title: 'Password',
                      isPassword: true,
                      keyboardType: TextInputType.visiblePassword,
                      controller: passwordController,
                      validation: (String? value) {
                        if (value!.isEmpty) {
                          return 'Please enter your password';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 64,
                    ),
                    state.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<SignInCubit>().submit(
                                    email: emailController!.text,
                                    password: passwordController!.text);
                              }
                              /* "email": "me1573@gmail.com",
                                 "password": "MmEe@15920"*/
                            },
                            child: const SizedBox(
                              width: double.infinity,
                              height: 48,
                              //conditionalbuilder
                              child: Center(
                                child: Text(
                                  'Login',
                                ),
                              ),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
