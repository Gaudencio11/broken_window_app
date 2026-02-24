import 'package:app_report_city_problems/controller/form_controller.dart';
import 'package:app_report_city_problems/controller/post_controller.dart';
import 'package:app_report_city_problems/exception/connection_exception.dart';
import 'package:app_report_city_problems/exception/internal_server_exception.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/main.dart';
import 'package:app_report_city_problems/model/post.dart';
import 'package:app_report_city_problems/service/form_service.dart';
import 'package:app_report_city_problems/utils/location_handler.dart';
import 'package:app_report_city_problems/validators/generic_validator.dart';
import 'package:app_report_city_problems/view/post/choose_location_map.dart';
import 'package:app_report_city_problems/view/widgets/alerts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:app_report_city_problems/view/utils.dart';
import 'package:app_report_city_problems/view/home/home.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'dart:io';


class EditPost extends StatefulWidget {
  final Post post;
  //final Future<File?> image; //testar depois

  const EditPost({super.key, required this.post, });

  @override
  State<EditPost> createState() => _EditPostState();
}

class _EditPostState extends State<EditPost> {

  //helper, cut then late
  final defaultLocation = const LatLng(-7.119523, -34.842475);
  LatLng? _position;

  DateTime _dateTime = DateTime.now();
  int? _selecProblemValue;

  String? _errorMessage;
  String _buttonText = "Editar";
  bool _isLoading = false;

  final _formKey = GlobalKey<FormState>();
  TextEditingController dateFieldController =  TextEditingController();
  TextEditingController addressFieldController =  TextEditingController();
  TextEditingController descriptionFieldController =  TextEditingController();

  final FormService formService = FormService();

  final PostController _postController = PostController();
  final FormController _formController = FormController();

  Future<List<DropdownMenuItem<int>>>? _problemTypeFuture;

  late Post _post;
  Future<File>? _file;
  bool _hasChangedFile = false;
  XFile? _pickedImage;

  @override
  initState(){
    super.initState();
    _post = widget.post;
    _fetchFile();
    _initPost();
    _problemTypeFuture = _formController.getProblemTypeList();
  }

  void _fetchFile() async{
    try{
      _file = _postController.downloadImage(_post.imagePath!);
      setState(() {});
    }catch(e){
      _file = null;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Editar Postagem",
          style: TextStyle(
              fontSize: 20
          ),
        ),
        backgroundColor: Colors.white,
        border: null,

      ),

