import 'package:flutter/material.dart';

class Profilepage extends StatelessWidget {
  const Profilepage({super.key});

  @override
  Widget build(BuildContext context) {
    final url =
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQyuTGxfts4VHgw2_Eiw-q89GAoD8HcjbINCDu2rgHfqA&s=10";
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Profile", style: TextStyle(color: Colors.deepOrange)),
        actions: [
          Icon(Icons.notifications_none_sharp, color: Colors.deepOrange),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        leading: Icon(Icons.menu, color: Colors.deepOrange),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(url),

                          fit: BoxFit.cover,
                        ),
                        shape: BoxShape.circle,
                        // color: Colors.amber,
                        border: Border.all(width: 3, color: Colors.deepOrange),
                      ),
                    ),
                    Positioned(
                      child: Container(
                        width: 50,
                        height: 50,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.deepOrange,
                          border: Border.all(
                            width: 3,
                            color: Colors.deepOrange,
                          ),
                        ),
                        child: Icon(
                          Icons.note_alt_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // title
            Text(
              "Flutter Student",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            ),
            Text(
              "Flutter Developer",
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 16),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                history(12, "Trips"),
                history(12, "Trips"),
                history(12, "Trips"),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: .8,
                color: Colors.white,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildProfileOp(
                      Icon(Icons.person, color: Colors.white),
                      "Personnal Information",
                    ),
                    Divider(
                      color: Colors.grey.withValues(alpha: .3),
                      height: 1,
                    ),
                    _buildProfileOp(
                      Icon(Icons.favorite_border_outlined, color: Colors.white),
                      "Favorite Place",
                    ),
                    Divider(
                      color: Colors.grey.withValues(alpha: .3),
                      height: 1,
                    ),
                    _buildProfileOp(
                      Icon(Icons.settings, color: Colors.white),
                      "Settings",
                    ),
                    Divider(
                      color: Colors.grey.withValues(alpha: .3),
                      height: 1,
                    ),
                    _buildProfileOp(
                      Icon(Icons.abc, color: Colors.white),
                      "About",
                    ),
                    Divider(
                      color: Colors.grey.withValues(alpha: .3),
                      height: 1,
                    ),
                    _buildProfileOp(
                      Icon(Icons.question_mark_sharp, color: Colors.white),
                      "Help",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOp(Icon emoji, String title) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.deepOrange.shade400,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(8),
        ),
        child: emoji,
      ),
      title: Text(title),
      trailing: Icon(Icons.arrow_forward_ios_outlined, size: 16),
    );
  }

  Widget history(int time, String topic) {
    return Container(
      width: 115,
      height: 90,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: .1), blurRadius: 10),
        ],
        color: Colors.white,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time.toString(),
            style: TextStyle(
              fontSize: 26,
              color: Colors.deepOrange,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(topic),
        ],
      ),
    );
  }
}
