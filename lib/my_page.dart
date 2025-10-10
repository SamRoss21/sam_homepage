import 'package:flutter/material.dart';
import 'package:sam_homepage/cv.dart';
import 'package:sam_homepage/home.dart';
import 'package:sam_homepage/publications.dart';

class MyPage extends StatefulWidget {
  const MyPage({super.key});

  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  final double constrainWidth = 600.0;
  String currentView = 'home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          foregroundColor: const Color.fromARGB(255, 51, 10, 111),
          toolbarHeight: 75,
          actions: MediaQuery.of(context).size.width > constrainWidth
              ? [
                  Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          currentView = 'home';
                        });
                      },
                      child: const Text("About Me"),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          currentView = 'publications';
                        });
                      },
                      child: const Text("Publications"),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          currentView = 'cv';
                        });
                      },
                      child: const Text("CV"),
                    ),
                  ),
                ]
              : null,
        ),
        endDrawer: MediaQuery.of(context).size.width <= constrainWidth
            ? Drawer(
                child: ListView(
                  children: [
                    ListTile(
                      title: const Text("About Me"),
                      onTap: () {
                        setState(() {
                          currentView = 'home';
                        });
                        Navigator.of(context).pop();
                      },
                    ),
                    ListTile(
                      title: const Text("Publications"),
                      onTap: () {
                        setState(() {
                          currentView = 'publications';
                        });
                        Navigator.of(context).pop();
                      },
                    ),
                    ListTile(
                      title: const Text("CV"),
                      onTap: () {
                        setState(() {
                          currentView = 'cv';
                        });
                        Navigator.of(context).pop();
                      },
                    )
                  ],
                ),
              )
            : null,
        body: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
                width: MediaQuery.of(context).size.width * 0.8,
                child: switch (currentView) {
                  'publications' => const Publications(),
                  'cv' => const CV(),
                  _ => const Home()
                }),
          ],
        ));
  }
}
