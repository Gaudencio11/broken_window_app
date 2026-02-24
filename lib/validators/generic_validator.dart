import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';

class GenericValidator{

  //validators:
  static String? presentRequiredStringValidator(String? value){
    return value == null || value.isEmpty ? "O campo não pode estar vazio" : null;
  }
  static String? presentRequiredSelectValidator(int? value){
    return value == null || value == 0 ? "O campo não pode estar vazio" : null;
  }
  static String? presentRequiredImageValidator(XFile? value){
    return value == null ? "Selecione uma Imagem" : null;
  }

  static String? addressValidator(String? address, LatLng? position){

    String? validator = GenericValidator.presentRequiredStringValidator(address);
    if(validator != null) {return validator;}

    if(position == null){
      return "Informe a localização";
    }
    return null;
  }

}