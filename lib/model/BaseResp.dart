import 'dart:convert' show json;

class BaseResp {
  String? message;
  String? status;
  RateLimit? rate_limit;

  BaseResp({this.message, this.status, this.rate_limit});

  factory BaseResp(jsonStr) => jsonStr is String
      ? BaseResp.fromJson(json.decode(jsonStr))
      : BaseResp.fromJson(jsonStr);

  BaseResp.fromJson(jsonRes) {
    try {
      if (jsonRes is Map<String, dynamic>) {
        message = jsonRes['message'] as String?;
        status = jsonRes['status'] as String?;
        final rateLimitJson = jsonRes['rate_limit'];
        rate_limit = rateLimitJson is Map<String, dynamic>
            ? RateLimit.fromJson(rateLimitJson)
            : null;
      }
    } catch (e) {
      e.toString();
    }
  }

  @override
  String toString() {
    return '{"message": ${message != null
        ? '${json.encode(message)}'
        : 'null'},"status": ${status != null
        ? '${json.encode(status)}'
        : 'null'},"rate_limit": $rate_limit}';
  }
}

class RateLimit {
  int? hourly_quota;
  int? hourly_remaining;
  int? used;

  RateLimit({this.hourly_quota, this.hourly_remaining, this.used});

  RateLimit.fromJson(jsonRes) {
    try {
      if (jsonRes is Map<String, dynamic>) {
        hourly_quota = jsonRes['hourly_quota'] as int?;
        hourly_remaining = jsonRes['hourly_remaining'] as int?;
        used = jsonRes['used'] as int?;
      }
    } catch (e) {
      e.toString();
    }
  }

  @override
  String toString() {
    return '{"hourly_quota": $hourly_quota,"hourly_remaining": $hourly_remaining,"used": $used}';
  }
}
