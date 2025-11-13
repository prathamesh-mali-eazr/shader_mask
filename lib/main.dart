import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shaded_image_masj/post_pagination/pagination_controller.dart';
import 'package:shaded_image_masj/shader_mask_demo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellowAccent),
      ),
      home: ShaderMaskDemo(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            MaskedImage(
              image: NetworkImage(
                "https://images.unsplash.com/photo-1761567494863-b3893ba0d1dc?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=100&w=120",
                scale: 20,
              ),
              child: Text(
                "HAHAH",
                style: TextStyle(
                  fontSize: 120,
                  height: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MaskedImage extends StatelessWidget {
  final ImageProvider image;
  final Widget child;
  const MaskedImage({super.key, required this.image, required this.child});

  Future<ui.Image> loadImage() async {
    final completer = Completer<ui.Image>();
    final stream = image.resolve(ImageConfiguration());
    stream.addListener(
      ImageStreamListener(
        (image, synchronousCall) => completer.complete(image.image),
      ),
    );

    return completer.future;
  }

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: loadImage(),
    builder: (context, snapshot) => snapshot.hasData
        ? ShaderMask(
            blendMode: BlendMode.srcATop,
            shaderCallback: (bounds) => ImageShader(
              snapshot.data!,
              TileMode.clamp,
              TileMode.clamp,
              Matrix4.identity().storage,
            ),
            child: child,
          )
        : Container(),
  );
}

class PaginationScreen extends StatefulWidget {
  const PaginationScreen({super.key});

  @override
  State<PaginationScreen> createState() => _PaginationScreenState();
}

class _PaginationScreenState extends State<PaginationScreen> {
  late PaginationController postProvider;

  @override
  void initState() {
    super.initState();
    postProvider = PaginationController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.black,
      appBar: AppBar(
        flexibleSpace: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 40.0),
            child: MaskedImage(
              image: NetworkImage(
                "https://images.unsplash.com/photo-1761567494863-b3893ba0d1dc?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=30&h=30",
              ),
              child: Text(
                "HAHAH",
                style: TextStyle(
                  fontSize: 30,
                  height: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
      body: ChangeNotifierProvider(
        create: (_) => postProvider..fetchPosts(),
        child: Consumer<PaginationController>(
          builder: (context, postProvider, child) {
            return NotificationListener<ScrollNotification>(
              onNotification: (ScrollNotification scrollInfo) {
                if (scrollInfo.metrics.pixels ==
                        scrollInfo.metrics.maxScrollExtent &&
                    !postProvider.isLoading) {
                  postProvider.fetchPosts();
                }
                return false;
              },
              child: ListView.builder(
                itemCount:
                    postProvider.posts.length + (postProvider.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == postProvider.posts.length) {
                    return Center(child: CircularProgressIndicator());
                  }
                  final post = postProvider.posts[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      shadowColor: Colors.black,
                      elevation: 4,
                      child: ListTile(
                        title: Text(post.title),
                        subtitle: Text(post.body),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
