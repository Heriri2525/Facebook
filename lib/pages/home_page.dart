import 'package:flutter/material.dart';
import '../theme/fb_theme.dart';
import '../widgets/post_widget.dart';
import '../utils/utils.dart';
import '../services/mock_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _searchQuery = '';
  late List<MockPost> _filteredPosts;

  @override
  void initState() {
    super.initState();
    _filteredPosts = MockData.posts;
  }

  void _updateSearch(String query) {
    setState(() {
      _searchQuery = query;
      _filteredPosts = MockData.searchPosts(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('facebook'),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(
                context: context,
                delegate: FacebookSearchDelegate(onSearch: _updateSearch),
              );
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(onPressed: () => Utils.showFeatureNotImplemented(context), icon: const Icon(Icons.messenger)),
        ],
      ),
      body: ListView(
        children: [
          // Create Post Section
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/profile'),
                  child: CircleAvatar(
                    backgroundColor: Colors.grey[200],
                    child: const Icon(Icons.person, color: FacebookTheme.fbDarkGrey),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () => Utils.showFeatureNotImplemented(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text("What's on your mind?", style: TextStyle(color: FacebookTheme.fbDarkGrey), overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionItem(context, Icons.videocam, 'Live', Colors.red),
                _buildActionItem(context, Icons.photo_library, 'Photo', Colors.green),
                _buildActionItem(context, Icons.location_on, 'Check In', Colors.pink),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Stories Section
          Container(
            height: 190,
            color: Colors.white,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              itemCount: MockData.stories.length,
              itemBuilder: (context, index) {
                final story = MockData.stories[index];
                return GestureDetector(
                  onTap: () => Utils.showFeatureNotImplemented(context),
                  child: Container(
                    width: 110,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        image: NetworkImage(story.storyThumbnail),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 8,
                          left: 8,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: FacebookTheme.fbBlue, width: 2),
                            ),
                            child: CircleAvatar(
                              radius: 16,
                              backgroundImage: NetworkImage(story.userAvatar),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 8,
                          left: 8,
                          right: 8,
                          child: Text(
                            story.userName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11, shadows: [Shadow(blurRadius: 2, color: Colors.black)]),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          // Feed
          if (_filteredPosts.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Center(child: Text('No results found.', style: TextStyle(color: Colors.grey))),
            )
          else
            ..._filteredPosts.map((post) => PostWidget(
                  userName: post.userName,
                  userAvatar: post.userAvatar,
                  timeAgo: post.timeAgo,
                  content: post.content,
                  imageUrl: post.imageUrl,
                  likes: post.likes,
                  comments: post.comments,
                )),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, IconData icon, String label, Color color) {
    return Expanded(
      child: InkWell(
        onTap: () => Utils.showFeatureNotImplemented(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 5),
              Flexible(child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
            ],
          ),
        ),
      ),
    );
  }
}

class FacebookSearchDelegate extends SearchDelegate {
  final Function(String) onSearch;

  FacebookSearchDelegate({required this.onSearch});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
          onSearch(query);
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    onSearch(query);
    WidgetsBinding.instance.addPostFrameCallback((_) => close(context, null));
    return const SizedBox.shrink();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = MockData.searchPosts(query);
    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final suggestion = suggestions[index];
        return ListTile(
          leading: const Icon(Icons.history),
          title: Text(suggestion.userName),
          onTap: () {
            query = suggestion.userName;
            onSearch(query);
            close(context, null);
          },
        );
      },
    );
  }
}
