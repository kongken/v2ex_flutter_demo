import 'dart:convert';

class Member {
  final int id;
  final String avatar_large;
  final String avatar_mini;
  final String avatar_normal;
  final String tagline;
  final String username;

  const Member({
    required this.id,
    required this.avatar_large,
    required this.avatar_mini,
    required this.avatar_normal,
    required this.tagline,
    required this.username,
  });

  factory Member.fromJson(dynamic jsonRes) {
    final map = jsonRes is Map<String, dynamic>
        ? jsonRes
        : const <String, dynamic>{};
    return Member(
      id: map['id'] as int? ?? 0,
      avatar_large: map['avatar_large'] as String? ?? '',
      avatar_mini: map['avatar_mini'] as String? ?? '',
      avatar_normal: map['avatar_normal'] as String? ?? '',
      tagline: map['tagline'] as String? ?? '',
      username: map['username'] as String? ?? '',
    );
  }

  @override
  String toString() {
    return '{"id": $id,"avatar_large": ${json.encode(avatar_large)},"avatar_mini": ${json.encode(avatar_mini)},"avatar_normal": ${json.encode(avatar_normal)},"tagline": ${json.encode(tagline)},"username": ${json.encode(username)}}';
  }
}