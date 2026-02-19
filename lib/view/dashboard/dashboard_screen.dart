
import 'package:conceps_media_assignment/viewmodel/home_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../game/game_detail_screen.dart' show GameDetailScreen;
import '../widgets/banner_card.dart';
import '../widgets/category_item.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isLoading = true;

  String userName = "User";

  @override
  void initState() {
    super.initState();

    loadUserName();

    Future.microtask(() {
      Provider.of<HomeViewModel>(
        context,
        listen: false,
      ).fetchGames();
    });
  }


  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();

    await Future.delayed(const Duration(seconds: 2)); // optional demo delay

    setState(() {
      userName = prefs.getString('user_name') ?? "Guest";
      isLoading = false;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1B20),
      body: SafeArea(
        child: Consumer<HomeViewModel>(
          builder: (context, vm, _) {

            if (isLoading || vm.isLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFE6C35A),
                ),
              );
            }

            if (vm.error.isNotEmpty) {
              return Center(
                child: Text(
                  vm.error,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: 16),

                    /// 🔹 HEADER
                    Row(
                      children: [
                        const Icon(Icons.menu, color: Colors.white),
                        const SizedBox(width: 12),
                        const CircleAvatar(
                          radius: 20,
                          backgroundImage:
                          AssetImage("assets/images/profile.png"),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Welcome",
                              style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12),
                            ),
                            Text(
                              userName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6C35A),
                            borderRadius:
                            BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.account_balance_wallet,
                                  size: 16,
                                  color: Colors.black),
                              SizedBox(width: 4),
                              Text(
                                "₹200",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight:
                                    FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Welcome to\nGamerz Bank",
                      style: TextStyle(
                        color: Color(0xFFE6C35A),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "One wallet. Endless wins.",
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),

                    const SizedBox(height: 20),
                    SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: vm.games.length,
                        itemBuilder: (_, i) {

                          final game = vm.games[i];

                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: Column(
                              children: [

                                Container(
                                  height: 60,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                    BorderRadius.circular(12),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                          game.thumbnail),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 4),

                                SizedBox(
                                  width: 60,
                                  child: Text(
                                    game.title,
                                    maxLines: 1,
                                    overflow:
                                    TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const Center(
                      child: Text(
                        "Enter the World of GB",
                        style: TextStyle(
                            color: Color(0xFFE6C35A)),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const BannerCard(
                        image:
                        "assets/images/group-image.png"),
                    const SizedBox(height: 20),
                    /// 🔥 API DATA LIST
                    const Text(
                      "Live Games",
                      style: TextStyle(
                        color: Color(0xFFE6C35A),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GridView.builder(
                      itemCount: vm.games.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        mainAxisExtent: 170,   // ✅ THIS FIXES GREY SPACE
                      ),
                      itemBuilder: (_, i) {

                        final game = vm.games[i];

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    GameDetailScreen(game: game),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF2A2930),
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                ClipRRect(
                                  borderRadius:
                                  const BorderRadius.vertical(
                                    top: Radius.circular(12),
                                  ),
                                  child: Image.network(
                                    game.thumbnail,
                                    height: 120,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                Padding(
                                  padding:
                                  const EdgeInsets.all(8.0),
                                  child: Text(
                                    game.title,
                                    maxLines: 2,
                                    overflow:
                                    TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),


                  ],
                ),
              ),
            );
          },
        ),
      ),

    );
  }
}
