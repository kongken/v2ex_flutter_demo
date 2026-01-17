import 'package:flutter/material.dart';
import 'package:flutter_app/model/RepliesResp.dart';
import 'package:flutter_app/model/TopicsResp.dart';
import 'package:flutter_app/network/NetworkApi.dart';
import 'package:flutter_app/utils/TimeBase.dart';

class TopicDetails extends StatelessWidget {
  final Topic topic;

  const TopicDetails(this.topic, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Topic detils',
      theme: ThemeData(
        primaryColor: Colors.white,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text(topic.title),
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(Icons.arrow_back),
          ),
        ),
        body: ListView(
          children: <Widget>[
            TopicContentView(topic),
            RepliesView(topic.id),
          ],
        ),
      ),
    );
  }
}

class RepliesView extends StatelessWidget {
  final int topicId;

  const RepliesView(this.topicId, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 20.0),
      child: FutureBuilder<RepliesResp>(
          future: NetworkApi.getReplies(topicId),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Column(
                children: snapshot.data!.list.map((Reply reply) {
                  return Container(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 10.0, top: 10.0, bottom: 5.0),
                    child: Row(
                      children: <Widget>[
                        Container(
                          width: 40.0,
                          height: 40.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              fit: BoxFit.fill,
                              image: NetworkImage(
                                'https:${reply.member.avatar_large}',
                              ),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.only(left: 10.0),
                          child: Column(
                            children: <Widget>[
                              Container(
                                width: 340.0,
                                child: Text(
                                  reply.member.username,
                                  style: const TextStyle(
                                      fontSize: 12.0,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                width: 340.0,
                                child: Text(
                                  reply.content,
                                  softWrap: true,
                                  overflow: TextOverflow.clip,
                                ),
                              ),
                              Container(
                                width: 340.0,
                                padding: const EdgeInsets.only(
                                    bottom: 10.0, top: 5.0),
                                child: Text(
                                  TimeBase(reply.last_modified).getShowTime(),
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12.0,
                                  ),
                                ),
                              ),
                              Container(
                                width: 340.0,
                                height: 0.2,
                                color: Colors.black87,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text("${snapshot.error}"),
              );
            }

            return Container(
              padding: const EdgeInsets.all(10.0),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            );
          }),
    );
  }
}

class TopicContentView extends StatelessWidget {
  final Topic topic;

  const TopicContentView(this.topic, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.only(
              left: 10.0, top: 10.0, bottom: 5.0, right: 10.0),
          width: 500.0,
          child: Text(
            topic.title,
            softWrap: true,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.only(
              left: 10.0, top: 10.0, bottom: 10.0, right: 10.0),
          child: Text(
            topic.content,
            softWrap: true,
            style: const TextStyle(color: Colors.black87, fontSize: 14.0),
          ),
        ),
        Container(
          color: Colors.black,
          height: 0.2,
        ),
        Container(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: <Widget>[
              Container(
                width: 40.0,
                height: 40.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    fit: BoxFit.fill,
                    image: NetworkImage('https:${topic.member.avatar_large}'),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: Text(
                  '${topic.member.username} · ${TimeBase(topic.last_modified).getShowTime()}',
                  textAlign: TextAlign.left,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 14.0,
                    color: Colors.grey[900],
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          color: Colors.black,
          height: 0.2,
        ),
      ],
    );
  }
}
