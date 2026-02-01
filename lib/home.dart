import 'package:contact_list/widget/contact_list.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> myContacts = [
      {"name": "Hasan", "number": "0187777777"},
      {"name": "Ferdous", "number": "01725693726"},
      {"name": "Rafi", "number": "01725693727"},
      {"name": "Hasan", "number": "0187777777"},
      {"name": "Hasan", "number": "0187777777"},
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        title: Text('Contact List',style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold
        ),),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(

              children: [
                SizedBox(height: 10,),

                TextFormField(
                  
                  decoration: InputDecoration(
                    hintText: 'Enter the name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5)
                    )
                  ),

                ),
                SizedBox(height: 10,),
                TextFormField(
                  decoration: InputDecoration(
                      hintText: 'Enter the number',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5)
                      )
                  ),

                ),
                SizedBox(height: 10,),
                SizedBox(
                  width: 400,

                    child: ElevatedButton(onPressed: (){}, child: Text('Add'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0.3)
                        )

                      ),
                    )
                ),

                ContactList(contacts:myContacts)
                

              ],
            ),
          ),
        ),
      ),
    );
  }
}


