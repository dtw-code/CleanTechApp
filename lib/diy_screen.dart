import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class DIYScreens extends StatelessWidget {
  const DIYScreens({super.key});

  // More robust helper function to extract video ID from various YouTube URL formats
  String? convertUrlToId(String url) {
    if (!url.contains("http") && (url.length == 11)) return url;
    url = url.trim(); // Trim whitespace

    // Standard video URLs
    RegExp regExp = RegExp(r".*(?:youtu.be\/|v\/|u\/\w\/|embed\/|watch\?v=|\&v=)([^#\&\?]*).*");
    Match? match = regExp.firstMatch(url);
    if (match != null && match.group(1) != null && match.group(1)!.length == 11) {
      return match.group(1);
    }

    // Shorts URLs
    RegExp shortsRegExp = RegExp(r".*youtube\.com\/shorts\/([^\?\/]+).*");
    Match? shortsMatch = shortsRegExp.firstMatch(url);
    if (shortsMatch != null && shortsMatch.group(1) != null && shortsMatch.group(1)!.length == 11) {
      return shortsMatch.group(1);
    }
    return null; // Return null if no ID is found
  }

  final List<Map<String, String>> diyVideos = const [
    {
      'url': 'https://youtube.com/shorts/E7eouDSJjW4?si=usFluY3wbKTvoOxU',
      'title': 'Upcycled Bottle Planter',
      'description': 'Transform old plastic bottles into cute and useful planters for your small succulents or herbs. A simple eco-friendly craft!',
    },
    {
      'url': 'https://youtube.com/shorts/cPM7APE4XSQ?si=B1To1LZddEzy0RP3',
      'title': 'No-Sew T-shirt Bag',
      'description': 'Give an old t-shirt a new life by turning it into a reusable shopping bag without any sewing. Perfect for carrying groceries.',
    },
    {
      'url': 'https://youtube.com/shorts/vecFwPDvPJw?si=ZTTHlrUhMIYTt5NX',
      'title': 'DIY Mason Jar Lanterns',
      'description': 'Create charming lanterns using mason jars and fairy lights. Adds a cozy ambiance to any room or outdoor space.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("DIY Projects", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green[700], // Consistent with other screens
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        itemCount: diyVideos.length,
        itemBuilder: (context, index) {
          final videoData = diyVideos[index];
          final String? videoId = convertUrlToId(videoData['url']!);

          if (videoId == null) {
            // Fallback for invalid URL or ID extraction failure
            return Card(
              margin: const EdgeInsets.only(bottom: 16.0),
              elevation: 2.0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Could not load video: ${videoData['title']}.\nPlease check the URL.',
                  style: TextStyle(color: Colors.red[700]),
                ),
              ),
            );
          }

          return DIYVideoCard(
            videoId: videoId,
            title: videoData['title']!,
            description: videoData['description']!,
            themeData: theme, // Pass the theme data
          );
        },
      ),
    );
  }
}

class DIYVideoCard extends StatefulWidget {
  final String videoId;
  final String title;
  final String description;
  final ThemeData themeData; // Receive theme data

  const DIYVideoCard({
    super.key,
    required this.videoId,
    required this.title,
    required this.description,
    required this.themeData,
  });

  @override
  State<DIYVideoCard> createState() => _DIYVideoCardState();
}

class _DIYVideoCardState extends State<DIYVideoCard> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: false,        // REQUIREMENT: Do NOT autoplay
        mute: true,             // REQUIREMENT: Mute by default
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: false,         // Shorts usually aren't HD
        enableCaption: false,    // Captions off by default for shorts
        controlsVisibleAtStart: true,
      ),
    )..addListener(() {
      if (mounted && _controller.value.isReady && !_isPlayerReady) {
        setState(() {
          _isPlayerReady = true;
        });
      }
    });
  }

  @override
  void deactivate() {
    // Pauses video while navigating to another page or when the widget is deactivated.
    if (_controller.value.isPlaying) {
      _controller.pause();
    }
    super.deactivate();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24.0),
      elevation: 3.0,
      clipBehavior: Clip.antiAlias, // Important for rounded corners on the player
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, // Make children take full width
        children: [
          AspectRatio(
            aspectRatio: 9 / 16, // Aspect ratio for YouTube Shorts
            child: _isPlayerReady
                ? YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
              progressIndicatorColor: widget.themeData.primaryColor,
              progressColors: ProgressBarColors(
                playedColor: widget.themeData.primaryColor,
                handleColor: widget.themeData.primaryColorLight,
                bufferedColor: Colors.grey[300],
              ),
              bottomActions: [
                CurrentPosition(),
                ProgressBar(isExpanded: true),
                RemainingDuration(),
                const PlaybackSpeedButton(
                  icon: Icon(Icons.slow_motion_video_rounded, color: Colors.white, size: 20.0),
                ),
                // MODIFIED HERE: Removed icon and iconExit parameters
                FullScreenButton(
                  controller: _controller,
                ),
              ],
              // To make it look more like shorts, you might want to remove or customize top actions
              // topActions: const <Widget>[], // Example: Remove top actions
            )
                : Container( // Placeholder while player is loading
              color: Colors.grey[800], // Dark background like YouTube
              child: Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(widget.themeData.primaryColor),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: widget.themeData.textTheme.titleLarge?.copyWith(
                    color: Colors.green[800], // Using specific theme color
                    fontWeight: FontWeight.w600, // Slightly bolder title
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8.0),
                Text(
                  widget.description,
                  style: widget.themeData.textTheme.bodyMedium?.copyWith(
                    color: Colors.green[700], // Using specific theme color
                    height: 1.4, // Line height for readability
                  ),
                  maxLines: 3, // Limit description lines
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

