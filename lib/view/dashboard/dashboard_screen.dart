
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/banner_card.dart';
import '../widgets/category_item.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  String userName = "User";

  @override
  void initState() {
    super.initState();
    loadUserName();
  }

  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('user_name') ?? "Guest";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1B20),
      body: SafeArea(
        child: SingleChildScrollView(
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

                const SizedBox(height: 30),

                /// 🔹 TITLE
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

                /// 🔹 CATEGORY LIST
                SizedBox(
                  height: 90,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      CategoryItem(
                          image: "assets/images/card.png",
                          title: "Card"),
                      CategoryItem(
                          image: "assets/images/sports.png",
                          title: "Sports"),
                      CategoryItem(
                          image: "assets/images/lottery.png",
                          title: "Lottery"),
                      CategoryItem(
                          image: "assets/images/casino.png",
                          title: "Casino"),
                      CategoryItem(
                          image: "assets/images/horse.png",
                          title: "Horse"),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                /// 🔹 BIG BANNER
                const BannerCard(
                    image:
                    "assets/images/cricket_banner.png"),

                const SizedBox(height: 20),

                const Center(
                  child: Text(
                    "Enter the World of GB",
                    style: TextStyle(
                        color: Color(0xFFE6C35A)),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔹 RUMMY BANNER
                const BannerCard(
                    image:
                    "assets/images/rummy_banner.png"),

                const SizedBox(height: 20),

                /// 🔹 TWO SMALL CARDS
                Row(
                  children: const [
                    Expanded(
                      child: BannerCard(
                        image:
                        "assets/images/cricket_small.png",
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: BannerCard(
                        image:
                        "assets/images/lottery_small.png",
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// 🔹 HORSE BANNER
                const BannerCard(
                    image:
                    "assets/images/horse_banner.png"),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
