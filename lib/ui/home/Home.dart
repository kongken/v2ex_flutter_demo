import 'package:flutter/material.dart';
import 'package:flutter_app/model/TopicsResp.dart';
import 'package:flutter_app/network/NetworkApi.dart';
import 'package:flutter_app/ui/details/TopicDetails.dart';
import 'package:flutter_app/utils/TimeBase.dart';

class HotHomePageView extends StatefulWidget {
  const HotHomePageView({super.key});

  @override
  State<HotHomePageView> createState() => HotHomePageViewState();
}

class LatestHomePageView extends StatefulWidget {
  const LatestHomePageView({super.key});

  @override
  State<LatestHomePageView> createState() => LatestHomePageViewState();
}

class HotHomePageViewState extends BaseHomePageViewState<HotHomePageView> {
  @override
  Future<TopicsResp> onRefresh() {
    return NetworkApi.getHotTopics();
  }
}

class LatestHomePageViewState extends BaseHomePageViewState<LatestHomePageView> {
  @override
  Future<TopicsResp> onRefresh() {
    return NetworkApi.getLatestTopics();
  }
}

abstract class BaseHomePageViewState<View extends StatefulWidget>
    extends State<View> with AutomaticKeepAliveClientMixin {
  late Future<TopicsResp> data;

  @override
  bool get wantKeepAlive => true;

  Future<TopicsResp> onRefresh();

  @override
  void initState() {
    super.initState();
    data = onRefresh();
  }

  Future<void> _onRefresh() {
    final future = onRefresh();
    setState(() {
      data = future;
    });
    return future.then((_) {});
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return FutureBuilder<TopicsResp>(
      future: data,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: ListView(
              children: snapshot.data!.list.map((Topic topic) {
                return TopicItemView(topic);
              }).toList(),
            ),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Text("${snapshot.error}"),
          );
        }

        // By default, show a loading spinner
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }
}

/// home topic item view
class TopicItemView extends StatelessWidget {
  final Topic topic;

  const TopicItemView(this.topic, {super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => TopicDetails(topic)),
        );
      },
      child: Card(
        color: Colors.white,
        child: Container(
          padding: const EdgeInsets.only(top: 5.0, bottom: 5.0),
          child: Container(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      width: 20.0,
                      height: 20.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          fit: BoxFit.fill,
                          image: NetworkImage(
                            'https:${topic.member.avatar_large}',
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5.0),
                      child: Text(
                        '${topic.member.username} · ${TimeBase(topic.last_modified).getShowTime()}',
                        textAlign: TextAlign.left,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 11.0,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 400.0,
                  padding: const EdgeInsets.only(top: 5.0, bottom: 5.0),
                  child: Text(
                    topic.title,
                    maxLines: 1,
                    textAlign: TextAlign.left,
                    style: const TextStyle(fontSize: 14.0, color: Colors.black),
                  ),
                ),
                Container(
                  width: 400.0,
                  child: Text(
                    topic.content,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12.0, color: Colors.grey[800]),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(top: 5.0),
                  width: 400.0,
                  child: Text(
                    '${topic.replies} 评论',
                    style: TextStyle(fontSize: 11.0, color: Colors.grey[700]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
