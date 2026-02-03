import 'package:flutter/material.dart';
import 'home_controller.dart';
import '../qr_code/qr_code_view.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/ticket.dart';

class HomeView extends StatefulWidget {
  final HomeController controller;
  const HomeView({super.key, required this.controller});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            widget.controller.addTicket();
          });
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QrCodeView(
                    homeController: widget.controller,
                  ),
                ),
              );
              setState(() {});
            },
            child: const Text('Scan QR'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.controller.tickets.length,
              itemBuilder: (_, i) {
                final t = widget.controller.tickets[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.name, style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(t.status.name),
                        const SizedBox(height: 12),
                        Center(
                          child: QrImageView(
                            data: t.id,
                            size: 180,
                          ),
                        ),
                        if (t.status == TicketStatus.redeemed)
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton.icon(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    title: const Text('Hapus ticket?'),
                                    actions: [
                                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
                                      TextButton(
                                        onPressed: () {
                                          widget.controller.removeTicket(t.id);
                                          Navigator.pop(context);
                                          setState(() {});
                                        },
                                        child: const Text('Hapus'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                              label: const Text('Remove', style: TextStyle(color: Colors.red)),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
