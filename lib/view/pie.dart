import 'package:chart_barchart_app/model/developer_data.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Pie extends StatefulWidget {
  const Pie({super.key});

  @override
  State<Pie> createState() => _PieState();
}

class _PieState extends State<Pie> {
  //property
  late List<DeveloperData> data;
  late TooltipBehavior tooltipBehavior;

  @override
  void initState() {
    super.initState();
    data = [];
    tooltipBehavior = TooltipBehavior(enable: true);
    addData();
  }

  addData() {
    //
    data.add(DeveloperData(year: 2017, developers: 19000));
    data.add(DeveloperData(year: 2018, developers: 40000));
    data.add(DeveloperData(year: 2019, developers: 35000));
    data.add(DeveloperData(year: 2020, developers: 37000));
    data.add(DeveloperData(year: 2021, developers: 45000));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bar charts')),
      body: Center(
        child: SizedBox(
          width: 380,
          height: 600,
          child: SfCircularChart(
            title: ChartTitle(
              text:
                  'Yearly Growth in the Flutter Community\n\n',
            ),
            tooltipBehavior: tooltipBehavior,
            series: <CircularSeries<DeveloperData, int>>[
              PieSeries<DeveloperData, int>(
                name: 'Sites',
                dataSource: data,
                explode: true,
                selectionBehavior: SelectionBehavior(
                  enable: true,
                ),
                xValueMapper:
                    (DeveloperData developers, _) =>
                        developers.year,
                yValueMapper:
                    (DeveloperData developers, _) =>
                        developers.developers,
                dataLabelSettings: DataLabelSettings(
                  isVisible: true,
                ),
                enableTooltip: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
