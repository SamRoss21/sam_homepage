import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'sidebar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String bio = "";

  //source: https://www.geeksforgeeks.org/flutter/flutter-load-text-assets/
  @override
  void initState() {
    super.initState();
    loadAsset();
  }

  Future<void> loadAsset() async {
    String fileText = await rootBundle.loadString('assets/bio.txt');
    setState(() {
      bio = fileText;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget home = Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20.0)),
        color: Colors.white,
      ),
      child: Container(
        alignment: Alignment.topLeft,
        child: Padding(
          padding:
              const EdgeInsets.only(top: 30, left: 30, right: 30, bottom: 30),
          child: Text(
            bio,
            style: const TextStyle(fontSize: 17),
          ),
        ),
      ),
    );

    return Scaffold(body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
      if (constraints.maxWidth < 600) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Column(
              children: [const SideBar(), home],
            ),
          ),
        );
      } else {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SideBar(),
                Expanded(
                    child: Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: home,
                ))
              ],
            ),
          ),
        );
      }
    }));
  }
}
