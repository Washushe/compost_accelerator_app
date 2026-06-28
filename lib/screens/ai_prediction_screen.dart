import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AIPredictionScreen extends StatelessWidget {
  const AIPredictionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text('AI Predicted Compost Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: true),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [FlSpot(0, 3), FlSpot(1, 1), FlSpot(2, 4), FlSpot(3, 3), FlSpot(4, 5)],
                    isCurved: true,
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          const Expanded(
            child: SingleChildScrollView(
              child: Text('AI Insights & Predictions:\n\n'
                  '1. Predicted Optimal Harvest: in 12 days\n'
                  '2. Expected Efficiency: 94%\n'
                  '3. Recommended Action: Increase aeration slightly\n'
                  '4. Confidence Level: 89%'),
            ),
          )
        ],
      ),
    );
  }
}
