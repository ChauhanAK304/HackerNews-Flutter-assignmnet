import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/item_model.dart';
import '../widgets/story_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<int>> _topStoryIds;

  @override
  void initState() {
    super.initState();
    _topStoryIds = _apiService.fetchTopStoryIds();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hacker News'),
        titleTextStyle: const TextStyle(fontSize: 25,color: Colors.black,fontWeight: FontWeight.bold),
        backgroundColor: Colors.orange,
      ),
      body: FutureBuilder<List<int>>(
        future: _topStoryIds,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No stories found'));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              // Har ID ke liye detail fetch karne ke liye FutureBuilder
              return FutureBuilder<ItemModel>(
                future: _apiService.fetchItem(snapshot.data![index]),
                builder: (context, itemSnapshot) {
                  if (itemSnapshot.hasData) {
                    return StoryTile(story: itemSnapshot.data!,
                      index: index + 1,);
                  }

                  return const Divider();
                },
              );
            },
          );
        },
      ),
    );
  }
}