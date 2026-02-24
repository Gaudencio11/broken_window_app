import 'package:app_report_city_problems/service/form_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class FormController{


  FormService _formService = FormService();

  Future<List<DropdownMenuItem<int>>> getNeighborhoodList(int? cityId) async {

    try{
      Response response = await _formService.neighborhoodList(cityId);
      return _generateDropdownMenuItems(response.data);
    }catch(e){
      return [];
    }
  }

  Future<List<DropdownMenuItem<int>>> getProblemTypeList() async {

    try{
      Response response = await _formService.problemTypeList();
      return _generateDropdownMenuItems(response.data);
    }catch(e){
      return [];
    }
  }

  Future<List<DropdownMenuItem<int>>> getCityList() async {

    try{
      Response response = await _formService.cityList();
      return _generateDropdownMenuItems(response.data);
    }catch(e){
      return [];
    }
  }




  List<DropdownMenuItem<int>> _generateDropdownMenuItems(data){
    List<DropdownMenuItem<int>> dropdownMenuItemList = [];

    for(var item in data){
      dropdownMenuItemList.add(
          DropdownMenuItem(
            value: item["id"],
            child: Text(item["name"]),
          )
      );
    }
    return dropdownMenuItemList;

  }
}