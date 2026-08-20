import 'package:flutter/material.dart';

class ListChatPage extends StatelessWidget {
  ListChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> list_chat = [
      {
        'name': 'Nike Official',
        'message': 'Hi, welcome to our store',
        'time': '12:30',
        'avatar': 'assets/images/avatar/nike.png',
      },
      {
        'name': 'Expander',
        'message': 'Hi, welcome to our store',
        'time': '01:30',
        'avatar': 'assets/images/avatar/xpander.png',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'List Chat',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.blue,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.blue),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 19.0, vertical: 8.0),
        color: Colors.white,
        child: Column(
          children: [
            Row(
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Semua',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Belum dibaca',
                    style: TextStyle(
                      color: Colors.blue
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: list_chat.length,
                itemBuilder: (context, index) {
                  final chat = list_chat[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(chat['avatar']!),
                      radius: 25,
                    ),
                    title: Text(
                      chat['name']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    subtitle: Text(
                      chat['message']!,
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          chat['time']!,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12
                          ),
                        ),
                        if(index == 0)
                        Container(
                          margin: EdgeInsets.only(top: 5),
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle
                          ),
                          child: Text(
                            "1",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                        )
                      ],
                    ),
                    onTap: () {
                      Navigator.pushNamed(context, 'DetailChatPage');
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
