import 'package:flutter/material.dart';
import '../Colors/AppColor.dart';
import '../BarBottom/BarBottom.dart';
import '../Data/categories.dart';
import '../Data/courses.dart';
import '../Icons/IconsApp.dart';
import '../widgets/categoryCard.dart';
import '../widgets/courseCard.dart';

class LearningProgramingApp extends StatelessWidget {
  const LearningProgramingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Learn To Grow',
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: AppColor.bgScaffold,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int selectedCategoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BarBottom(),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SizedBox(height: 20),

                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.bgicon_Menu,
                        ),
                        child: Icon(
                          IconsApp.menu_InHeader,
                          color: AppColor.icon_Menu,
                          size: 30,
                        ),
                      ),
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "LEARN TO GROW",
                          style: TextStyle(
                            color: AppColor.text_LEARNTOGROW,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Omar's Workspace",
                          style: TextStyle(
                            color: AppColor.text_Omaris_Workspace,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),

                    GestureDetector(
                      onTap: () {},
                      child: Stack(
                        children: [
                          Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(.05),
                            ),
                            child: Icon(
                              IconsApp.school_InHeader,
                              color: AppColor.bgicon_School,
                              size: 30,
                            ),
                          ),

                          Positioned(
                            right: 0,
                            child: Container(
                              height: 24,
                              width: 24,
                              decoration: const BoxDecoration(
                                color: Colors.orange,
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Text(
                                  "2",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 35),

                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Hey Omar, ",
                        style: TextStyle(
                          color: AppColor.text_HeyOmar,
                          fontSize: 34,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextSpan(
                        text: "Good Afternoon!",
                        style: TextStyle(
                          color: AppColor.text_GoodAfternoon,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                // SEARCH
                TextField(
                  style: TextStyle(
                    color: AppColor.text_InSearch,
                    fontSize: 18,
                  ),
                  decoration: InputDecoration(
                    hintText: "Search courses...",
                    hintStyle: TextStyle(
                      color: AppColor.text_Searchcourses,
                    ),

                    prefixIcon: const Icon(
                      Icons.search,
                      color: Colors.deepPurpleAccent,
                    ),

                    filled: true,
                    fillColor: AppColor.bg_Search,

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: BorderSide(
                        color: AppColor.Edges_TextSerach,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: const BorderSide(
                        color: Colors.deepPurpleAccent,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 35),

                // ALL CATEGORIES
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "All Categories",
                        style: TextStyle(
                          color: AppColor.text_AllCategories,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "See All",
                        style: TextStyle(
                          color: AppColor.text_SeeAll,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 25),

                // CATEGORY LIST
                SizedBox(
                  height: 90,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategoryIndex = index;
                          });
                        },

                        child: categoryCard(
                          title: categories[index]["title"],
                          icon: categories[index]["icon"],
                          isSelected:
                          selectedCategoryIndex == index,
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 40),

                // POPULAR COURSES
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "Popular Courses",
                        style: TextStyle(
                          color: AppColor.text_PopularCourses,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "See All",
                        style: TextStyle(
                          color: AppColor.text_SeeAll,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 25),

                // COURSES LIST
                ListView.separated(
                  itemCount: courses.length,
                  shrinkWrap: true,

                  physics: NeverScrollableScrollPhysics(),

                  separatorBuilder: (context, index) => SizedBox(height: 20),

                  itemBuilder: (context, index) {
                    final course = courses[index];

                    return GestureDetector(
                      onTap: () {},

                      child: courseCard(
                        title: course["title"],
                        subtitle: course["subtitle"],
                        lessons: course["lessons"],
                        duration: course["duration"],
                        rating: course["rating"],
                        icon: course["icon"],
                        color: course["color"],
                      ),
                    );
                  },
                ),

                SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
