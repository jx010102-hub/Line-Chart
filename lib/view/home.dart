import 'package:chart_barchart_app/view/bar.dart';
import 'package:chart_barchart_app/view/line.dart';
import 'package:chart_barchart_app/view/multi_lines.dart';
import 'package:chart_barchart_app/view/pie.dart';
import 'package:chart_barchart_app/view/scatter.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home>
    with SingleTickerProviderStateMixin {
  late TabController controller;

  @override
  void initState() {
    super.initState();
    controller = TabController(length: 5, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chart App'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: TabBarView(
        controller: controller,
        children: [
          Bar(),
          Line(),
          Scatter(),
          MultiLines(),
          Pie(),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.white, //바컨테이너의 색깔
        height: 80, //바높이
        child: TabBar(
          controller: controller, //탭바뷰와 공유
          labelColor: Colors.blue,
          indicatorColor: Colors.blue, //밑에인디케이터색깔
          indicatorWeight: 5,
          tabs: [
            Tab(icon: Icon(Icons.looks_one), text: "Bar"),
            Tab(icon: Icon(Icons.looks_two), text: "Line"),
            Tab(icon: Icon(Icons.looks_3), text: "Scatter"),
            Tab(
              icon: Icon(Icons.looks_4),
              text: "MultiLines",
            ),
            Tab(icon: Icon(Icons.looks_5), text: "Pie"),
          ],
        ),
      ),
    );
  }
}
