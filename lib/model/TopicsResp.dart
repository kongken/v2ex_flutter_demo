import 'dart:convert' show json;

import 'package:flutter_app/model/BaseResp.dart';
import 'package:flutter_app/model/MemberResp.dart';

class TopicsResp extends BaseResp {
  final List<Topic> list;

  TopicsResp({required this.list}) : super();

  factory TopicsResp(jsonStr) => jsonStr is String
      ? TopicsResp.fromJson(json.decode(jsonStr))
      : TopicsResp.fromJson(jsonStr);

  factory TopicsResp.fromJson(dynamic jsonRes) {
    final items = jsonRes is List
        ? jsonRes.map((item) => Topic.fromJson(item)).toList()
        : <Topic>[];
    return TopicsResp(list: items);
  }

  @override
  String toString() {
    return '{"json_list": $list}';
  }
}

class Topic {
  final int created;
  final int id;
  final int last_modified;
  final int last_touched;
  final int replies;
  final String content;
  final String content_rendered;
  final String title;
  final String url;
  final Member member;
  final Node node;

  const Topic({
    required this.created,
    required this.id,
    required this.last_modified,
    required this.last_touched,
    required this.replies,
    required this.content,
    required this.content_rendered,
    required this.title,
    required this.url,
    required this.member,
    required this.node,
  });

  factory Topic.fromJson(dynamic jsonRes) {
    final map = jsonRes is Map<String, dynamic>
        ? jsonRes
        : const <String, dynamic>{};
    return Topic(
      created: map['created'] as int? ?? 0,
      id: map['id'] as int? ?? 0,
      last_modified: map['last_modified'] as int? ?? 0,
      last_touched: map['last_touched'] as int? ?? 0,
      replies: map['replies'] as int? ?? 0,
      content: map['content'] as String? ?? '',
      content_rendered: map['content_rendered'] as String? ?? '',
      title: map['title'] as String? ?? '',
      url: map['url'] as String? ?? '',
      member: Member.fromJson(map['member']),
      node: Node.fromJson(map['node']),
    );
  }

  @override
  String toString() {
    return '{"created": $created,"id": $id,"last_modified": $last_modified,"last_touched": $last_touched,"replies": $replies,"content": ${json.encode(content)},"content_rendered": ${json.encode(content_rendered)},"title": ${json.encode(title)},"url": ${json.encode(url)},"member": $member,"node": $node}';
  }
}

class Node {
  final int id;
  final int topics;
  final String avatar_large;
  final String avatar_mini;
  final String avatar_normal;
  final String name;
  final String title;
  final String title_alternative;
  final String url;

  const Node({
    required this.id,
    required this.topics,
    required this.avatar_large,
    required this.avatar_mini,
    required this.avatar_normal,
    required this.name,
    required this.title,
    required this.title_alternative,
    required this.url,
  });

  factory Node.fromJson(dynamic jsonRes) {
    final map = jsonRes is Map<String, dynamic>
        ? jsonRes
        : const <String, dynamic>{};
    return Node(
      id: map['id'] as int? ?? 0,
      topics: map['topics'] as int? ?? 0,
      avatar_large: map['avatar_large'] as String? ?? '',
      avatar_mini: map['avatar_mini'] as String? ?? '',
      avatar_normal: map['avatar_normal'] as String? ?? '',
      name: map['name'] as String? ?? '',
      title: map['title'] as String? ?? '',
      title_alternative: map['title_alternative'] as String? ?? '',
      url: map['url'] as String? ?? '',
    );
  }

  @override
  String toString() {
    return '{"id": $id,"topics": $topics,"avatar_large": ${json.encode(avatar_large)},"avatar_mini": ${json.encode(avatar_mini)},"avatar_normal": ${json.encode(avatar_normal)},"name": ${json.encode(name)},"title": ${json.encode(title)},"title_alternative": ${json.encode(title_alternative)},"url": ${json.encode(url)}}';
  }
}
