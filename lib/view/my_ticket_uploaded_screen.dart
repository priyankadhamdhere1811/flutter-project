import 'package:dummy_firebase/model/ticket_model_class.dart';
import 'package:flutter/material.dart';
import '../controller/ticket_controller.dart';

class UploadedTicketsScreen extends StatefulWidget {
  const UploadedTicketsScreen({super.key});

  @override
  State<UploadedTicketsScreen> createState() => _UploadedTicketsScreenState();
}

class _UploadedTicketsScreenState extends State<UploadedTicketsScreen> {
  final TicketController _controller = TicketController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Uploaded Tickets"),
        centerTitle: true,
      ),
      body: StreamBuilder<List<TicketModel>>(
        stream: _controller.streamUploadedTickets(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No uploaded tickets found."));
          }

          final tickets = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: tickets.length,
            itemBuilder: (context, index) {
              final ticket = tickets[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.upload_file, color: Colors.blue),
                  title: Text(ticket.title.isNotEmpty ? ticket.title : ticket.category,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    "Category: ${ticket.category}\nDate & Time: ${ticket.date} ${ticket.time}",
                  ),
                  trailing: Text("₹${ticket.price}",
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
