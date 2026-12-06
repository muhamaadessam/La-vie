import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:la_vie/core/di/injection.dart';
import 'package:la_vie/features/auth/presentation/cubit/auth_form_state.dart';
import 'package:la_vie/features/auth/presentation/cubit/sign_up_cubit.dart';
import '../../Components/navigation_bar.dart';
import 'components.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({Key? key}) : super(key: key);

  TextEditingController? emailController = TextEditingController();
  TextEditingController? firstNameController = TextEditingController();
  TextEditingController? lastNameController = TextEditingController();
  TextEditingController? passwordController = TextEditingController();
  TextEditingController? confirmPasswordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(Injection.signUp),
      child: BlocConsumer<SignUpCubit, AuthFormState>(
        listener: (context, state) {
          if (state.status == FormStatus.success) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const BottomBar()),
            );
          } else if (state.status == FormStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? 'Sign up failed')),
            );
          }
        },
        builder: (context, state) => Scaffold(
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 16,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            keyboardType: TextInputType.text,
                            title: 'First Name',
                            isPassword: false,
                            controller: firstNameController,
                            validation: (String? value) {
                              if (value!.isEmpty) {
                                return 'Please enter your email';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: CustomTextFormField(
                            title: 'Last Name',
                            keyboardType: TextInputType.text,
                            isPassword: false,
                            controller: lastNameController,
                            validation: (String? value) {
                              if (value!.isEmpty) {
                                return 'Please enter your email';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    CustomTextFormField(
                      title: 'E-mail',
                      isPassword: false,
                      keyboardType: TextInputType.emailAddress,
                      controller: emailController,
                      validation: (String? value) {
                        if (value!.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    CustomTextFormField(
                      title: 'Password',
                      isPassword: true,
                      controller: passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      validation: (String? value) {
                        if (value!.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    CustomTextFormField(
                      title: 'Confirm Password',
                      isPassword: true,
                      controller: confirmPasswordController,
                      keyboardType: TextInputType.visiblePassword,
                      validation: (String? value) {
                        if (value!.isEmpty) {
                          return 'Please enter your Password';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 32,
                    ),
                    state.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<SignUpCubit>().submit(
                                    firstName: firstNameController!.text,
                                    lastName: lastNameController!.text,
                                    email: emailController!.text,
                                    password: passwordController!.text);
                              }
                            },
                            child: const SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: Center(
                                child: Text(
                                  'Sign Up',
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
