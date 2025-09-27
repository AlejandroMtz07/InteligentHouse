import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DataGraphic extends StatefulWidget {
  const DataGraphic({super.key, required this.data});

  final List<String> data;

  @override
  State<DataGraphic> createState() => DataGraphicState();
}

class DataGraphicState extends State<DataGraphic> {

  List<FlSpot> convertData(){

    List<int> convertedList = widget.data.map(int.parse).toList();
    List<FlSpot> dots = [];
    for(int i=0; i<widget.data.length; i++){
      dots.add(FlSpot(i.toDouble(), convertedList[i].toDouble()));
    }

    return dots;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AspectRatio(
          aspectRatio: 2.0,
          child: Column(
            children: [
              Text('Temperature'),
              Expanded(
                child: LineChart(
                  LineChartData(
                    //Delete the grid help
                    gridData: FlGridData(show: true),
                    backgroundColor: Colors.blueAccent.withValues(alpha: 0.2),
                    lineBarsData: [
                      LineChartBarData(
                        spots: convertData(),
                        belowBarData: BarAreaData(
                          show: true,
                          color: Colors.pink.withValues(alpha: 0.2)
                        ),
                        dashArray: [18,6]
                      )
                    ]
                  ),
                ),
              ),
            ],
          )
        ),
      ),
    );
  }
}
