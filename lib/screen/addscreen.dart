import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_crud/providerclass.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {

    var provider = Provider.of<ProviderClass>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: const Text( "Add User", style: TextStyle( color: Colors.white, fontWeight: FontWeight.w600, fontSize: 20),),
        backgroundColor: Colors.blue,centerTitle: true, elevation: 2,),

      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            // GestureDetector(
            //   onTap: () {
            //     provider.picImage(ImageSource.gallery);
            //   },
            //   child: Consumer<ProviderClass>(
            //     builder: (context, value, child) {
            //       return ClipRRect(borderRadius: BorderRadius.circular(60),
            //         child: value.selectedImages != null  ? Image.file( File(value.selectedImages!.path),  width: 120,  height: 120,  fit: BoxFit.cover,)
            //             : CircleAvatar(radius: 60, backgroundColor: Colors.grey[300],child: Icon( Icons.person, size: 60, color: Colors.grey[700])),
            //       );
            //     },
            //   ),
            // ),

            GestureDetector(
              onTap: () {
                showDialog( context: context, builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30),),
                      backgroundColor: Colors.white,
                      title: Center(
                        child: Text("Choose Image Source", style: TextStyle( fontSize: 18,  fontWeight: FontWeight.bold, color: Colors.black87,)),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: Icon(Icons.image, color: Colors.orange, size: 26),
                            title: Text("Gallery", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),),
                            onTap: () {
                              provider.picImage(ImageSource.gallery);
                              Navigator.pop(context);
                            },
                          ),
                          ListTile(
                            leading: Icon(Icons.camera_alt, color: Colors.blue, size: 26),
                            title: Text("Camera", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),),
                            onTap: () {
                              provider.picImage(ImageSource.camera);
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
                child: Consumer<ProviderClass>(
                  builder: (context, value, child) {
                    return ClipRRect(borderRadius: BorderRadius.circular(60),
                      child: value.selectedImages != null  ? Image.file( File(value.selectedImages!.path),  width: 120,  height: 120,  fit: BoxFit.cover,)
                          : CircleAvatar(radius: 60, backgroundColor: Colors.grey[300],child: Icon( Icons.person, size: 60, color: Colors.grey[700])),
                    );
                  },
                ),
              ),



             SizedBox(height: 20),

            TextField(controller: provider.nameController, decoration: InputDecoration(  hintText: "Enter name", border: OutlineInputBorder( borderRadius: BorderRadius.circular(15),),
              prefixIcon: const Icon(Icons.person ,color: Colors.indigo),)),

             SizedBox(height: 15),

            TextField(controller: provider.emailController, decoration: InputDecoration(  hintText: "Enter email", border: OutlineInputBorder( borderRadius: BorderRadius.circular(15),),
                prefixIcon: const Icon(Icons.email, color: Colors.indigo),)),

             SizedBox(height: 30),

            ElevatedButton(onPressed: () {
                if (provider.nameController.text.isEmpty || provider.emailController.text.isEmpty || provider.selectedImages == null) {
                  ScaffoldMessenger.of(context).showSnackBar( const SnackBar(content: Text("All fields are required"),  backgroundColor: Colors.red,));
                } else {
                  provider.insert();
                  ScaffoldMessenger.of(context).showSnackBar( const SnackBar(content: Text("successfully add user"),  backgroundColor: Colors.green,));
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text( "Add Data",style: TextStyle(color: Colors.white, fontSize: 16),),
            ),
          ],
        ),
      ),
    );
  }
}
