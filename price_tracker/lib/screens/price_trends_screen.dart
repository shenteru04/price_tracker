import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/price_provider.dart';
import '../models/price_entry.dart';

class PriceTrendsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final priceProvider = Provider.of<PriceProvider>(context);
    List<PriceEntry> priceEntries = priceProvider.priceEntries;

    // Sort price entries by date
    priceEntries.sort((a, b) => a.date.compareTo(b.date));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "📈Price Trends",
         style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600, // Semi-bold for a modern touch
          color: Colors.white,
          letterSpacing: 1.2, // Slight spacing for a sleek effect
          fontFamily: 'Roboto', // Change to a modern font
      ),
        ),
        
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.3),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color.fromARGB(255, 21, 161, 196), const Color.fromARGB(255, 38, 150, 85),const Color.fromARGB(255, 46, 185, 162)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
             ),
             ),
             ), // Soft shadow
        shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
      bottom: Radius.circular(15),
      ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/header.jpg"), // Background image
            fit: BoxFit.cover,
          ),
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Section
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                "Latest Price Trends",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            // Chart Container
            Expanded(
              child: priceEntries.isEmpty
                  ? Center(
                      child: Text(
                        "No price data available",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    )
                  : Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceEvenly,
                          maxY: priceEntries.isEmpty
                              ? 100
                              : priceEntries.map((e) => e.price).reduce((a, b) => a > b ? a : b) + 10,
                          barTouchData: BarTouchData(
                            enabled: true,
                            touchTooltipData: BarTouchTooltipData(
                              tooltipBgColor: Colors.black.withOpacity(0.7),
                              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                                return BarTooltipItem(
                                  '\₱${rod.toY.toStringAsFixed(2)}',
                                  TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                );
                              },
                            ),
                          ),
                          titlesData: FlTitlesData(
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 40,
                                getTitlesWidget: (value, meta) {
                                  return Padding(
                                    padding: EdgeInsets.only(right: 8),
                                    child: Text(
                                      '\₱${value.toStringAsFixed(0)}',
                                      style: TextStyle(color: Colors.white, fontSize: 12),
                                    ),
                                  );
                                },
                              ),
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  final date = DateTime.fromMillisecondsSinceEpoch(value.toInt());
                                  return Padding(
                                    padding: EdgeInsets.only(top: 8),
                                    child: Text(
                                      '${date.day}/${date.month}',
                                      style: TextStyle(color: Colors.white, fontSize: 12),
                                    ),
                                  );
                                },
                              ),
                            ),
                            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          ),
                          gridData: FlGridData(show: false),
                          borderData: FlBorderData(show: false),
                          barGroups: priceEntries.map((entry) {
                            return BarChartGroupData(
                              x: entry.date.millisecondsSinceEpoch,
                              barRods: [
                                BarChartRodData(
                                  toY: entry.price,
                                  color: Colors.blueAccent,
                                  width: 16,
                                  borderRadius: BorderRadius.circular(4),
                                  backDrawRodData: BackgroundBarChartRodData(
                                    show: true,
                                    toY: priceEntries.map((e) => e.price).reduce((a, b) => a > b ? a : b) + 10,
                                    color: Colors.grey.withOpacity(0.2),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
