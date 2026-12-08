import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'dart:io';

void main() { runApp(FaceshotApp()); }

class FaceshotApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Faceshot',
      theme: ThemeData.dark(),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? _videoFile;
  VideoPlayerController? _controller;
  final ImagePicker _picker = ImagePicker();
  String _kannadaText = "Faceshot";

  Future<void> _pickVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);
    if (video != null) {
      _videoFile = File(video.path);
      _controller = VideoPlayerController.file(_videoFile!)
        ..initialize().then((_) {
          setState(() {});
          _controller!.play();
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Faceshot - Video Maker"), backgroundColor: Colors.pink, centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.grey[900],
              child: _controller != null && _controller!.value.isInitialized
                  ? Stack(
                      alignment: Alignment.center,
                      children: [
                        AspectRatio(aspectRatio: _controller!.value.aspectRatio, child: VideoPlayer(_controller!)),
                        Positioned(bottom: 20, child: Text(_kannadaText, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white))),
                      ],
                    )
                  : Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.video_library, size: 80, color: Colors.pink), Text("Video Select Maadi")])),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(hintText: "Kannada Text Haaki...", border: OutlineInputBorder()),
              onChanged: (v) => setState(() => _kannadaText = v),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(onPressed: _pickVideo, icon: Icon(Icons.video_call), label: Text("Video"), style: ElevatedButton.styleFrom(backgroundColor: Colors.pink)),
                ElevatedButton.icon(onPressed: () { if (_controller != null) { setState(() { _controller!.value.isPlaying ? _controller!.pause() : _controller!.play(); }); } }, icon: Icon(Icons.play_arrow), label: Text("Play")),
                ElevatedButton.icon(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Video Save Aaytu!"))); }, icon: Icon(Icons.save), label: Text("Save"), style: ElevatedButton.styleFrom(backgroundColor: Colors.green)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
