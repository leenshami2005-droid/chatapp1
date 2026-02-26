import 'package:chat_app/constans.dart';
import 'package:chat_app/widgets/chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:chat_app/models/message.dart';

class ChatPage extends StatelessWidget {
  static String id = "chatpage";
  TextEditingController controller = TextEditingController();
  final scrollcontroller = ScrollController();

  CollectionReference messages = FirebaseFirestore.instance.collection(
    kmessagecollection,
  );
  @override
  Widget build(BuildContext context) {
    var email = ModalRoute.of(context)!.settings.arguments;
    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy("created at", descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<Message> messageslist = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            messageslist.add(Message.fromjson(snapshot.data!.docs[i]));
          }

          return Scaffold(
            appBar: AppBar(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(klogo, height: 40),
                  Text("scholar chat"),
                ],
              ),
              centerTitle: true,
              automaticallyImplyLeading: false,
              backgroundColor: kprimaryColor,
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: scrollcontroller,
                    itemCount: messageslist.length,
                    itemBuilder: (context, index) {
                      return ((messageslist[index].id == email)
                          ? chat_bubble(message: messageslist[index])
                          : chat_bubbleforfriend(message: messageslist[index]));
                    },
                  ),
                ),

                Padding(
                  padding: EdgeInsets.all(10),
                  child: TextField(
                    controller: controller,
                    onSubmitted: (data) {
                      scrollcontroller.animateTo(
                        0,
                        duration: Duration(milliseconds: 300),
                        curve: Curves.bounceOut,
                      );
                      messages.add({
                        kmessage: data,
                        "created at": DateTime.now(),
                        "id": email,
                      });
                      controller.clear();
                    },
                    decoration: InputDecoration(
                      hint: Text("type your message here"),
                      suffixIcon: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.send),
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: kprimaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: kprimaryColor),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Text("loading");
        }
      },
    );
  }
}
