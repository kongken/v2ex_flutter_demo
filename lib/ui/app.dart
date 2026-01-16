import 'package:flutter/material.dart';
import 'package:flutter_app/ui/home/Home.dart';

class V2EXApp extends StatefulWidget {
  const V2EXApp({super.key});

  @override
  State<V2EXApp> createState() => _V2EXAppState();
}

class _V2EXAppState extends State<V2EXApp> with SingleTickerProviderStateMixin {
  late final TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'V2EX Flutter App',
      theme: ThemeData(
        primaryColor: Colors.white,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Center(
            child: Text('V2EX'),
          ),
          bottom: TabBar(
            controller: _controller,
            isScrollable: false,
            indicatorColor: Colors.black54,
            tabs: const <Widget>[
              Tab(text: '热门'),
              Tab(text: '最新'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _controller,
          children: const <Widget>[
            HotHomePageView(),
            LatestHomePageView(),
          ],
        ),
      ),
    );
  }
}
