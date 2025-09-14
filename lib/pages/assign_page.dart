import 'package:flutter/material.dart';

class AssignPage extends StatefulWidget {
  const AssignPage({super.key});

  @override
  State<AssignPage> createState() => _AssignPageState();
}

class _AssignPageState extends State<AssignPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _drawerAnimationController;

  @override
  void initState() {
    super.initState();
    _drawerAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    _drawerAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                floating: true,
                snap: true,
                pinned: false,
                elevation: 0,
                backgroundColor: Colors.white,
                shadowColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                toolbarHeight: 70,
                automaticallyImplyLeading: false,
                title: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Image.asset(
                          'assets/icons/menu_dot.png',
                          width: 24,
                          height: 24,
                        ),
                        onPressed: () {
                          Future.delayed(const Duration(milliseconds: 200), () {
                            // ignore: use_build_context_synchronously
                            Scaffold.of(context).openDrawer();
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          "Search collections, gallery",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ),
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.grey[400],
                        child: ClipOval(
                          child: Image.asset(
                            'assets/icons/people.png',
                            width: 20,
                            height: 20,
                            fit: BoxFit.cover,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverTabBarDelegate(
                  TabBar(
                    tabs: const [
                      Tab(text: 'Galleries'),
                      Tab(text: 'Repositories'),
                    ],
                    indicatorColor: const Color.fromARGB(255, 116, 47, 47),
                    labelColor: const Color.fromARGB(255, 107, 53, 53),
                    unselectedLabelColor: Color.fromARGB(255, 41, 41, 41),
                    indicatorSize: TabBarIndicatorSize.label,
                    labelStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                    unselectedLabelStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              ListView(
                children: const [
                  ListTile(
                    leading: Icon(Icons.folder, color: Colors.blue),
                    title: Text('Chapter 3'),
                    subtitle: Text('08/28 - 189 KB - This Device'),
                  ),
                  ListTile(
                    leading: Icon(Icons.folder, color: Colors.blue),
                    title: Text('Chapter 3'),
                    subtitle: Text('08/24 - 189 KB - This Device'),
                  ),
                  ListTile(
                    leading: Icon(Icons.volume_up, color: Colors.grey),
                    title: Text('Chapter 3'),
                    subtitle: Text('Received files from SDCard'),
                  ),
                  ListTile(
                    leading: Icon(Icons.link, color: Colors.blue),
                    title: Text(
                      "Bloom's Taxonomy of Educational Objectives - Cente...",
                    ),
                    subtitle: Text('08/19 - 1.4 MB - This Device'),
                  ),
                  ListTile(
                    leading: Icon(Icons.picture_as_pdf, color: Colors.red),
                    title: Text(
                      'instructionalstrategiesforsocialstudies-240809005544-19157...',
                    ),
                    subtitle: Text('08/17 - 1.7 MB - Download'),
                  ),
                  ListTile(
                    leading: Icon(Icons.folder, color: Colors.blue),
                    title: Text('Document(7)-WPS Office'),
                    subtitle: Text('08/17 - 21.1 MB - My Cloud'),
                  ),
                  ListTile(
                    leading: Icon(Icons.folder, color: Colors.blue),
                    title: Text('Format-for-Handouts-Report'),
                    subtitle: Text('08/17 - 25 KB - This Device'),
                  ),
                  ListTile(
                    leading: Icon(Icons.link, color: Colors.blue),
                    title: Text(
                      'Instructional strategies for Social Studies .PPTX',
                    ),
                    subtitle: Text('08/16 - 4.1 MB - This Device'),
                  ),
                  // ... (other ListTiles as in your original code)
                ],
              ),
              const Center(child: Text('No starred items')),
            ],
          ),
        ),
      ),
    );
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _SliverTabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final isPinned = shrinkOffset > 0;

    return Container(
      color: Colors.white,
      child: AnimatedPadding(
        padding: EdgeInsets.only(top: isPinned ? 0.0 : 0.0),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: Row(
          children: [
            Expanded(child: tabBar),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset(
                    'assets/icons/save.png',
                    width: 19,
                    height: 19,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset(
                    'assets/icons/edit.png',
                    width: 22,
                    height: 22,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset(
                    'assets/icons/trash.png',
                    width: 23,
                    height: 23,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {},
                  child: Image.asset(
                    'assets/icons/filter.png',
                    width: 25,
                    height: 25,
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) => false;
}
