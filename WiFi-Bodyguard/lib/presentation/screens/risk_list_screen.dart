import 'package:flutter/material.dart';
import '../../data/datasources/database_helper.dart';
import '../../domain/entities/ap_risk.dart';

class RiskListScreen extends StatelessWidget {
  const RiskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('История рисков')),
      body: FutureBuilder<List<ApRisk>>(
        future: DatabaseHelper.fetchRisks(),
        builder: (c, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final risks = snap.data!;
          return ListView.builder(
            itemCount: risks.length,
            itemBuilder: (_, i) {
              final r = risks[i];
              return ListTile(
                title: Text(r.ssid),
                subtitle: Text(
                    '${r.bssid}\n${r.ts?.toLocal()}'),
                trailing: Chip(
                  label: Text('${(r.risk * 100).toStringAsFixed(0)}%'),
                  backgroundColor: r.risk > 0.9 ? Colors.red : Colors.orange,
                ),
              );
            },
          );
        },
      ),
    );
  }
}