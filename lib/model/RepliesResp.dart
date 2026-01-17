import 'dart:convert' show json;

import 'package:flutter_app/model/BaseResp.dart';
import 'package:flutter_app/model/MemberResp.dart';

class RepliesResp extends BaseResp {
  final List<Reply> list;

  RepliesResp({required this.list}) : super();

  factory RepliesResp(jsonStr) => jsonStr is String
      ? RepliesResp.fromJson(json.decode(jsonStr))
      : RepliesResp.fromJson(jsonStr);

  factory RepliesResp.fromJson(dynamic jsonRes) {
    final items = jsonRes is List
        ? jsonRes.map((item) => Reply.fromJson(item)).toList()
        : <Reply>[];
    return RepliesResp(list: items);
  }

  @override
  String toString() {
    return '{"json_list": $list}';
  }
}

class Reply {
  final int created;
  final int id;
  final int last_modified;
  final int last_touched;
  final int replies;
  final String content;
  final String content_rendered;
  final String last_reply_by;
  final String title;
  final String url;
  final Member member;

  const Reply({
    required this.created,
    required this.id,
    required this.last_modified,
    required this.last_touched,
    required this.replies,
    required this.content,
    required this.content_rendered,
    required this.last_reply_by,
    required this.title,
    required this.url,
    required this.member,
  });

  factory Reply.fromJson(dynamic jsonRes) {
    final map = jsonRes is Map<String, dynamic>
        ? jsonRes
        : const <String, dynamic>{};
    return Reply(
      created: map['created'] as int? ?? 0,
      id: map['id'] as int? ?? 0,
      last_modified: map['last_modified'] as int? ?? 0,
      last_touched: map['last_touched'] as int? ?? 0,
      replies: map['replies'] as int? ?? 0,
      content: map['content'] as String? ?? '',
      content_rendered: map['content_rendered'] as String? ?? '',
      last_reply_by: map['last_reply_by'] as String? ?? '',
      title: map['title'] as String? ?? '',
      url: map['url'] as String? ?? '',
      member: Member.fromJson(map['member']),
    );
  }

  @override
  String toString() {
    return '{"created": $created,"id": $id,"last_modified": $last_modified,"last_touched": $last_touched,"replies": $replies,"content": ${json.encode(content)},"content_rendered": ${json.encode(content_rendered)},"last_reply_by": ${json.encode(last_reply_by)},"title": ${json.encode(title)},"url": ${json.encode(url)},"member": $member}';
  }
}
