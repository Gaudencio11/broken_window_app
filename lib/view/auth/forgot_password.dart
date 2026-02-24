import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  TextEditingController emailController = TextEditingController();

  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    emailController.addListener(_validateInputs);
  }

  void _validateInputs(){
    setState(() {
      isButtonEnabled = emailController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Esqueci a Senha",
          style: TextStyle(
              fontSize: 20
          ),
        ),
        backgroundColor: Colors.white,
        border: null,
      ),
      child: Material(
        color: Colors.white,
        child: Container(
          padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.center, // Alinhamento vertical
            crossAxisAlignment: CrossAxisAlignment.center, // Alinhamento horizontal
            //mainAxisSize: MainAxisSize.min,
        
            children: [
              /*Container(
                child: Text(
                  'Login',
                  style: TextStyle(
                      fontSize: 26
                  ),
                ),
              ),*/
              Container(
                padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                child: CupertinoTextField(
                  controller: emailController,
                  placeholder: "Email",
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: const Text(
                  "Insira o email que você utilizou no cadastro. enviaremos um email para a redefinição de senha.",
                  style: TextStyle(
                    fontSize: 15,
                    color: Color.fromRGBO(223, 219, 219, 1)
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                child: CupertinoButton(
        
                  color: const Color.fromRGBO(126, 73, 255, 1),
                  disabledColor: const Color.fromRGBO(223, 219, 219, 1),
        
                  onPressed: isButtonEnabled ? () {
                    // Ação do botão
                    print('register pressed');
                  } : null,
        
                  child: const Text('Enviar'),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  borderRadius: BorderRadius.zero,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Voltar para tela de Login',
                    style: TextStyle(
                      fontSize: 15,
                      color: Color.fromRGBO(126, 73, 255, 1),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

  }
}