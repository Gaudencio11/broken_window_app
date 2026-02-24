import 'package:app_report_city_problems/controller/authentication_controller.dart';
import 'package:app_report_city_problems/model/login_credentials.dart';
import 'package:app_report_city_problems/validators/auth_validator.dart';
import 'package:app_report_city_problems/view/auth/email_confirmation.dart';
import 'package:app_report_city_problems/view/auth/forgot_password.dart';
import 'package:app_report_city_problems/view/auth/register.dart';
import 'package:app_report_city_problems/view/home/home.dart';
import 'package:app_report_city_problems/view/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = false;

  bool isButtonEnabled = false;
  String? _errorMessage;

  final _formKey = GlobalKey<FormState>();

  final AuthenticationController _authenticationController = AuthenticationController();

  @override
  void initState() {
    super.initState();
    emailController.addListener(_validateInputs); //calls _validateInputs() everytime it has an alteration
    passwordController.addListener(_validateInputs);
  }

  void _validateInputs(){
    setState(() {
      isButtonEnabled = emailController.text.isNotEmpty && passwordController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Login",
          style: TextStyle(
            fontSize: 20
          ),
        ),
        backgroundColor: Colors.white,
        border: null,

      ),

      child: Column(
        children: [
          Expanded(
            child: Material(
              color: Colors.white,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(25, 70, 25, 0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center, // Alinhamento horizontal
                      children: [
                        const Padding(
                          padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
                          child: Text(
                            'Janela Quebrada',
                            style: TextStyle(
                              fontSize: 30
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: TextFormField(
                            validator: (value) => AuthValidator.emailValidator(value),
                            controller: emailController,
                            decoration: Utils.cupertinoInputStyle(hintText: "Email"),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: TextFormField(
                            controller: passwordController,
                            obscureText: !isPasswordVisible,
                            //decoration: Utils.cupertinoInputStyle(hintText: "Senha", icon: CupertinoIcons.lock)
                            decoration: Utils.cupertinoPasswordStyle(changeVisibility: changePasswordVisibility, isPasswordVisible: isPasswordVisible)
                          ),
                        ),
                        Visibility(
                          visible: _errorMessage != null,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                            child: Text(
                              _errorMessage ?? '',
                              style: TextStyle(
                                color: Colors.red[300],
                                fontSize: 12
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: CupertinoButton(
                            color: const Color.fromRGBO(126, 73, 255, 1),
                            disabledColor: const Color.fromRGBO(223, 219, 219, 1),

                            onPressed: isButtonEnabled ? () {
                              onSubmitForm();
                            } : null,
                            child: const Text('Entrar'),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: CupertinoButton(
                            padding: EdgeInsets.zero,
                            borderRadius: BorderRadius.zero,
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  CupertinoPageRoute(builder: (context) => const Register()),
                              );
                            },
                            child: const Text(
                              'Cadastre-se!',
                              style: TextStyle(
                                  fontSize: 15,
                                  color: Color.fromRGBO(126, 73, 255, 1),
                              ),
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                          child: Divider(
                              color: Color.fromRGBO(223, 219, 219, 1),
                              height: 1, thickness: 1
                          ), // Linha de separação
                        ),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          borderRadius: BorderRadius.zero,
                          onPressed: () {
                            Navigator.push(
                              context,
                              CupertinoPageRoute(builder: (context) => const ForgotPassword())
                            );
                          },
                          child: const Text(
                            'Esqueci a Senha',
                            style: TextStyle(
                                fontSize: 15,
                                color: Color.fromRGBO(126, 73, 255, 1),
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
        ],
      ),
    );
  }

  changePasswordVisibility(){
    setState(
          () {
            isPasswordVisible = !isPasswordVisible;
      },
    );
  }

  onSubmitForm() async{
    if(!_formKey.currentState!.validate()){
      setState(() {_errorMessage = "Formulário Inválido";}); //check this later
      return;
    }

    int? status;
    try{
      status = await _authenticationController.login(
          LoginCredentials(
              email: emailController.value.text,
              password: passwordController.value.text
          )
      );

    }catch(e){
      setState(() {_errorMessage = 'Usuário ou Senha Incorretos';});
      return;
    }

    //Email needs confirmation code
    if(status == 202){
      _authenticationController.sendEmailConfirmation(emailController.value.text);
      Navigator.push(
          context,
          CupertinoPageRoute(builder: (context) => EmailConfirmation(email: emailController.value.text))
      );
      return;
    }

    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => const Home()),
    );
  }


}