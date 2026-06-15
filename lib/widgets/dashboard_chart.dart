import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';


class DashboardChart extends StatelessWidget {
  const DashboardChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: true),

        titlesData: const FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true),
          ),
        ),

        borderData: FlBorderData(show: false),

        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            spots: const [
              FlSpot(0, 10),
              FlSpot(1, 20),
              FlSpot(2, 15),
              FlSpot(3, 30),
              FlSpot(4, 25),
              FlSpot(5, 40),
            ],
          ),
        ],
      ),
    );
  }
}