import 'package:flutter/material.dart';
class ContactList extends StatelessWidget {

  final List<Map<String,String>> contacts;

  const ContactList({
    super.key, required this.contacts,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: contacts.length,
        itemBuilder: (context,index){
          final contact=contacts[index];
          return Card(
            color: Colors.blueGrey[50],
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage('https://www.shutterstock.com/image-vector/default-avatar-profile-icon-social-600nw-1677509740.jpg'),
              ),
              trailing: Icon(Icons.call,color: Colors.blue,),
              title: Text(contact['name']!,style: TextStyle(
                  color: Colors.red,
                  fontSize: 18,
                  fontWeight: FontWeight.bold
              ),),
              subtitle: Text(contact['number']!,style: TextStyle(
                  fontSize: 17
              ),),
            ),
          );
        });
  }
}