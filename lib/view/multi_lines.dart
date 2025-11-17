import 'package:chart_barchart_app/model/developer_data.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class MultiLines extends StatefulWidget {
  const MultiLines({super.key});

  @override
  State<MultiLines> createState() => _MultiLinesState();
}

class _MultiLinesState extends State<MultiLines> {
  //property
  late List<DeveloperData> data;
  late List<DeveloperData> data2;
  late TooltipBehavior tooltipBehavior;

  @override
  void initState() {
    super.initState();
    data = [];
    data2 = [];
    tooltipBehavior = TooltipBehavior(enable: true);
    addData();
    addData2();
  }

  addData() {
    //
    data.add(DeveloperData(year: 2017, developers: 19000));
    data.add(DeveloperData(year: 2018, developers: 40000));
    data.add(DeveloperData(year: 2019, developers: 35000));
    data.add(DeveloperData(year: 2020, developers: 37000));
    data.add(DeveloperData(year: 2021, developers: 45000));
  }

  addData2() {
    //
    data2.add(DeveloperData(year: 2017, developers: 9000));
    data2.add(DeveloperData(year: 2018, developers: 20000));
    data2.add(DeveloperData(year: 2019, developers: 17000));
    data2.add(DeveloperData(year: 2020, developers: 18000));
    data2.add(DeveloperData(year: 2021, developers: 23000));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('line charts')),
      body: Center(
        child: SizedBox(
          width: 380,
          height: 600,
          child: SfCartesianChart(
            title: ChartTitle(
              text:
                  'Yearly Growth in the Flutter Community\n\n',
            ),
            tooltipBehavior: tooltipBehavior,
            legend: Legend(isVisible: true),
            series: [
              //ColumnSeries : 세로축 막대그래프
              //BarSeries : 가로축 막대 그래프
              LineSeries<DeveloperData, int>(
                name: 'site수',
                dataSource: data,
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
              LineSeries<DeveloperData, int>(
                name: 'site수',
                dataSource: data2,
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
              ColumnSeries<DeveloperData, int>(
                name: 'site수',
                dataSource: data2,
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
            // X축을 category로 표현
            primaryXAxis: CategoryAxis(
              title: AxisTitle(text: '년도'),
            ),
            // y축은 숫자로 표현
            primaryYAxis: NumericAxis(
              title: AxisTitle(text: '사이트 수'),
            ),
          ),
        ),
      ),
    );
  }
}
