

import 'package:flutter/material.dart';

class NotesOperationPage extends StatelessWidget {

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Notes Page"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 27),
        child: Column(
          children: [
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(21),
                ),
                hintText: "Enter title here...",
                labelText: "Title",
              ),
              /*errorBuilder: (context, error){
                return Container();
              },*/
            ),
            SizedBox(height: 18,),
            TextFormField(
              controller: descriptionController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(21)
                ),
                hintText: "Enter the description here",
                labelText: "Description",
                alignLabelWithHint: true
              ),
              maxLines: 9,
            ),
            Expanded(child: SizedBox(height: 9,)),
            Container(
              alignment: Alignment(0, 0),
              height: 63,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(21)
              ),
              child: Text("Add", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w400, color: Colors.white),),
            )
          ],
        ),
      ),
    );
  }
}
