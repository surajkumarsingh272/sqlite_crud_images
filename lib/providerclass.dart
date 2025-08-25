import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sqlite_crud/dbhelper.dart';

class ProviderClass with ChangeNotifier{

  ProviderClass(){
    view();
  }
  var nameController=TextEditingController();
  var emailController=TextEditingController();


  List<Map<String,dynamic>> dataList=[];
  XFile?selectedImages;

  void insert()async{
    var data={"name":nameController.text,"email":emailController.text,"image":selectedImages?.path};
    await DbHelper.insertData(data);
    view();
    clearField();
    notifyListeners();
  }

  void view()async{
    var data=await DbHelper.viewData();
    if(data!=null){
      dataList.clear();
      dataList.addAll(data);
      notifyListeners();
    }
  }

  void delete(int id)async{
    await DbHelper.deleteData(id);
    view();
  }

  void update(int id)async{
    var data={"name":nameController.text,"email":emailController.text,"image":selectedImages?.path};
    await DbHelper.updateData(id,data);
    view();
    clearField();
  }

  void clearField(){
    nameController.clear();
    emailController.clear();
    selectedImages=null;
  }

  Future<void> picImage(ImageSource source)async{
     selectedImages=await ImagePicker().pickImage(source: source);
     notifyListeners();
  }

}