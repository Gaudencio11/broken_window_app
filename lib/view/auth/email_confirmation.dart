import 'dart:io';

import 'package:app_report_city_problems/controller/authentication_controller.dart';
import 'package:app_report_city_problems/exception/bad_request_exception.dart';
import 'package:app_report_city_problems/main.dart';
import 'package:app_report_city_problems/model/confirm_email.dart';
import 'package:app_report_city_problems/view/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class EmailConfirmation extends StatefulWidget {
  const EmailConfirmation({super.key, required this.email});

  final String email;

  @override
  State<EmailConfirmation> createState() => _EmailConfirmationState();
}

class _EmailConfirmationState extends State<EmailConfirmation> {

  TextEditingController confirmationCodeController = TextEditingController();

  bool isButtonEnabled = false;
  String? _errorMessage;

  final _formKey = GlobalKey<FormState>();

  final AuthenticationController _authenticationController = AuthenticationController();

  @override
  void initState() {
    super.initState();
    confirmationCodeController.addListener(_validateInputs);
  }

  void _validateInputs(){
    setState(() {
      isButtonEnabled = confirmationCodeController.text.length == 4;
    });
  }

  @override
  void dispose() {
    confirmationCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          "Confirmar Email",
          style: TextStyle(
              fontSize: 20
          ),
        ),
        backgroundColor: Colors.white,
        border: null,

      ),

      child: Material(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.fromLTRB(25, 40, 25, 0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center, // Alinhamento horizontal
                children: [
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
                    child: const Text(
                      'Digite o código de confirmação enviado para o seu email',
                      style: TextStyle(
                          fontSize: 20
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      validator: (value) => _codeValidator(value),
                      controller: confirmationCodeController,
                      decoration: Utils.cupertinoInputStyle(hintText: "Code"),
                      keyboardType: TextInputType.number,
                      maxLength: 4,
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
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: CupertinoButton(
                      color: const Color.fromRGBO(126, 73, 255, 1),
                      disabledColor: const Color.fromRGBO(223, 219, 219, 1),

                      onPressed: isButtonEnabled ? () {
                        onSubmitForm();
                      } : null,
                      child: const Text('Enviar'),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: CupertinoButton(
                      padding: EdgeInsets.zero,
                      borderRadius: BorderRadius.zero,
                      onPressed: () {
                        _authenticationController.sendEmailConfirmation(widget.email);
                      },
                      child: const Text(
                        'Reenviar código',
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
        ),
      ),
    );
  }

  String? _codeValidator(String? email){
    if(email == null || email.isEmpty){
      return "O campo não pode estar vazio";
    }
    if(email.length != 4){
      return "O código é inválido";
    }
    return null;
  }


  onSubmitForm() async{
    if(!_formKey.currentState!.validate()){
      setState(() {_errorMessage = "Formulário Inválido";}); //check this later
      return;
    }
    try{
      await _authenticationController.confirmEmail(
          ConfirmEmail(
              email: widget.email,
              code: confirmationCodeController.value.text
          )
      );
      _addNewItemDialog(context);
    } on BadRequestException catch (e) {
      _errorMessage = 'Código Inválido';
      setState(() {});
    }catch(e){
      //Dialog com exception message
    }

  }

  void _addNewItemDialog(BuildContext context){
    showGeneralDialog(
      context: context,
      pageBuilder: (context, animation1, animation2) {
        return Container();
      },
      transitionBuilder: (context, a1, a2, widget){
        return AlertDialog(
          title: Text("Email Confirmado. Volte para realizar o Login"),
          actions: [
            CupertinoButton(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (BuildContext context) => const MyApp()),
                    (Route<dynamic> route) => false
              ), //root,
              child: Text("Prosseguir"),
            ),
          ],
        );
      }
    );
  }
}