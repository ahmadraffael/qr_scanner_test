enum TicketStatus { unredeemed, redeemed }

class Ticket {
  final String id;
  final String name;
  TicketStatus status;

  Ticket({
    required this.id,
    required this.name,
    this.status = TicketStatus.unredeemed,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['id'],
      name: json['name'],
      status: json['status'] == 'redeemed'
          ? TicketStatus.redeemed
          : TicketStatus.unredeemed,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status.name,
    };
  }
}
