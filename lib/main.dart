
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_crud/providerclass.dart';
import 'package:sqlite_crud/screen/profilescreen.dart';

void main(){
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => ProviderClass(),)
    ],child: MaterialApp(home: ProfileScreen(),debugShowCheckedModeBanner: false,),)
  );
}