import '../models/ticket.dart';
import 'package:uuid/uuid.dart';

class HomeController {
  final List<Ticket> tickets = [];

  void addTicket() {
    tickets.add(
      Ticket(
        id: const Uuid().v4(),
        name: 'Ticket ${tickets.length + 1}',
      ),
    );
  }

  void redeem(String id) {
    final ticket = tickets.firstWhere((t) => t.id == id);
    ticket.status = TicketStatus.redeemed;
  }

  void removeTicket(String id) {
    tickets.removeWhere((t) => t.id == id);
  }
}