      child: Material(
        color: Colors.white,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView( /*move this from here*/
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(50, 40, 50, 40),
                  child:
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FutureBuilder<File>(
                          future: _file,
                          builder: (BuildContext context, AsyncSnapshot<File> snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return const Center(child: CircularProgressIndicator());  // Show loading while waiting for the file
                            } else {
                               /*return Image.file(
                                File(snapshot.data!.path),
                                fit: BoxFit.cover,
                                height: 170,
                                width: 100,
                              );*/
                              _pickedImage = (snapshot.hasData || snapshot.hasError) ? XFile(snapshot.data!.path) : null;
                              return FormField<XFile>(
                                validator: (value) => GenericValidator.presentRequiredImageValidator(_pickedImage),
                                builder: (FormFieldState<XFile> field) {
                                  return Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.fromLTRB(0, 0, 0, 10),
                                        child: _pickedImage == null
                                          ? DottedBorder(
                                            borderType: BorderType.RRect,
                                            radius: Radius.circular(12),
                                            padding: const EdgeInsets.symmetric(vertical: 50.0, horizontal: 50),
                                            dashPattern: [8],
                                            color: Colors.grey,
                                            strokeWidth: 1,
                                            child: TextButton.icon (
                                              onPressed: ()=> pickImage(),
                                              label: Text("Enviar imagem"),
                                              icon: Icon(CupertinoIcons.upload_circle),
                                            ),
                                          )
                                          : Column(
                                            children: [
                                              SizedBox(
                                                height: 200,
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(20.0), // Set the radius here
                                                  child: Align(
                                                    alignment: Alignment.center,
                                                    child: Image.file(
                                                      File(_pickedImage!.path),
                                                      fit: BoxFit.fill
                                                    )
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                child: TextButton.icon (
                                                  onPressed: ()=> pickImage(),
                                                  label: Text("Trocar Imagem"),
                                                  icon: Icon(CupertinoIcons.arrow_counterclockwise),
                                                ),
                                              ),
                                            ],
                                          )
                                      ),
                                      if(field.hasError)
                                        Text(
                                          field.errorText ?? '',
                                          style: TextStyle(color: Colors.red[900]),
                                        ),
                                    ],
                                  );
                                },
                              );
                            } /*else {
                              return const Center(child:Icon(Icons.camera_alt_outlined));  // Handle the case where the file is null
                            }*/
                          },
                        ),

                        FutureBuilder<List<DropdownMenuItem<int>>>(
                          future: _problemTypeFuture,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return DropdownButtonFormField<int>(
                                onChanged: (int? value) {  },
                                decoration: const InputDecoration(
                                  labelText: "Carregando Tipo de Problema ...",
                                  enabled: false,
                                ),
                                items: const [],
                              );
                            } else {
                              return Flexible(
                                child: DropdownButtonFormField<int>(
                                  value: _selecProblemValue,
                                  validator: (int? value) => GenericValidator.presentRequiredSelectValidator(value),
                                  dropdownColor: Colors.white,
                                  onChanged: (int? value) {
                                    _selecProblemValue = value;
                                  },
                                  decoration: const InputDecoration(
                                    labelText: "Tipo de Problema",
                                  ),
                                  style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.black
                                  ),
                                  items: snapshot.data,
                                ),
                              );
                            }
                          },
                        ),

                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: Row(
                            children: [
                              Flexible(
                                flex: 6,
                                child: TextFormField(
                                  readOnly: false,//true,
                                  controller: addressFieldController,
                                  validator: (String? value) => GenericValidator.addressValidator(value, _position),
                                  decoration: Utils.cupertinoInputStyle(hintText: "Endereço"),
                                  style: const TextStyle(
                                    fontSize: 12
                                  ),
                                  enabled: false,
                                ),
                              ),
                              Padding(padding: const EdgeInsets.fromLTRB(20, 0, 0, 0),),
                              Flexible(
                                flex: 2,
                                fit: FlexFit.tight,
                                child: CupertinoButton(
                                  padding: EdgeInsets.zero,
                                  alignment: Alignment.center,
                                  color:  Colors.orange[400],
                                  onPressed: () async{

                                    LatLng? coordinates  = await Navigator.of(context, rootNavigator: true).push(
                                      CupertinoPageRoute(builder: (context) => ChooseLocationMap(initialPosition:  _position)),
                                    );

                                    if(coordinates == null){
                                      return;
                                    }
                                    _position = coordinates;
                                    _setAddress(coordinates);
                                    setState(() {});
                                  },
                                  child: Icon(CupertinoIcons.map),
                                )
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: TextFormField(
                            minLines: 3,
                            maxLines: 5,
                            controller: descriptionFieldController,
                            validator: (String? value) => GenericValidator.presentRequiredStringValidator(value),
                            decoration: Utils.cupertinoInputStyle(hintText:"Descrição")
                          ),
                        ),
                
                        Container(
                          padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: TextFormField(
                            validator: (String? value) => GenericValidator.presentRequiredStringValidator(value),
                            decoration: Utils.cupertinoInputStyle(hintText: "dd/mm/yyyy", icon: CupertinoIcons.calendar),
                            readOnly: true,
                            controller: dateFieldController,
                            onTap: (){
                              Utils.showDatePicker(context, child: _datePicker(), onClicked: _onCloseDatePicker);
                            },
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
                          padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: SizedBox(
                            width: double.infinity,
                            child: CupertinoButton(

                              padding: const EdgeInsets.symmetric(vertical: 16),
                              minSize: 0,

                              color: Colors.orange[400],
                              disabledColor: const Color.fromRGBO(223, 219, 219, 1),

                              onPressed: _isLoading ? null : () async {
                                await _onSubmitForm();
                              },

                              child: Text(_buttonText),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: CupertinoButton(
                            padding: EdgeInsets.zero,
                            borderRadius: BorderRadius.zero,
                            onPressed: () {
                              (context.findAncestorStateOfType<HomeState>())?.navigateToTab(1);
                            },
                            child: const Text(
                              'Cancelar',
                              style: TextStyle(
                                fontSize: 15,
                                color: Color.fromRGBO(240, 108, 93, 1),
                              ),
                            ),
                          ),
                        ),
                        if (_isLoading)
                          const Center(
                            child: CupertinoActivityIndicator(
                              radius: 20.0, // Size of the loading spinner
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _initPost() async{

    _selecProblemValue = _post.problemTypeId;
    addressFieldController.text = _post.address;
    _position = LatLng(double.parse(_post.latitude), double.parse(_post.longitude)); //move this to post maybe
    descriptionFieldController.text = _post.description;


    _dateTime = DateTime.parse(_post.date);
    dateFieldController.text = Utils.formatDateAsDDMMYYYY(_dateTime);

    setState(() {});
  }

  _onSubmitForm() async {
    if(!_formKey.currentState!.validate()){
      return;
    }

    setState(() {
      _isLoading = true;
      _buttonText = "Enviando Alterações...";
      _errorMessage = null;
    });


    try{
      String? imagePath = _hasChangedFile ? await _postController.uploadImage(_pickedImage) : _post.imagePath;

      var post = Post(
        id: _post.id,
        imagePath: imagePath,
        problemTypeId: _selecProblemValue ?? 0,
        description: descriptionFieldController.value.text,
        latitude: _position!.latitude.toString(),
        longitude: _position!.longitude.toString(),
        address: addressFieldController.value.text,
        date: dateFieldController.value.text,
      );

      var submited = await _postController.updatePost(post);

      setState(() {
        _errorMessage = null;
        _isLoading = false;
        _buttonText = "Editar";
      });
      _onSubmitDialog();
      return;

    } on UnauthorizedException catch(e){
      Alerts.expiredUserSession(context);
    }on ConnectionException catch(e){
      Alerts.generalDialog(context, e.message);
    }on InternalServerException catch(e){
      Alerts.generalDialog(context, e.message);
    }

    setState(() {
      _errorMessage = null;
      _isLoading = false;
      _buttonText = "Editar";
    });
  }

  Widget _datePicker(){
    return SizedBox(
      height: 180,
      child: CupertinoDatePicker(
          mode: CupertinoDatePickerMode.date,
          dateOrder: DatePickerDateOrder.dmy,
          use24hFormat: true,
          maximumDate: DateTime.now(),
          initialDateTime: _dateTime,
          onDateTimeChanged: (DateTime date){
            setState(() {
              _dateTime = date;
            });
          }
      ),
    );
  }
  void _onCloseDatePicker(){
    dateFieldController.text = Utils.formatDateAsDDMMYYYY(_dateTime);
    Navigator.of(context, rootNavigator: true).pop();
  }

  _setAddress(LatLng? position) async{
    if(position == null) return;
    addressFieldController.text  =  await LocationHandler.getAddressFromLatLng(position);
  }

  void _resetForm() {/*Maybe not needed*/
    _pickedImage = null;
    _selecProblemValue = null;
    addressFieldController.clear();
    descriptionFieldController.clear();
    dateFieldController.clear();
  }

  void _onSubmitDialog(){
    showGeneralDialog(
        context: context,
        pageBuilder: (context, animation1, animation2) {
          return Container();
        },
        transitionBuilder: (context, a1, a2, widget){
          return AlertDialog(
            backgroundColor: Colors.white,
            title: Text("Postagem Alterada com Sucesso!"),
            actions: [
              Container(
                margin: EdgeInsets.fromLTRB(0, 15, 0, 0),
                child: ElevatedButton(
                  onPressed: () {
                    //Navigator.of(context).pop();
                    _resetForm();
                    Navigator.of(context).popUntil((route) => route.isFirst);
                    //Navigator.pop(context);
                  },
                  child: Text("OK"),
                ),
              ),
            ],
          );
        }
    );
  }

  pickImage() async{
    final picker = ImagePicker();
    _file = picker.pickImage(source: ImageSource.gallery).then((xfile) {
      _hasChangedFile = true;
      return (xfile != null) ?  File(xfile.path) : File('');
    });
    setState(() {});
  }
}