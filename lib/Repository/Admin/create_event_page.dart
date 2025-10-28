import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CreateEventPage extends StatefulWidget {
  final Function(Map<String, String>) onAddEvent;

  const CreateEventPage({super.key, required this.onAddEvent});

  @override
  State<CreateEventPage> createState() => _CreateEventPageState();
}

class _CreateEventPageState extends State<CreateEventPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final dateController = TextEditingController();
  final timeController = TextEditingController();
  final areaController = TextEditingController();
  final radiusController = TextEditingController();
  final priceController = TextEditingController();

  String locationText = "Select Location on Map";
  String coordinates = "";

  // ✅ Date Picker
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (!mounted) return;
    if (picked != null) {
      setState(() {
        dateController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
  }

  // ✅ Time Picker
  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (!mounted) return;
    if (picked != null) {
      setState(() {
        timeController.text = picked.format(context);
      });
    }
  }

  // ✅ Submit New Event
  void _submitEvent() {
    if (!_formKey.currentState!.validate()) return;

    final newEvent = {
      "name": nameController.text,
      "date": dateController.text,
      "time": timeController.text,
      "area": areaController.text,
      "radius": radiusController.text,
      "price": priceController.text,
      "location": locationText,
      "coordinates": coordinates,
    };

    // ✅ Pass event data to parent (AdminPage)
    widget.onAddEvent(newEvent);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("✅ Event Created Successfully!")),
    );

    // Clear fields after creation
    nameController.clear();
    dateController.clear();
    timeController.clear();
    areaController.clear();
    radiusController.clear();
    priceController.clear();
    setState(() {
      locationText = "Select Location on Map";
      coordinates = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFE50914),
        title: const Text(
          "Create Event",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTextField("Event Name", nameController),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: _pickDate,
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
                        onTap: _pickTime,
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
                const SizedBox(height: 12),

                _buildTextField("Area", areaController),
                const SizedBox(height: 12),

                // ✅ Location Selector (Fixed Flex Overflow)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      locationText = "Location selected from map";
                      coordinates = "Lat: 21.176625, Lng: 79.061486";
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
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
                const SizedBox(height: 12),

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
                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: _submitEvent,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE50914),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Create Event",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ✅ Reusable Text Field
  Widget _buildTextField(
      String label,
      TextEditingController controller, {
        IconData? icon,
        TextInputType inputType = TextInputType.text,
      }) {
    return TextFormField(
      controller: controller,
      keyboardType: inputType,
      validator: (value) =>
      (value == null || value.isEmpty) ? "Enter $label" : null,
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
