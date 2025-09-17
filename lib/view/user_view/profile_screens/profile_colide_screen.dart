import 'package:flutter/material.dart';
import 'package:picspileapp/view/user_view/profile_screens/sectoions/followers_section.dart';
import 'package:picspileapp/view/user_view/profile_screens/sectoions/following_section.dart';
import 'package:picspileapp/view/user_view/profile_screens/sectoions/posts_section.dart';

class ProfilrColideScreen extends StatefulWidget {
  const ProfilrColideScreen({super.key});

  @override
  State<ProfilrColideScreen> createState() => _ProfilrColideScreenState();
}

class _ProfilrColideScreenState extends State<ProfilrColideScreen>
    with TickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  // ✅ Profile Header
                  Card(
                    elevation: 10,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // top row (username + menu)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Row(
                                children: [
                                  Text(
                                    "david.william",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Icon(Icons.keyboard_arrow_down),
                                ],
                              ),
                              Icon(Icons.menu),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // profile + name row
                          Row(
                            children: [
                              Stack(
                                children: [
                                  const CircleAvatar(
                                    radius: 40,
                                    backgroundImage: AssetImage(
                                      'images/image 3.png',
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: CircleAvatar(
                                      radius: 14,
                                      backgroundColor: Colors.pink,
                                      child: const Icon(
                                        Icons.edit,
                                        size: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 16),
                              const Row(
                                children: [
                                  Text(
                                    "David William",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(Icons.edit, size: 18),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // stats row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: const [
                              _ProfileStat(count: "33", label: "Posts"),
                              _ProfileStat(count: "743", label: "Followers"),
                              _ProfileStat(count: "1,043", label: "Following"),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // indicator line
                          Align(
                            alignment: Alignment.center,
                            child: Container(
                              height: 4,
                              width: 50,
                              decoration: BoxDecoration(
                                color: Colors.pink,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _SliverTabBarDelegate(
                TabBar(
                  controller: tabController,
                  labelColor: Colors.black,
                  indicatorColor: Colors.pink,
                  tabs: const [
                    Tab(text: "Posts"),
                    Tab(text: "Followers"),
                    Tab(text: "Following"),
                  ],
                ),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: tabController,
          children: [
            const PostsSection(),
            FollowersSection(),
            FollowingSection(),
          ],
        ),
      ),
    );
  }
}

// ✅ Reusable profile stat widget
class _ProfileStat extends StatelessWidget {
  final String count;
  final String label;
  const _ProfileStat({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }
}

// ✅ Custom SliverTabBar delegate
class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _SliverTabBarDelegate(this.tabBar);

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) {
    return false;
  }
}
