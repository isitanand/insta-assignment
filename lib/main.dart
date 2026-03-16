import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/feed_provider.dart';
import 'repositories/post_repository.dart';
import 'screens/feed_screen.dart';

void main() {
  runApp(const InstagramApp());
}

class InstagramApp extends StatelessWidget {
  const InstagramApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<PostRepository>(
          create: (_) => PostRepository(),
        ),
        ChangeNotifierProvider<FeedProvider>(
          create: (context) => FeedProvider(
            repository: context.read<PostRepository>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Instagram Feed',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.black),
          ),
        ),
        home: const FeedScreen(),
      ),
    );
  }
}
