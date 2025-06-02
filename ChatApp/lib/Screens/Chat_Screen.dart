import 'package:chatapp/Models/message_Model.dart';
import 'package:chatapp/Widgets/Chat_Bubble.dart';
import 'package:chatapp/Widgets/Friend_Chat_Bubble.dart';
import 'package:chatapp/costants.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  static String id = "chatScreen";

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessagesCollection,
  );
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    var userEmail = ModalRoute.of(context)!.settings.arguments;
    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy(kCreatedAt, descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<MessageModel> messagesList = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            messagesList.add(MessageModel.fromjson(snapshot.data!.docs[i]));
          }
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              backgroundColor: kPrimaryColor,
              automaticallyImplyLeading: false,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(kLogo, height: 50),
                  Text("Scholar Chat", style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: scrollController,
                    itemCount: messagesList.length,
                    itemBuilder:
                        (context, index) =>
                            messagesList[index].id == userEmail
                                ? chatBubble(text: messagesList[index])
                                : FriendChatBubble(text: messagesList[index]),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(16),
                  child: TextField(
                    controller: controller, // Add this line
                    onSubmitted: (data) {
                      _sendMessage(id: userEmail);
                    },
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () => _sendMessage(id: userEmail),
                        icon: Icon(Icons.send),
                      ),
                      hintText: "Send Message",
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blue),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(),
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Text("");
        }
      },
    );
  }

  void _sendMessage({id}) {
    if (controller.text.isNotEmpty) {
      messages.add({
        kMessage: controller.text,
        kCreatedAt: DateTime.now(),
        kId: id,
      });

      controller.clear();

      scrollController.animateTo(
        0,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    }
  }
}
