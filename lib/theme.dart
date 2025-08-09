import 'package:flutter/material.dart';
import 'package:newzler/uihelper/global.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({Key? key}) : super(key: key);

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  String _selectedTheme = "Day"; // Tracks the selected theme (Day, Night, Auto)
  TimeOfDay? _fromTime; // Holds the "From Time"
  TimeOfDay? _toTime; // Holds the "To Time"

  // Function to pick a time
  Future<TimeOfDay?> _pickTime(BuildContext context) async {
    return await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          'Theme',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            // Day Option
            ListTile(
              title: const Text("Day"),
              trailing: Icon(
                _selectedTheme == "Day"
                    ? Icons.check_circle_outlined
                    : Icons.radio_button_unchecked,
                color: Colors.blue,
              ),
              onTap: () {
                setState(() {
                  _selectedTheme = "Day";
                });
              },
            ),
            // Night Option
            ListTile(
              title: const Text("Night"),
              trailing: Icon(
                _selectedTheme == "Night"
                    ? Icons.check_circle_outlined
                    : Icons.radio_button_unchecked,
                color: Colors.blue,
              ),
              onTap: () {
                setState(() {
                  _selectedTheme = "Night";
                });
              },
            ),
            // Auto Option
            ListTile(
              title: const Text("Auto"),
              trailing: Icon(
                _selectedTheme == "Auto"
                    ?Icons.check_circle_outlined
                    : Icons.radio_button_unchecked,
                color: Colors.blue,
              ),
              onTap: () {
                setState(() {
                  _selectedTheme = "Auto";
                });
              },
            ),
            // Show time pickers if Auto is selected
            if (_selectedTheme == "Auto") ...[
              const SizedBox(height: 20),
             Textstyle(size: 10, txt: 'your night mode time', fontweight: FontWeight.w600),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      TimeOfDay? pickedTime = await _pickTime(context);
                      if (pickedTime != null) {
                        setState(() {
                          _fromTime = pickedTime;
                        });
                      }
                    },
                    child: Text(
                      _fromTime == null
                          ? "From Time"
                          : _fromTime!.format(context),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      TimeOfDay? pickedTime = await _pickTime(context);
                      if (pickedTime != null) {
                        setState(() {
                          _toTime = pickedTime;
                        });
                      }
                    },
                    child: Text(
                      _toTime == null
                          ? "To Time"
                          : _toTime!.format(context),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
