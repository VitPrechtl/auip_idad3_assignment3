import 'package:flutter/material.dart';

class Booking {
  final String id;
  final String type;
  final DateTime dateTime;
  final String note;
  Booking({required this.id, required this.type, required this.dateTime, this.note = ''});
}

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  final List<Booking> _bookings = [];
  String _selectedType = 'Restaurant (Meal)';
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final TextEditingController _noteController = TextEditingController();

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(context: context, initialDate: now, firstDate: now, lastDate: now.add(const Duration(days: 365)));
    if (d != null) setState(() => _selectedDate = d);
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (t != null) setState(() => _selectedTime = t);
  }

  void _submit() {
    if (_selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select date and time')));
      return;
    }
    final dt = DateTime(_selectedDate!.year, _selectedDate!.month, _selectedDate!.day, _selectedTime!.hour, _selectedTime!.minute);
    final booking = Booking(id: DateTime.now().millisecondsSinceEpoch.toString(), type: _selectedType, dateTime: dt, note: _noteController.text.trim());
    setState(() {
      _bookings.add(booking);
      _noteController.clear();
      _selectedDate = null;
      _selectedTime = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking created')));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Create Booking', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedType,
                      items: const [
                        DropdownMenuItem(value: 'Restaurant (Meal)', child: Text('Restaurant (Meal)')),
                        DropdownMenuItem(value: 'Extra Night (Room)', child: Text('Extra Night (Room)')),
                        DropdownMenuItem(value: 'Other Hotel', child: Text('Other Hotel')),
                      ],
                      onChanged: (v) => setState(() => _selectedType = v ?? _selectedType),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(onPressed: _pickDate, icon: const Icon(Icons.calendar_today), label: Text(_selectedDate == null ? 'Choose date' : '${_selectedDate!.toLocal()}'.split(' ')[0])),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(onPressed: _pickTime, icon: const Icon(Icons.schedule), label: Text(_selectedTime == null ? 'Choose time' : _selectedTime!.format(context))),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(controller: _noteController, decoration: const InputDecoration(labelText: 'Notes (optional)')),
                    const SizedBox(height: 12),
                    ElevatedButton(onPressed: _submit, child: const Text('Create Booking')),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Align(alignment: Alignment.centerLeft, child: Text('Your Bookings', style: TextStyle(fontWeight: FontWeight.bold))),
            const SizedBox(height: 8),
            if (_bookings.isEmpty) const Center(child: Padding(padding: EdgeInsets.symmetric(vertical: 24), child: Text('No bookings yet')))
            else
              ..._bookings.map((b) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.event_note),
                      title: Text(b.type),
                      subtitle: Text('${b.dateTime.toLocal()}\n${b.note}'),
                      isThreeLine: true,
                    ),
                  ))
          ],
        ),
      ),
    );
  }
}
