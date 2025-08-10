import 'dart:ui';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class MusicPlayer extends StatefulWidget {
  const MusicPlayer({super.key});

  @override
  State<MusicPlayer> createState() => _MusicPlayerState();
}

class _MusicPlayerState extends State<MusicPlayer> {
  bool isPlaying = false;
  double value = 0;
  Duration? duration = Duration(seconds: 0);

  final player = AudioPlayer();

  void initPlayer() async {
    const url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3';
    await player.setSource(UrlSource(url));
    duration = await player.getDuration();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    initPlayer();
  }

  @override
  void dispose() {
    super.dispose();
    player.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[200],
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 20),

              const Text(
                "Music Player",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 35.0,
                  letterSpacing: 6,
                ),
              ),

              const SizedBox(height: 50.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${(value / 60).floor().toString().padLeft(2, '0')}:${(value % 60).floor().toString().padLeft(2, '0')}",
                    style: const TextStyle(color: Colors.white),
                  ),
                  Expanded(
                    child: Slider.adaptive(
                      onChanged: (v) {
                        setState(() {
                          value = v;
                        });
                      },
                      min: 0.0,
                      max: duration!.inSeconds.toDouble(),
                      value: value,
                      onChangeEnd: (newValue) async {
                        setState(() {
                          value = newValue;
                        });
                        await player.pause();
                        await player.seek(Duration(seconds: newValue.toInt()));
                        await player.resume();
                      },
                      activeColor: Colors.white,
                    ),
                  ),
                  Text(
                    "${duration!.inMinutes}:${(duration!.inSeconds % 60).toString().padLeft(2, '0')}",
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  IconButton(
                    icon: const Icon(Icons.replay_10, color: Colors.white),
                    iconSize: 36,
                    onPressed: () async {
                      final newPos = (value - 10).clamp(0, duration!.inSeconds.toDouble());
                      await player.seek(Duration(seconds: newPos.toInt()));
                    },
                  ),
                  const SizedBox(width: 20),

                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(60),
                      color: Colors.black87,
                      border: Border.all(color: Colors.blueAccent),
                    ),
                    child: InkWell(
                      onTap: () async {
                        if (isPlaying) {
                          await player.pause();
                          setState(() {
                            isPlaying = false;
                          });
                        } else {
                          await player.resume();
                          setState(() {
                            isPlaying = true;
                          });
                          player.onPositionChanged.listen((position) {
                            setState(() {
                              value = position.inSeconds.toDouble();
                            });
                          });
                        }
                      },
                      child: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),

                  IconButton(
                    icon: const Icon(Icons.forward_10, color: Colors.white),
                    iconSize: 36,
                    onPressed: () async {
                      final newPos = (value + 10).clamp(0, duration!.inSeconds.toDouble());
                      await player.seek(Duration(seconds: newPos.toInt()));
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
