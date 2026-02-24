import 'package:app_report_city_problems/controller/authentication_controller.dart';
import 'package:app_report_city_problems/controller/form_controller.dart';
import 'package:app_report_city_problems/exception/bad_request_exception.dart';
import 'package:app_report_city_problems/model/user.dart';
import 'package:app_report_city_problems/validators/auth_validator.dart';
import 'package:app_report_city_problems/validators/generic_validator.dart';
import 'package:app_report_city_problems/view/auth/email_confirmation.dart';
import 'package:app_report_city_problems/view/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {

  final _formKey = GlobalKey<FormState>();

  DateTime _dateTime = DateTime(DateTime.now().year - 10, DateTime.now().month, DateTime.now().day);
  int? _selecCityValue;
  int? _selecNeighborhoodValue;
  String? _errorMessage;
  bool isFirstPasswordVisible = false;
  bool isSecondPasswordVisible = false;

  TextEditingController dateFieldController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController cpfController = TextEditingController();
  TextEditingController nicknameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController repeatPasswordController = TextEditingController();
  TextEditingController inviteController = TextEditingController();

  List<DropdownMenuItem<int>> neighborhoodList = [];
  List<DropdownMenuItem<int>> cityList = [];


  final FormController _formController = FormController();

  final AuthenticationController _authenticationController = AuthenticationController();

  Widget _datePicker(){
    return SizedBox(
      height: 180,
      child: CupertinoDatePicker(
        mode: CupertinoDatePickerMode.date,
        dateOrder: DatePickerDateOrder.dmy,
        maximumYear: DateTime.now().year - 10, //add const of that
        initialDateTime: _dateTime,
        onDateTimeChanged: (date){
          setState(() {
            _dateTime = date;
          });
        }
      ),
    );
  }

  @override
  void initState(){
    super.initState();
    _fetchCityList();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          "Cadastro",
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
            padding: EdgeInsets.fromLTRB(50, 0, 50, 0),
            child:Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      validator: (String? value) => GenericValidator.presentRequiredStringValidator(value),
                      controller: nameController,
                      decoration: Utils.cupertinoInputStyle(hintText: "Nome Completo")
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(0, 10, 0, 0),
                    child: Text(
                      "Tenha certeza de colocar o mesmo nome que o seu documento de Identidade",
                      style: TextStyle(
                          fontSize: 15,
                          color: Color.fromRGBO(200, 197, 197, 1)
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      validator: (value) => AuthValidator.cpfValidator(value),
                      controller: cpfController,
                      decoration: Utils.cupertinoInputStyle(hintText: "CPF")
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      validator: (String? value) => GenericValidator.presentRequiredStringValidator(value),
                      decoration: Utils.cupertinoInputStyle(hintText: "dd/mm/yyyy", icon:CupertinoIcons.calendar),
                      readOnly: true,
                      controller: dateFieldController,
                      onTap: (){
                        Utils.showDatePicker(context, child: _datePicker(), onClicked: _onCloseDatePicker);
                      },
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      validator: (String? value) => GenericValidator.presentRequiredStringValidator(value),
                      controller: nicknameController,
                      decoration: Utils.cupertinoInputStyle(hintText: "Apelido"),
                    ),
                  ),
                  const Padding(
                    padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Selecione Primeiro a sua Cidade:",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 15,
                          color: Color.fromRGBO(200, 197, 197, 1),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                    child: Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<int>(
                            validator: (int? value) => GenericValidator.presentRequiredSelectValidator(value),
                            value: _selecCityValue,
                            items:const [
                              DropdownMenuItem(
                                value: 1,
                                child: Text("João Pessoa"),
                              )
                            ],
                            onChanged: (value) async {
                              neighborhoodList = await _formController.getNeighborhoodList(value);
                              _selecCityValue = value;
                              setState(() {});
                            },
                            decoration: const InputDecoration(
                              labelText: "Cidade",
                            ),
                          ),
                        ),
                        Padding(padding: const EdgeInsets.fromLTRB(20, 0, 0, 0),),
                        Expanded(
                          child: DropdownButtonFormField<int>(
                            validator: (int? value) => GenericValidator.presentRequiredSelectValidator(value),
                            value: _selecNeighborhoodValue,
                            isExpanded: true,
                            items: neighborhoodList,
                            onChanged: (value) { setState(() {
                                _selecNeighborhoodValue = value;
                              });
                            },
                            decoration: InputDecoration(
                              labelText: "Bairro",
                              enabled: _selecCityValue != null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      validator: (String? value) => AuthValidator.emailValidator(value),
                      controller: emailController,
                      decoration: Utils.cupertinoInputStyle(hintText: "Email"),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      validator: (value) => AuthValidator.passwordValidator(value),
                      controller: passwordController,
                      decoration: Utils.cupertinoPasswordStyle(changeVisibility: () => changePasswordVisibility(first: true), isPasswordVisible: isFirstPasswordVisible),
                      obscureText: !isFirstPasswordVisible,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      validator: (value) => AuthValidator.repeatPasswordValidator(passwordController.value.text, value),
                      controller: repeatPasswordController,
                      decoration: Utils.cupertinoPasswordStyle(changeVisibility:  () => changePasswordVisibility(first: false), isPasswordVisible: isSecondPasswordVisible),
                      obscureText: !isSecondPasswordVisible,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      validator: (String? value) => AuthValidator.invite(value),
                      controller: inviteController,
                      decoration: Utils.cupertinoInputStyle(hintText: "Código De convite", icon: CupertinoIcons.info_circle_fill),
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

                      child: Text('Cadastre-se'),
                      color: Color.fromRGBO(126, 73, 255, 1),
                      disabledColor: Color.fromRGBO(223, 219, 219, 1),
                      onPressed: () => _onSubmitForm(),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: CupertinoButton(
                      padding: EdgeInsets.zero,
                      borderRadius: BorderRadius.zero,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Já Possuo Cadastro',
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

  _onSubmitForm() async{
    if (!_formKey.currentState!.validate()) {
      return;
    }

    var user = User(
      cpf: cpfController.value.text,
      email: emailController.value.text,
      password: passwordController.value.text,
      fullName: nameController.value.text,
      nickname: nicknameController.value.text,
      birthDate: dateFieldController.value.text,
      cityId: _selecCityValue,
      neighborhoodId: _selecNeighborhoodValue,
      inviteCode: inviteController.value.text,
    );

    try{
      await _authenticationController.register(user);
      _registerSuccessDialog(context);
    }on BadRequestException catch (e){
      _errorMessage = e.toString();
      setState(() {});
    } catch(e){
      _errorMessage = 'Erro ao enviar formulário';
      setState(() {});
    }
  }

  void _fetchCityList() async {
    cityList = await _formController.getCityList();
    setState(() {});
  }

  changePasswordVisibility({required bool first}){

    if(first){
      isFirstPasswordVisible = !isFirstPasswordVisible;
    }else{
      isSecondPasswordVisible = !isSecondPasswordVisible;
    }
    setState(() {});
  }

  void _onCloseDatePicker(){
    dateFieldController.text = Utils.formatDateAsDDMMYYYY(_dateTime);
    Navigator.of(context, rootNavigator: true).pop();
  }


  void _registerSuccessDialog(BuildContext context){
    showGeneralDialog(
        context: context,
        pageBuilder: (context, animation1, animation2) {
          return Container();
        },
        transitionBuilder: (context, a1, a2, widget){
          return AlertDialog(
            title: Text("Cadastro realizado com sucesso!"),
            actions: [
              Container(
                margin: EdgeInsets.fromLTRB(0, 15, 0, 0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                        context,
                        CupertinoPageRoute(builder: (context) => EmailConfirmation(email: emailController.value.text))); //root
                  },
                  child: Text("Confirmar Email"),
                ),
              ),
            ],
            content:Container(
              child: Text("Verifique seu Email para ativar a sua conta!"),
            ),
          );
        }
    );
  }
}