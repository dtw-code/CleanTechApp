import 'package:flutter/material.dart';

class WasteReportApp extends StatelessWidget {
  const WasteReportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const PostListScreen();
  }
}

class Post {
  final String image;
  final String address;

  Post({required this.image, required this.address});
}

class PostListScreen extends StatelessWidget {
  const PostListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Post> posts = [
      Post(image: 'assets/images/img11.jpg', address: "Near Green Park, Sector 12"),
      Post(image: 'assets/images/img22.jpg', address: "Beside River Bank, Main Road"),
      Post(image: 'assets/images/img33.jpg', address: "Behind Metro Station, Block A"),
      Post(image: 'assets/images/img44.jpg', address: "Vacant Plot, Lakeview Colony"),
    ];

    final headline = Theme.of(context).textTheme.headlineSmall;
    final bodyStyle = Theme.of(context).textTheme.bodyLarge;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Illegal Waste Reports",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green[700],
        elevation: 4,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            final post = posts[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 12),
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.asset(
                      post.image,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Address text
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(post.address, style: bodyStyle),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement new post functionality
        },
        backgroundColor: Colors.green[600],
        child: const Icon(Icons.add, size: 30, color: Colors.white),
      ),
    );
  }
}
