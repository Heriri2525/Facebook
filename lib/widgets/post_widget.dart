import 'package:flutter/material.dart';
import '../theme/fb_theme.dart';
import '../utils/utils.dart';

class PostWidget extends StatelessWidget {
  final String userName;
  final String userAvatar;
  final String timeAgo;
  final String content;
  final String? imageUrl;
  final int likes;
  final int comments;

  const PostWidget({
    super.key,
    required this.userName,
    required this.userAvatar,
    required this.timeAgo,
    required this.content,
    this.imageUrl,
    this.likes = 0,
    this.comments = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.grey[200],
                  backgroundImage: NetworkImage(userAvatar),
                  onBackgroundImageError: (_, __) {},
                  child: userAvatar.isEmpty ? const Icon(Icons.person, color: FacebookTheme.fbDarkGrey) : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(timeAgo, style: const TextStyle(color: FacebookTheme.fbDarkGrey, fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(onPressed: () => Utils.showFeatureNotImplemented(context), icon: const Icon(Icons.more_horiz)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(content, style: const TextStyle(fontSize: 15)),
          ),
          const SizedBox(height: 10),
          if (imageUrl != null && imageUrl!.isNotEmpty)
            Image.network(
              imageUrl!,
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: Colors.grey[200],
                child: const Center(child: Icon(Icons.broken_image, color: Colors.grey)),
              ),
            ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Icon(Icons.thumb_up, size: 16, color: FacebookTheme.fbBlue),
                const SizedBox(width: 5),
                Text('$likes', style: const TextStyle(color: FacebookTheme.fbDarkGrey)),
                const Spacer(),
                GestureDetector(
                  onTap: () => Utils.showFeatureNotImplemented(context),
                  child: Text('$comments Comments', style: const TextStyle(color: FacebookTheme.fbDarkGrey))
                ),
                const SizedBox(width: 8),
                const Text('4 Shares', style: TextStyle(color: FacebookTheme.fbDarkGrey)),
              ],
            ),
          ),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildActionButton(context, Icons.thumb_up_alt_outlined, 'Like'),
              _buildActionButton(context, Icons.comment_outlined, 'Comment'),
              _buildActionButton(context, Icons.share_outlined, 'Share'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, IconData icon, String label) {
    return Expanded(
      child: InkWell(
        onTap: () => Utils.showFeatureNotImplemented(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: FacebookTheme.fbDarkGrey),
              const SizedBox(width: 5),
              Text(label, style: const TextStyle(color: FacebookTheme.fbDarkGrey, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
