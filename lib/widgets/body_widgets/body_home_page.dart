import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:task1/constants/list_of_items.dart';
import 'package:task1/models/items_model.dart';

class BodyHomePage extends StatefulWidget {
  const BodyHomePage({super.key});

  @override
  State<BodyHomePage> createState() => _BodyHomePageState();
}

class _BodyHomePageState extends State<BodyHomePage> {
  final player = AudioPlayer();
  ItemsModel? selectedItem;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: Text(
          "Drag and Drop ",
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 30),
            child: Column(
              children: items
                  .map(
                    (item) => InkWell(
                      onTap: () {
                        setState(() {
                          selectedItem = item;
                        });
                      },
                      child: Container(
                        height: 60,
                        width: 160,
                        padding: EdgeInsets.all(12),
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: item.color,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: Text(
                            item.name,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 30),
            child: Column(
              children: items
                  .map(
                    (item) => InkWell(
                      onTap: () async {
                        if (selectedItem != null) {
                          if (selectedItem == item) {
                            await player.play(AssetSource("sounds/happy.mp3"));

                            setState(() {
                              items.remove(item);
                            });
                          } else {
                            await player.play(AssetSource("sounds/sad.mp3"));
                          }

                          selectedItem = null;
                        }
                      },
                      child: Container(
                        height: 130,
                        width: 160,
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.25),
                              blurRadius: 10,
                              spreadRadius: 1,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Image.asset(item.image),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
