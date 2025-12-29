import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<String> profilePosts = [
    'https://www.shutterstock.com/image-photo/porto-portugal-11-15-2024-600nw-2547123911.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGODPKUlm9SC7HsvAUS4UdOsbR9fD9lp4XHw&s',
    'https://upload.wikimedia.org/wikipedia/commons/thumb/7/73/David_Beckham_UNICEF_%28cropped2%29.jpg/250px-David_Beckham_UNICEF_%28cropped2%29.jpg',
    'https://i.guim.co.uk/img/static/sys-images/Football/Pix/pictures/2008/11/19/1227111450020/Argentina-manager-Diego-M-002.jpg?width=465&dpr=1&s=none&crop=none',
    'https://assets.realmadrid.com/is/image/realmadrid/1330603286208?Mobile&fit=wrap&wid=312',
    'https://platform.managingmadrid.com/wp-content/uploads/sites/103/chorus/uploads/chorus_asset/file/19956916/1182096373.jpg.jpg?quality=90&strip=all&crop=2.05625%2C0%2C95.8875%2C100&w=2400',
  ];

  Widget _buildStatColumn(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: widget.isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: widget.isDarkMode ? Colors.white70 : Colors.black54,
          ),
        ),
      ],
    );
  }

  void _showMenuBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: widget.isDarkMode ? Colors.grey[900] : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.logout, color: Colors.red),
                title: Text('Log out', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: widget.isDarkMode ? Colors.black : Colors.white,
        appBar: AppBar(
          backgroundColor: widget.isDarkMode ? Colors.black : Colors.white,
          title: Text(
            "Neymar",
            style: TextStyle(
              color: widget.isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          centerTitle: false,
          actions: [
            IconButton(
              icon: Icon(
                Icons.add_box_outlined,
                color: widget.isDarkMode ? Colors.white : Colors.black,
              ),
              onPressed: widget.onThemeChanged,
            ),
            SizedBox(width: 10),
            IconButton(
              icon: Icon(
                Icons.menu,
                color: widget.isDarkMode ? Colors.white : Colors.black,
              ),
              onPressed: _showMenuBottomSheet,
            ),
            SizedBox(width: 5),
          ],
        ),
        body: ListView(
          children: [
            // Profile header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGODPKUlm9SC7HsvAUS4UdOsbR9fD9lp4XHw&s',
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildStatColumn('42', 'Posts'),
                            _buildStatColumn('1.2K', 'Followers'),
                            _buildStatColumn('856', 'Following'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Neymar Junior',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: widget.isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '⚽ Professional Footballer\n🇧🇷 Brazil\n✨ Living my dream',
                    style: TextStyle(
                      fontSize: 14,
                      color: widget.isDarkMode ? Colors.white70 : Colors.black,
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: widget.isDarkMode
                                  ? Colors.white
                                  : Colors.grey[300]!,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Edit Profile',
                            style: TextStyle(
                              color: widget.isDarkMode
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: widget.isDarkMode
                                ? Colors.white
                                : Colors.grey[300]!,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          minimumSize: Size(40, 36),
                        ),
                        child: Icon(
                          Icons.person_add_outlined,
                          color: widget.isDarkMode
                              ? Colors.white
                              : Colors.black,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  // Story highlights
                  Container(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        final highlights = [
                          'Football',
                          'Goals',
                          'Family',
                          'Travel',
                        ];
                        final images = [
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGODPKUlm9SC7HsvAUS4UdOsbR9fD9lp4XHw&s',
                          'https://www.shutterstock.com/image-photo/porto-portugal-11-15-2024-600nw-2547123911.jpg',
                          'https://upload.wikimedia.org/wikipedia/commons/thumb/7/73/David_Beckham_UNICEF_%28cropped2%29.jpg/250px-David_Beckham_UNICEF_%28cropped2%29.jpg',
                          'https://platform.managingmadrid.com/wp-content/uploads/sites/103/chorus/uploads/chorus_asset/file/19956916/1182096373.jpg.jpg?quality=90&strip=all&crop=2.05625%2C0%2C95.8875%2C100&w=2400',
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: Column(
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: widget.isDarkMode
                                        ? Colors.white
                                        : Colors.grey[300]!,
                                    width: 2,
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundImage: NetworkImage(images[index]),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                highlights[index],
                                style: TextStyle(
                                  fontSize: 12,
                                  color: widget.isDarkMode
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              height: 1,
              color: widget.isDarkMode ? Colors.white30 : Colors.grey,
            ),
            // Posts grid
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemCount: profilePosts.length,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(profilePosts[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
