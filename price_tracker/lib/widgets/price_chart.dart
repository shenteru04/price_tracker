import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/price_entry.dart';

class PriceChart extends StatelessWidget {
  final List<PriceEntry> priceEntries;

  PriceChart({required this.priceEntries});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: true),
          lineBarsData: [
            LineChartBarData(
              spots: priceEntries.map((entry) {
                return FlSpot(
                  entry.date.millisecondsSinceEpoch.toDouble(),
                  entry.price,
                );
              }).toList(),
              isCurved: true,
              
              barWidth: 3,
              belowBarData: BarAreaData(show: false),
            ),
          ],
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
        ),
      ),
    );
  }
}
