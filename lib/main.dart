import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(AudioVideoApp());
}

class AudioVideoApp extends StatelessWidget {
  const AudioVideoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ChewieScreen());
  }
}

class ChewieScreen extends StatefulWidget {
  const ChewieScreen({super.key});

  @override
  State<ChewieScreen> createState() => _ChewieScreenState();
}

class _ChewieScreenState extends State<ChewieScreen> {
  late VideoPlayerController videoController;
  late ChewieController chewieController;

  @override
  void initState() {
    super.initState();
    videoController = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      ),
    );
    videoController.initialize();
    chewieController = ChewieController(videoPlayerController: videoController);
  }

  @override
  Widget build(BuildContext context) {
    print('${videoController.value.aspectRatio} aspect ratio');
    return Scaffold(
      body: SafeArea(
        child: AspectRatio(
          child: Chewie(controller: chewieController),
          aspectRatio: videoController.value.aspectRatio,
        ),
      ),
    );
  }
}

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController controller;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      ),
    );
    controller.initialize().then((_) {
      //initialization complete
      print('init controller finished');
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    print('build called');
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            AspectRatio(
              child: VideoPlayer(controller),
              aspectRatio: controller.value.aspectRatio,
            ),
            VideoProgressIndicator(controller, allowScrubbing: true),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: playVideo,
        child: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
      ),
    );
  }

  void playVideo() {
    if (isPlaying) {
      controller.pause();
    } else {
      controller.play();
    }
    isPlaying = !isPlaying;
    setState(() {});
  }
}

class AudioScreen extends StatefulWidget {
  const AudioScreen({super.key});

  @override
  State<AudioScreen> createState() => _AudioScreenState();
}

class _AudioScreenState extends State<AudioScreen> {
  late AudioPlayer player;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    // player.setAsset('assets/audio/jimmy-coffee.mp3');
    player.setUrl(
      'https://dn721208.ca.archive.org/0/items/78_deep-purple_larry-clinton-derose-parrishs_gbia0105118b/Deep%20Purple%20-%20Larry%20Clinton%20-%20DeRose%20-%20Parrish%27s.mp3',
    );
    //stream listener
    player.playingStream.listen((data) {
      print('playing value $data');
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: playAudio,
        child: Icon(player.playing ? Icons.pause : Icons.play_arrow),
      ),
    );
  }

  void playAudio() {
    if (player.playing) {
      player.pause();
    } else {
      player.play();
    }
    // player.play();
    // player.setVolume(50);
    // player.setPitch(1.5);
    // player.setSpeed(2);
    // player.stop();
  }
}
