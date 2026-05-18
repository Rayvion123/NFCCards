import 'package:flutter/material.dart';

import '../models/business_hour.dart';

class BusinessHoursWidget extends StatefulWidget {
  final List<BusinessHour> hours;

  const BusinessHoursWidget({super.key, required this.hours});

  @override
  State<BusinessHoursWidget> createState() => _BusinessHoursWidgetState();
}

class _BusinessHoursWidgetState extends State<BusinessHoursWidget> {
  Future pickTime(int index, bool isOpen, List<BusinessHour> hours) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    setState(() {
      if (isOpen) {
        hours[index].open = time;
      } else {
        hours[index].close = time;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: widget.hours.length,
        itemBuilder: (context, index) {
          final item = widget.hours[index];

          return ListTile(
            leading: Text(item.day),

            title: item.isOpen
                ? Row(
                    children: [
                      TextButton(
                        onPressed: () => pickTime(index, true, widget.hours),
                        child: Text(item.open?.format(context) ?? "Open"),
                      ),

                      const Text(" - "),

                      TextButton(
                        onPressed: () => pickTime(index, false, widget.hours),
                        child: Text(item.close?.format(context) ?? "Close"),
                      ),
                    ],
                  )
                : const Text("Closed"),

            trailing: SizedBox(
              width: 24,
              child: Switch(
                value: item.isOpen,
                thumbColor: WidgetStateProperty.all(Colors.white),
                inactiveTrackColor: Colors.grey,
                activeTrackColor: Theme.of(context).primaryColor,
                onChanged: (v) {
                  setState(() {
                    item.isOpen = v;
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
