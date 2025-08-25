import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_crud/providerclass.dart';
import 'package:sqlite_crud/screen/addscreen.dart';
import 'package:sqlite_crud/screen/updatescreen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ProviderClass>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text( "All Users",  style: TextStyle(   color: Colors.white, fontWeight: FontWeight.w600, fontSize: 20)),
        backgroundColor: Colors.green, centerTitle: true,  elevation: 2,),

      body: Column(
        children: [
          Expanded(
            child: Consumer<ProviderClass>(
              builder: (context, value, child) {
                if (value.dataList.isEmpty) {
                  return const Center(
                    child: Text("No Users Found", style: TextStyle(fontSize: 18, color: Colors.grey),),
                  );
                }

                return ListView.builder(
                  padding:  EdgeInsets.all(12),
                  itemCount: value.dataList.length,
                  itemBuilder: (context, index) {
                    var data = value.dataList[index];
                    return Card(
                      color: Colors.white,
                      elevation: 3,
                      margin:  EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        contentPadding:  EdgeInsets.symmetric(horizontal: 16, vertical: 10),

                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(40),
                          child: data["image"] != null  ? Image.file( File(data["image"]), width: 50,    height: 50,  fit: BoxFit.cover,)
                              : CircleAvatar(radius: 25,  backgroundColor: Colors.grey[300],child: const Icon(Icons.person,size: 30, color: Colors.grey),),
                        ),

                        title: Text(data["name"], style: const TextStyle(fontSize: 16,fontWeight: FontWeight.w600, color: Colors.black87),),
                        subtitle: Text( data["email"],  style: const TextStyle(fontSize: 14, color: Colors.black54),),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon:  Icon(Icons.edit, color: Colors.blue),
                              onPressed: () {
                                Navigator.push( context, MaterialPageRoute( builder: (context) => UpdateScreen(data: data)));
                              },
                            ),
                            IconButton(
                              icon:  Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                provider.delete(data["id"]);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(onPressed: () {
         provider.clearField();
          Navigator.push( context,  MaterialPageRoute(builder: (context) =>  AddScreen()),);
        },backgroundColor: Colors.green,
        child:  Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}