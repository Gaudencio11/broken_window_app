import 'package:app_report_city_problems/controller/form_controller.dart';
import 'package:app_report_city_problems/controller/user_controller.dart';
import 'package:app_report_city_problems/exception/connection_exception.dart';
import 'package:app_report_city_problems/exception/internal_server_exception.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/model/user.dart';
import 'package:app_report_city_problems/validators/generic_validator.dart';
import 'package:app_report_city_problems/view/utils.dart';
import 'package:app_report_city_problems/view/widgets/alerts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class EditProfile extends StatefulWidget {

  User user;

  EditProfile({super.key, required this.user});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController dateFieldController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController nicknameController = TextEditingController();

  bool _isLoading = false;
  String? _errorMessage;
  int? _selecCityValue;
  int? _selecNeighborhoodValue;
  List<DropdownMenuItem<int>> neighborhoodList = [];
  List<DropdownMenuItem<int>> cityList = [];
  late DateTime _dateTime;

  final UserController _userController = UserController();
  final FormController _formController = FormController();

  late User _user;

  @override
  void initState() {
    super.initState();
    _fetchCityList();
    _initUser();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Editar suas Informações",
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
            padding: const EdgeInsets.fromLTRB(50, 50, 50, 0),
            child:Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                        enabled: false,
                        initialValue: "CPF ${_user.cpf}",
                        decoration: Utils.cupertinoInputStyle(hintText: "CPF")
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: TextFormField(
                      style: TextStyle(fontSize: 12),
                        enabled: false,
                        initialValue: "E-mail ${_user.email}",
                        decoration: Utils.cupertinoInputStyle(hintText: "Email")
                    ),
                  ),
                  const Padding(
                    padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Nome completo:",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  TextFormField(
                      validator: (String? value) => GenericValidator.presentRequiredStringValidator(value),
                      controller: nameController,
                      decoration: Utils.cupertinoInputStyle(hintText: "Nome Completo")
                  ),
                  const Padding(
                    padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Data de nascimento:",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  TextFormField(
                    validator: (String? value) => GenericValidator.presentRequiredStringValidator(value),
                    decoration: Utils.cupertinoInputStyle(hintText: "dd/mm/yyyy", icon:CupertinoIcons.calendar),
                    readOnly: true,
                    controller: dateFieldController,
                    onTap: (){
                      Utils.showDatePicker(context, child: _datePicker(), onClicked: _onCloseDatePicker);
                    },
                  ),
                  const Padding(
                    padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Apelido:",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  TextFormField(
                    validator: (String? value) => GenericValidator.presentRequiredStringValidator(value),
                    controller: nicknameController,
                    decoration: Utils.cupertinoInputStyle(hintText: "Apelido"),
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
                          color: Colors.grey,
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
                            onChanged: (value) {
                              setState(() {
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
                  const SizedBox(height: 30,),
                  CupertinoButton(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    color: Colors.orange[400],
                    disabledColor: Color.fromRGBO(223, 219, 219, 1),
                    onPressed: _isLoading ? null : () => _onSubmitForm(),
                    child: const Text('Atualizar Cadastro'),
                  ),
                  const SizedBox(height: 15,),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    borderRadius: BorderRadius.zero,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Cancelar',
                      style: TextStyle(
                        fontSize: 15,
                        color: Color.fromRGBO(126, 73, 255, 1),
                      ),
                    ),
                  ),
                  if (_isLoading)
                    const Center(
                      child: CupertinoActivityIndicator(
                        radius: 20.0, // Size of the loading spinner
                      ),
                    ),
                  const SizedBox(height: 20,),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _initUser() async{

    _user = widget.user;
    _dateTime = (_user.birthDate != null) ?  DateTime.parse(_user.birthDate!) : DateTime(DateTime.now().year - 10, DateTime.now().month, DateTime.now().day);

    nameController.text = _user.fullName ?? '';
    dateFieldController.text = Utils.formatDateAsDDMMYYYY(_dateTime);
    nicknameController.text = _user.nickname ?? '';

    _selecCityValue = _user.cityId;
    neighborhoodList = await _formController.getNeighborhoodList(_selecCityValue);
    _selecNeighborhoodValue = _user.neighborhoodId;

    setState(() {});
  }

  _onSubmitForm() async{
    if (!_formKey.currentState!.validate()) {
      return;
    }

    var user = User(
      fullName: nameController.value.text,
      nickname: nicknameController.value.text,
      birthDate: dateFieldController.value.text,
      cityId: _selecCityValue,
      neighborhoodId: _selecNeighborhoodValue,
    );

    setState(() {
      _isLoading = true;
    });

    try{

      await _userController.updateUser(user);

    }on UnauthorizedException catch(e){
      Alerts.expiredUserSession(context);
    }on ConnectionException catch(e){
      Alerts.generalDialog(context, e.message);
    }on InternalServerException catch(e){
      Alerts.generalDialog(context, e.message);
    }

    setState(() {
      _isLoading = false;
    });

    _successDialog(context);
  }

  void _fetchCityList() async {
    cityList = await _formController.getCityList();
    setState(() {});
  }

  void _onCloseDatePicker(){
    dateFieldController.text = Utils.formatDateAsDDMMYYYY(_dateTime);
    Navigator.of(context, rootNavigator: true).pop();
  }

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

  void _successDialog(BuildContext context){
    showGeneralDialog(
        context: context,
        pageBuilder: (context, animation1, animation2) {
          return Container();
        },
        transitionBuilder: (context, a1, a2, widget){
          return AlertDialog(
            title: Text("Usuário alterado com sucesso!"),
            actions: [
              Container(
                margin: EdgeInsets.fromLTRB(0, 15, 0, 0),
                child: ElevatedButton(
                  onPressed: () {Navigator.of(context, rootNavigator: true).pop();},
                  child: Text("OK"),
                ),
              ),
            ],
          );
        }
    );
  }

}