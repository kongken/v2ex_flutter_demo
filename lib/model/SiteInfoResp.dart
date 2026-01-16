import 'dart:convert' show json;

import 'package:flutter_app/model/BaseResp.dart';

class SiteInfoResp extends BaseResp {
  final String description;
  final String domain;
  final String slogan;
  final String title;

  SiteInfoResp({
    required this.description,
    required this.domain,
    required this.slogan,
    required this.title,
  }) : super();

  factory SiteInfoResp(jsonStr) => jsonStr is String
      ? SiteInfoResp.fromJson(json.decode(jsonStr))
      : SiteInfoResp.fromJson(jsonStr);

  factory SiteInfoResp.fromJson(dynamic jsonRes) {
    final map = jsonRes is Map<String, dynamic>
        ? jsonRes
        : const <String, dynamic>{};
    return SiteInfoResp(
      description: map['description'] as String? ?? '',
      domain: map['domain'] as String? ?? '',
      slogan: map['slogan'] as String? ?? '',
      title: map['title'] as String? ?? '',
    );
  }

  @override
  String toString() {
    return super.toString() +
        '\n' +
        '{"description": ${json.encode(description)},"domain": ${json.encode(domain)},"slogan": ${json.encode(slogan)},"title": ${json.encode(title)}}';
  }
}
