class MockPost {
  final String id;
  final String userName;
  final String userAvatar;
  final String timeAgo;
  final String content;
  final String? imageUrl;
  final int likes;
  final int comments;

  MockPost({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.timeAgo,
    required this.content,
    this.imageUrl,
    required this.likes,
    required this.comments,
  });
}

class MockStory {
  final String id;
  final String userName;
  final String userAvatar;
  final String storyThumbnail;

  MockStory({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.storyThumbnail,
  });
}

class MockData {
  static final List<MockStory> stories = [
    MockStory(id: '1', userName: 'Your Story', userAvatar: 'https://i.pravatar.cc/150?u=me', storyThumbnail: 'https://picsum.photos/seed/1/200/300'),
    MockStory(id: '2', userName: 'John Doe', userAvatar: 'https://i.pravatar.cc/150?u=2', storyThumbnail: 'https://picsum.photos/seed/2/200/300'),
    MockStory(id: '3', userName: 'Jane Smith', userAvatar: 'https://i.pravatar.cc/150?u=3', storyThumbnail: 'https://picsum.photos/seed/3/200/300'),
    MockStory(id: '4', userName: 'Alice Wong', userAvatar: 'https://i.pravatar.cc/150?u=4', storyThumbnail: 'https://picsum.photos/seed/4/200/300'),
    MockStory(id: '5', userName: 'Bob Ross', userAvatar: 'https://i.pravatar.cc/150?u=5', storyThumbnail: 'https://picsum.photos/seed/5/200/300'),
  ];

  static final List<MockPost> posts = [
    MockPost(
      id: '1',
      userName: 'Flutter Community',
      userAvatar: 'https://i.pravatar.cc/150?u=flutter',
      timeAgo: '12m',
      content: 'Flutter 3.16 is out! Check out the new Impeller engine updates and Material 3 enhancements! 🚀',
      imageUrl: 'https://picsum.photos/seed/flutter/800/400',
      likes: 1205,
      comments: 84,
    ),
    MockPost(
      id: '2',
      userName: 'Travel Junkie',
      userAvatar: 'https://i.pravatar.cc/150?u=travel',
      timeAgo: '1h',
      content: 'Sometimes you just need to disconnect and enjoy the view. Where is your favorite nature spot?',
      imageUrl: 'https://picsum.photos/seed/nature/800/400',
      likes: 450,
      comments: 12,
    ),
    MockPost(
      id: '3',
      userName: 'Tech News',
      userAvatar: 'https://i.pravatar.cc/150?u=tech',
      timeAgo: '3h',
      content: 'AI is changing the world as we know it. Are you ready for the future of agentic AI?',
      likes: 124,
      comments: 45,
    ),
    MockPost(
      id: '4',
      userName: 'Cooking with Love',
      userAvatar: 'https://i.pravatar.cc/150?u=cook',
      timeAgo: '5h',
      content: 'Just made the best chocolate cake ever! Recipe in comments below. 🍰😋',
      imageUrl: 'https://picsum.photos/seed/cake/800/400',
      likes: 890,
      comments: 156,
    ),
  ];

  static List<MockPost> searchPosts(String query) {
    if (query.isEmpty) return posts;
    return posts.where((post) => 
      post.userName.toLowerCase().contains(query.toLowerCase()) || 
      post.content.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}
