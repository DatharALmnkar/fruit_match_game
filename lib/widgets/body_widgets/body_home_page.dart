import 'package:flutter/material.dart';
import 'package:task1/constants/list_of_color.dart';
import 'package:task1/constants/list_of_images.dart';
import 'package:task1/constants/list_of_names.dart';
import 'package:audioplayers/audioplayers.dart';

class BodyHomePage extends StatefulWidget {
  const BodyHomePage({super.key});

  @override
  State<BodyHomePage> createState() => _BodyHomePageState();
}

class _BodyHomePageState extends State<BodyHomePage> {
  final player = AudioPlayer();
  String? selectedName;
  String? selectedImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green[400],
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
              children: listOfNames
                  .map(
                    (textItem) => InkWell(
                      onTap: () {
                        setState(() {
                          selectedName = textItem;
                        });
                      },
                      child: Container(
                        height: 60,
                        width: 160,
                        padding: EdgeInsets.all(12),
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: listOfColors[listOfNames.indexOf(textItem)],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: Text(
                            textItem,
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
              children: listOfImages
                  .map(
                    (imageItem) => InkWell(
                      onTap: () async {
                        setState(() {
                          selectedImage = imageItem.toString();
                        });

                        if (selectedName != null && selectedImage != null) {
                          int indexName = listOfNames.indexOf(selectedName!);
                          int indexImage = listOfImages.indexOf(imageItem);

                          if (indexName == indexImage) {
                            await player.play(
                              AssetSource("sounds/happy.mp3"),
                            );

                            setState(() {
                              listOfNames.removeAt(indexName);
                              listOfImages.removeAt(indexImage);
                            });
                          } else {
                            await player.play(
                              AssetSource("sounds/sad.mp3"),
                            );
                          }

                          selectedName = null;
                          selectedImage = null;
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
                        child: imageItem,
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
