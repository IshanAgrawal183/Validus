import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AllEventsPage extends StatelessWidget {
  final List<Map<String, String>> events;
  final Function(int) onDelete;
  final Function(int, Map<String, String>) onEdit;

  const AllEventsPage({
    super.key,
    required this.events,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFE50914),
        title: const Text(
          "All Events",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: events.isEmpty
          ? const Center(
        child: Text(
          "No events created yet.",
          style: TextStyle(fontSize: 18, color: Colors.black54),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event["name"] ?? "Untitled Event",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text("📍 Area: ${event["area"] ?? "N/A"}",
                      style: const TextStyle(color: Colors.black87)),
                  Text("🗓️ Date: ${event["date"] ?? "N/A"}",
                      style: const TextStyle(color: Colors.black87)),
                  Text("⏰ Time: ${event["time"] ?? "N/A"}",
                      style: const TextStyle(color: Colors.black87)),
                  Text("📶 Radius: ${event["radius"] ?? "N/A"} km",
                      style: const TextStyle(color: Colors.black87)),
                  Text("💰 Price: ₹${event["price"] ?? "N/A"}",
                      style: const TextStyle(color: Colors.black87)),

                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            _showEditDialog(context, index, event);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          icon: const Icon(Icons.edit,
                              color: Colors.white, size: 18),
                          label: const Text(
                            "Edit",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => onDelete(index),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          icon: const Icon(Icons.delete,
                              color: Colors.white, size: 18),
                          label: const Text(
                            "Delete",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ✅ EDIT EVENT DIALOG (fixed flex + white Update button)
  void _showEditDialog(BuildContext context, int index, Map<String, String> event) {
    final nameController = TextEditingController(text: event["name"]);
    final dateController = TextEditingController(text: event["date"]);
    final timeController = TextEditingController(text: event["time"]);
    final areaController = TextEditingController(text: event["area"]);
    final radiusController = TextEditingController(text: event["radius"]);
    final priceController = TextEditingController(text: event["price"]);
    String locationText = event["location"] ?? "Select Location on Map";
    String coordinates = event["coordinates"] ?? "";

    Future<void> pickDate() async {
      final picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2024),
        lastDate: DateTime(2030),
      );
      if (!context.mounted) return;
      if (picked != null) {
        dateController.text = DateFormat('dd-MM-yyyy').format(picked);
      }
    }

    Future<void> pickTime() async {
      final picked = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (!context.mounted) return;
      if (picked != null) {
        timeController.text = picked.format(context);
      }
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "Edit Event",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTextField("Event Name", nameController),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: pickDate,
                        child: AbsorbPointer(
                          child: _buildTextField(
                            "Date",
                            dateController,
                            icon: Icons.calendar_today,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: pickTime,
                        child: AbsorbPointer(
                          child: _buildTextField(
                            "Time",
                            timeController,
                            icon: Icons.access_time,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildTextField("Area", areaController),
                const SizedBox(height: 10),

                // ✅ FIXED LOCATION (no flex overflow)
                GestureDetector(
                  onTap: () {
                    locationText = "Selected from Map";
                    coordinates = "Lat: 21.176625, Lng: 79.061486";
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            locationText,
                            style: const TextStyle(color: Colors.black54),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (coordinates.isNotEmpty)
                          Flexible(
                            flex: 2,
                            child: Text(
                              coordinates,
                              textAlign: TextAlign.right,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        "Radius (km)",
                        radiusController,
                        inputType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildTextField(
                        "Price (₹)",
                        priceController,
                        inputType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "Cancel Edit",
                style: TextStyle(color: Colors.black54),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final updatedEvent = {
                  "name": nameController.text,
                  "date": dateController.text,
                  "time": timeController.text,
                  "area": areaController.text,
                  "radius": radiusController.text,
                  "price": priceController.text,
                  "location": locationText,
                  "coordinates": coordinates,
                };
                onEdit(index, updatedEvent);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE50914),
              ),
              child: const Text(
                "Update Event",
                style: TextStyle(color: Colors.white), // ✅ now white
              ),
            ),
          ],
        );
      },
    );
  }

  // ✅ Reusable Input Field
  Widget _buildTextField(
      String label,
      TextEditingController controller, {
        IconData? icon,
        TextInputType inputType = TextInputType.text,
      }) {
    return TextField(
      controller: controller,
      keyboardType: inputType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon != null ? Icon(icon, color: Colors.black45) : null,
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFE50914), width: 1.5),
        ),
      ),
    );
  }
}
