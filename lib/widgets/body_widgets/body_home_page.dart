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

  List<ItemsModel> itemsList = List.from(items);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: const Text(
          "Drag and Drop",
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
   
          Column(
            children: itemsList.map((item) {
              return Draggable<ItemsModel>(
                data: item,
                feedback: Material(
                  color: Colors.transparent,
                  child: Container(
                    height: 60,
                    width: 160,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: item.color,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        item.name,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                ),

                childWhenDragging: Container(
                  height: 60,
                  width: 160,
                  margin: const EdgeInsets.all(10),
                ),

                child: Container(
                  height: 60,
                  width: 160,
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: item.color,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      item.name,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          Column(
            children: itemsList.map((item) {
              return DragTarget<ItemsModel>(
                onAccept: (receivedItem) async {
                  if (receivedItem.name == item.name) {
                    await player.play(AssetSource("sounds/happy.mp3"));

                    setState(() {
                      itemsList.remove(receivedItem);
                    });
                  } else {
                    await player.play(AssetSource("sounds/sad.mp3"));
                  }
                },

                builder: (context, accepted, rejected) {
                  return Container(
                    height: 130,
                    width: 160,
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Image.asset(item.image),
                  );
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
