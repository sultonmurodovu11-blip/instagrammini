// home_screen.dart
import 'package:facebook/profile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool isDarkMode = false;
  TextEditingController _searchController = TextEditingController();
  TextEditingController _commentController = TextEditingController();

  // Har bir post uchun like holati
  List<bool> postLikes = [false, false, false];
  List<int> likeCounts = [1234, 856, 2341];

  // Har bir post uchun commentlar
  List<List<Map<String, String>>> postComments = [
    [
      {'username': 'leomessi', 'comment': 'Amazing! 🔥'},
      {'username': 'neymarjr', 'comment': 'Legend! ⚽'},
    ],
    [
      {'username': 'cristiano', 'comment': 'Great skill! 💪'},
    ],
    [
      {'username': 'mosalah', 'comment': 'Keep it up! 👏'},
    ],
  ];

  // Users - Search bo'limi uchun
  final List<Map<String, String>> users = [
    {
      'name': 'Cristiano Ronaldo',
      'username': 'cristiano',
      'image':
          'https://assets.realmadrid.com/is/image/realmadrid/1330603286208?Mobile&fit=wrap&wid=312',
      'followers': '500M',
    },
    {
      'name': 'Lionel Messi',
      'username': 'leomessi',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b4/Lionel-Messi-Argentina-2022-FIFA-World-Cup_%28cropped%29.jpg/250px-Lionel-Messi-Argentina-2022-FIFA-World-Cup_%28cropped%29.jpg',
      'followers': '480M',
    },
    {
      'name': 'Neymar Jr',
      'username': 'neymarjr',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGODPKUlm9SC7HsvAUS4UdOsbR9fD9lp4XHw&s',
      'followers': '220M',
    },
    {
      'name': 'David Beckham',
      'username': 'davidbeckham',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/7/73/David_Beckham_UNICEF_%28cropped2%29.jpg/250px-David_Beckham_UNICEF_%28cropped2%29.jpg',
      'followers': '85M',
    },
    {
      'name': 'Kylian Mbappé',
      'username': 'k.mbappe',
      'image':
          "https://pictures.tribuna.com/image/7ae9a47e-0f10-4fec-b5ad-613a42059401?width=1920&quality=70",
      'followers': '110M',
    },
    {
      'name': 'Ronaldinho',
      'username': 'ronaldinho',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQI5FKTRY9SNgq9hAGJyF7DBML3nhSaz3eHJQ&s',
      'followers': '68M',
    },
    {
      'name': 'Zlatan Ibrahimović',
      'username': 'iamzlatanibrahimovic',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/7/77/Zlatan_Ibrahimovic_2021.jpg/250px-Zlatan_Ibrahimovic_2021.jpg',
      'followers': '62M',
    },
    {
      'name': 'Mohamed Salah',
      'username': 'mosalah',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Mohamed_Salah_2018.jpg/250px-Mohamed_Salah_2018.jpg',
      'followers': '62M',
    },
    {
      'name': 'Paul Pogba',
      'username': 'paulpogba',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b6/Paul_Pogba_2018.jpg/250px-Paul_Pogba_2018.jpg',
      'followers': '58M',
    },
    {
      'name': 'Sergio Ramos',
      'username': 'sergioramos',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/8/88/Sergio_Ramos_2019.jpg/250px-Sergio_Ramos_2019.jpg',
      'followers': '56M',
    },
  ];

  // Stories - Home sahifa uchun
  final List<Map<String, String>> stories = [
    {
      'image':
          'https://assets.realmadrid.com/is/image/realmadrid/1330603286208?Mobile&fit=wrap&wid=312',
      'name': 'Ronaldo',
    },
    {
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b4/Lionel-Messi-Argentina-2022-FIFA-World-Cup_%28cropped%29.jpg/250px-Lionel-Messi-Argentina-2022-FIFA-World-Cup_%28cropped%29.jpg',
      'name': 'Messi',
    },
    {
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGODPKUlm9SC7HsvAUS4UdOsbR9fD9lp4XHw&s',
      'name': 'Neymar',
    },
    {
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/7/73/David_Beckham_UNICEF_%28cropped2%29.jpg/250px-David_Beckham_UNICEF_%28cropped2%29.jpg',
      'name': 'Beckham',
    },
    {
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/5/54/Kylian_Mbapp%C3%A9_2018.jpg/250px-Kylian_Mbapp%C3%A9_2018.jpg',
      'name': 'Mbappé',
    },
    {
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQI5FKTRY9SNgq9hAGJyF7DBML3nhSaz3eHJQ&s',
      'name': 'Ronaldinho',
    },
    {
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/7/77/Zlatan_Ibrahimovic_2021.jpg/250px-Zlatan_Ibrahimovic_2021.jpg',
      'name': 'Zlatan',
    },
    {
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Mohamed_Salah_2018.jpg/250px-Mohamed_Salah_2018.jpg',
      'name': 'Salah',
    },
    {
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b6/Paul_Pogba_2018.jpg/250px-Paul_Pogba_2018.jpg',
      'name': 'Pogba',
    },
    {
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/8/88/Sergio_Ramos_2019.jpg/250px-Sergio_Ramos_2019.jpg',
      'name': 'Ramos',
    },
  ];

  final List<Map<String, String>> posts = [
    {
      'username': 'Ronaldo',
      'userImage':
          'https://assets.realmadrid.com/is/image/realmadrid/1330603286208?Mobile&fit=wrap&wid=312',
      'postImage':
          'https://www.shutterstock.com/image-photo/porto-portugal-11-15-2024-600nw-2547123911.jpg',
      'caption': 'Great game today! 🔥⚽',
    },
    {
      'username': 'Ronaldinho',
      'userImage':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQI5FKTRY9SNgq9hAGJyF7DBML3nhSaz3eHJQ&s',
      'postImage':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQI5FKTRY9SNgq9hAGJyF7DBML3nhSaz3eHJQ&s',
      'caption': 'Football is life! 🎯',
    },
    {
      'username': 'David Beckham',
      'userImage':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/7/73/David_Beckham_UNICEF_%28cropped2%29.jpg/250px-David_Beckham_UNICEF_%28cropped2%29.jpg',
      'postImage':
          'https://upload.wikimedia.org/wikipedia/commons/thumb/7/73/David_Beckham_UNICEF_%28cropped2%29.jpg/250px-David_Beckham_UNICEF_%28cropped2%29.jpg',
      'caption': 'Training hard 💪',
    },
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _toggleDarkMode() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  void _showCommentSheet(int postIndex) {
    Color textColor = isDarkMode ? Colors.white : Colors.black;
    Color bgColor = isDarkMode ? Colors.grey[900]! : Colors.white;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.7,
                child: Column(
                  children: [
                    // Header
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isDarkMode
                                ? Colors.grey[800]!
                                : Colors.grey[300]!,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Comments',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close, color: textColor),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                    // Comments list
                    Expanded(
                      child: ListView.builder(
                        itemCount: postComments[postIndex].length,
                        itemBuilder: (context, index) {
                          final comment = postComments[postIndex][index];
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  backgroundImage: NetworkImage(
                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGODPKUlm9SC7HsvAUS4UdOsbR9fD9lp4XHw&s',
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      RichText(
                                        text: TextSpan(
                                          style: TextStyle(color: textColor),
                                          children: [
                                            TextSpan(
                                              text: '${comment['username']} ',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                            TextSpan(
                                              text: comment['comment']!,
                                              style: TextStyle(fontSize: 14),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        '2h ago',
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.favorite_border,
                                  size: 18,
                                  color: textColor,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    // Comment input
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: isDarkMode
                                ? Colors.grey[800]!
                                : Colors.grey[300]!,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundImage: NetworkImage(
                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGODPKUlm9SC7HsvAUS4UdOsbR9fD9lp4XHw&s',
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _commentController,
                              style: TextStyle(color: textColor),
                              decoration: InputDecoration(
                                hintText: 'Add a comment...',
                                hintStyle: TextStyle(color: Colors.grey),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              if (_commentController.text.trim().isNotEmpty) {
                                setState(() {
                                  postComments[postIndex].add({
                                    'username': 'your_username',
                                    'comment': _commentController.text.trim(),
                                  });
                                });
                                setModalState(() {});
                                _commentController.clear();
                              }
                            },
                            child: Text(
                              'Post',
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Color textColor = isDarkMode ? Colors.white : Colors.black;
    Color bgColor = isDarkMode ? Colors.black : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: _selectedIndex == 0
          ? AppBar(
              backgroundColor: bgColor,
              elevation: 0,
              title: Row(
                children: [
                  Text(
                    "Instagram",
                    style: GoogleFonts.grandHotel(
                      fontSize: 40,
                      color: textColor,
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down, color: textColor),
                ],
              ),
              centerTitle: false,
              actions: [
                Stack(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.favorite_border,
                        color: textColor,
                        size: 28,
                      ),
                      onPressed: () {},
                    ),
                    Positioned(
                      right: 6,
                      top: 6,
                      child: CircleAvatar(
                        radius: 7,
                        backgroundColor: Colors.red,
                        child: Text(
                          '3',
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(Icons.send_outlined, color: textColor, size: 28),
                  onPressed: () {},
                ),
              ],
            )
          : _selectedIndex == 1
          ? AppBar(
              backgroundColor: bgColor,
              elevation: 0,
              title: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: _searchController,
                  style: TextStyle(color: textColor),
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            )
          : null,
      body: _selectedIndex == 0
          ? ListView(
              children: [
                // Stories
                Container(
                  height: 120,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: stories.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 35,
                                    backgroundColor: isDarkMode
                                        ? Colors.grey[800]
                                        : Colors.grey[300],
                                    backgroundImage: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGODPKUlm9SC7HsvAUS4UdOsbR9fD9lp4XHw&s",
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: CircleAvatar(
                                      radius: 12,
                                      backgroundColor: bgColor,
                                      child: Icon(
                                        Icons.add_circle,
                                        color: Colors.blue,
                                        size: 22,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Your story",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: textColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      final story = stories[index - 1];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.purple,
                                    Colors.orange,
                                    Colors.pink,
                                  ],
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 32,
                                backgroundColor: bgColor,
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundImage: NetworkImage(
                                    story['image']!,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              story['name']!,
                              style: TextStyle(fontSize: 12, color: textColor),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Divider(
                  height: 1,
                  thickness: 0.5,
                  color: isDarkMode ? Colors.grey : Colors.grey[300],
                ),
                // Posts
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundImage: NetworkImage(
                                  post['userImage']!,
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                post['username']!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: textColor,
                                ),
                              ),
                              Spacer(),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'Follow',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Icon(Icons.more_vert, size: 20, color: textColor),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onDoubleTap: () {
                            setState(() {
                              if (!postLikes[index]) {
                                postLikes[index] = true;
                                likeCounts[index]++;
                              }
                            });
                          },
                          child: Container(
                            width: double.infinity,
                            height: 400,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(post['postImage']!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    postLikes[index] = !postLikes[index];
                                    if (postLikes[index]) {
                                      likeCounts[index]++;
                                    } else {
                                      likeCounts[index]--;
                                    }
                                  });
                                },
                                icon: Icon(
                                  postLikes[index]
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: postLikes[index]
                                      ? Colors.red
                                      : textColor,
                                  size: 28,
                                ),
                              ),
                              IconButton(
                                onPressed: () => _showCommentSheet(index),
                                icon: Icon(
                                  Icons.chat_bubble_outline,
                                  size: 26,
                                  color: textColor,
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.send_outlined,
                                  size: 26,
                                  color: textColor,
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.bookmark_border,
                                  size: 26,
                                  color: textColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Text(
                            '${likeCounts[index]} likes',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: textColor,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 5,
                          ),
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(color: textColor, fontSize: 14),
                              children: [
                                TextSpan(
                                  text: '${post['username']} ',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                TextSpan(text: post['caption']!),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _showCommentSheet(index),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 5,
                            ),
                            child: Text(
                              'View all ${postComments[index].length} comments',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 5,
                          ),
                          child: Text(
                            '2 hours ago',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                      ],
                    );
                  },
                ),
              ],
            )
          : _selectedIndex == 1
          ? ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(user['image']!),
                  ),
                  title: Text(
                    user['name']!,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: textColor,
                    ),
                  ),
                  subtitle: Text(
                    user['username']!,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                  trailing: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Follow',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                );
              },
            )
          : _selectedIndex == 4
          ? ProfileScreen(
              isDarkMode: isDarkMode,
              onThemeChanged: _toggleDarkMode,
            )
          : Center(
              child: Text(
                'Coming soon...',
                style: TextStyle(fontSize: 18, color: textColor),
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: bgColor,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: isDarkMode ? Colors.white : Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 30), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, size: 30),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              icon: Icon(Icons.add_box_outlined, size: 30),
              onPressed: () {},
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie_outlined, size: 30),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 14,
              backgroundImage: NetworkImage(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGODPKUlm9SC7HsvAUS4UdOsbR9fD9lp4XHw&s',
              ),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
