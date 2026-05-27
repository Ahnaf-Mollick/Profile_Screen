import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isPostsSelected = true;
  bool isReelsSelected = false;
  bool isTaggedSelected = false;
  bool isRepostSelected = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54,
      appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.add, color: Colors.white),
              SizedBox(width: 8),
              Text('avoymollick250',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              SizedBox(width: 7),
              Icon(
                Icons.menu,
                color: Colors.white,
              ),
            ],
          )),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10.0, vertical: 5.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        "assets/profile_pic.jpg",
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Avoy Mollick",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                      SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("104\nPosts",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 16)),
                          SizedBox(width: 20),
                          Text("714\nFollowers",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 16)),
                          SizedBox(width: 20),
                          Text("1268\nFollowing",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 5),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 2.0, horizontal: 8.0),
                child: Text(
                    "Just being normal is the most abnormal thing nowadays 😑",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Row(
                  children: [
                    Container(
                      height: 30,
                      width: MediaQuery.of(context).size.width / 2 - 45,
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        border: Border.all(color: Colors.white12, width: 1.5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                          child: Text("Edit profile",
                              style: TextStyle(
                                  color: Colors.white, fontSize: 14))),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      height: 30,
                      width: MediaQuery.of(context).size.width / 2 - 45,
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        border: Border.all(color: Colors.white12, width: 1.5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                          child: Text("Share profile",
                              style: TextStyle(
                                  color: Colors.white, fontSize: 14))),
                    ),
                    SizedBox(width: 10),
                    Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        border: Border.all(color: Colors.white12, width: 1.5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                          child: Icon(Icons.person_add,
                              color: Colors.white, size: 16)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              border:
                                  Border.all(color: Colors.white, width: 1.5),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: const Icon(Icons.add,
                                color: Colors.white, size: 40),
                          ),
                          const Text("New",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 16)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              border:
                                  Border.all(color: Colors.white, width: 1.5),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: Image.asset("assets/story.jpg",
                                  fit: BoxFit.cover),
                            ),
                          ),
                          const Text("goaty😎",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 16)),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        InkWell(
                          child: const Icon(Icons.grid_on,
                              color: Colors.white, size: 28),
                          onTap: () {
                            setState(() {
                              isPostsSelected = true;
                              isReelsSelected = false;
                              isTaggedSelected = false;
                              isRepostSelected = false;
                            });
                          },
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        if (isPostsSelected == true)
                          Container(
                            height: 3,
                            width: 40,
                            color: Colors.white,
                          )
                      ],
                    ),
                    Column(
                      children: [
                        InkWell(
                            child: const Icon(Icons.video_collection_outlined,
                                color: Colors.white, size: 28),
                            onTap: () {
                              setState(() {
                                isPostsSelected = false;
                                isReelsSelected = true;
                                isTaggedSelected = false;
                                isRepostSelected = false;
                              });
                            }),
                        const SizedBox(
                          height: 5,
                        ),
                        if (isReelsSelected == true)
                          Container(
                            height: 3,
                            width: 40,
                            color: Colors.white,
                          )
                      ],
                    ),
                    Column(
                      children: [
                        InkWell(
                          child: const Icon(Icons.repeat_rounded,
                              color: Colors.white, size: 28),
                          onTap: () {
                            setState(() {
                              isPostsSelected = false;
                              isReelsSelected = false;
                              isTaggedSelected = false;
                              isRepostSelected = true;
                            });
                          },
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        if (isRepostSelected == true)
                          Container(
                            height: 3,
                            width: 40,
                            color: Colors.white,
                          )
                      ],
                    ),
                    Column(
                      children: [
                        InkWell(
                            child: const Icon(Icons.person_pin_outlined,
                                color: Colors.white, size: 28),
                            onTap: () {
                              setState(() {
                                isPostsSelected = false;
                                isReelsSelected = false;
                                isTaggedSelected = true;
                                isRepostSelected = false;
                              });
                            }),
                        const SizedBox(
                          height: 5,
                        ),
                        if (isTaggedSelected == true)
                          Container(
                            height: 3,
                            width: 35,
                            color: Colors.white,
                          )
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 0.5),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 2,
                    mainAxisSpacing: 2,
                    mainAxisExtent: 200),
                itemCount: 30,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      border: Border.all(color: Colors.black12, width: 1.5),
                    ),
                    child: Image.asset("assets/posts/post${index % 5 + 1}.jpg",
                        fit: BoxFit.cover),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
