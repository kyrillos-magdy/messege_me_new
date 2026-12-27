import 'package:app_3_new/screens/welcom_screen.dart';
import 'package:material_ui/material_ui.dart';

import 'package:firebase_auth/firebase_auth.dart';

import '../../widgets/field_widget.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

final _firestore = FirebaseFirestore.instance;
late User signInUser; // this will give us email

class ChatScreen extends StatefulWidget {
  static const String route = "chat_screen";
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textEditingController = TextEditingController();
  final _auth = FirebaseAuth.instance;

  String? messageText; // this will give us text
  @override
  void initState() {
    getCurrentUser();
    super.initState();
  }

  void getCurrentUser() {
    try {
      final user = _auth.currentUser;

      if (user != null) {
        signInUser = user;
        debugPrint(signInUser.email);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  // get all messages by button press by future<querySnapshot>
  // void getMessages() async {
  //   final messages = await _firestore.collection('messages').get();
  //   for (var message in messages.docs) {
  //     print(message.data());
  //   }
  // }
  // get all messages by button press by stream < querySnapshot >
  // void messagesStream() async {
  //   await for (var snapshot in _firestore.collection('messages').snapshots()) {
  //     for (var message in snapshot.docs) {
  //       print(message.data());
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[900]!,
        title: Row(
          children: [
            Image.asset('assets/images/logo.png', height: 25),
            SizedBox(height: 10),
            Text('MessgaeMe'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              // messagesStream();
              _auth.signOut();
              Navigator.pushNamed(context, WelcomScreen.route);
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: GestureDetector(
          // HitTestBehavior يسمح الجيستشر بإستقبال
          // الضغطات على المساحت الشفافة والفارغة ايضا
          behavior: HitTestBehavior.translucent,
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MessageStreamBuilder(),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.orange, width: 2),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: FieldWidget(
                        controller: _textEditingController,
                        hintText: "Write Your message here..",
                        onChanged: (value) {
                          messageText = value;
                        },
                        inputBorder: false,
                      ),
                    ),
                    TextButton(
                      child: Text(
                        "send",
                        style: TextStyle(
                          color: Colors.blue[800],
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      onPressed: () {
                        _textEditingController.clear();
                        _firestore.collection("messages").add({
                          'text': messageText,
                          'sender': signInUser.email,
                          'time': FieldValue.serverTimestamp(),
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MessageStreamBuilder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore.collection('messages').orderBy("time").snapshots(),
      builder: (context, snapshot) {
        List<Widget> messageWidgets = [];
        if (!snapshot.hasData) {
          return Center(
            child: const CircularProgressIndicator.adaptive(
              backgroundColor: Colors.blue,
            ),
          );
        }
        final messages = snapshot.data!.docs.reversed;
        for (var message in messages) {
          final messageText = message.get('text');
          final messageSender = message.get('sender');
          final currentUser = signInUser.email;

          final messageWidget = MessageLine(
            isMe: (currentUser == messageSender) ? true : false,
            sender: messageSender,
            text: messageText,
          );
          messageWidgets.add(messageWidget);
        }
        return Expanded(
          child: ListView(
            reverse: true,
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            children: messageWidgets,
          ),
        );
      },
    );
  }
}

class MessageLine extends StatelessWidget {
  const MessageLine({
    super.key,
    required this.sender,
    required this.text,
    required this.isMe,
  });
  final String sender;
  final String text;
  final bool isMe;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(
            sender,
            style: TextStyle(fontSize: 12, color: Colors.yellow[900]),
          ),

          Material(
            borderRadius: BorderRadius.only(
              topRight: isMe ? Radius.zero : Radius.circular(30),
              topLeft: isMe ? Radius.circular(30) : Radius.zero,
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            elevation: 10,
            color: isMe ? Colors.blue[800] : Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 10.0,
                horizontal: 20,
              ),
              child: Text(
                "$text ",
                style: TextStyle(
                  fontSize: 15,
                  color: isMe ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
