import 'package:flutter/material.dart';
import 'package:room_renovation_estimator/models/room_data.dart';
import 'package:room_renovation_estimator/models/paint_colors.dart';

import 'my_text_field.dart';
import 'my_button.dart';

class PaintTab extends StatefulWidget {
  final RoomData data;

  const PaintTab({required this.data, super.key});

  @override
  State<PaintTab> createState() => _PaintTabState();
}

class _PaintTabState extends State<PaintTab> {
  final TextEditingController _coverageCtrl =
      TextEditingController(); //controllers
  final TextEditingController _priceCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _coverageCtrl.text = widget.data.coverage.toString();
    _priceCtrl.text = widget.data.pricePerLiter.toString();
  }

  @override
  void dispose() {
    _coverageCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        MyTextField(
          hint: 'Coverage (m²/L)',
          controller: _coverageCtrl,
          onChanged: (val) {
            final number = double.tryParse(val);
            if (number != null && number > 0) {
              widget.data.coverage = number;
            }
          },
        ),
        const SizedBox(height: 20),
        MyTextField(
          hint: 'Price per liter (\$)',
          controller: _priceCtrl,
          onChanged: (val) {
            final number = double.tryParse(val);
            if (number != null && number > 0) {
              widget.data.pricePerLiter = number;
            }
          },
        ),
        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
          ),
          child: RadioGroup<int>(
            groupValue: widget.data.coats,
            onChanged: (val) {
              // onChanged can send null ,so i only save a real value
              //val = value of the tapped Radio (can be null)
              if (val != null) {
                setState(() {
                  //redraw the screen so dot move
                  widget.data.coats = val;
                });
              }
            },
            child: Row(
              children: <Widget>[
                const Text(
                  'Coats',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFB85042),
                  ),
                ),
                const Spacer(),
                Radio(value: 1, activeColor: const Color(0xFFB85042)),
                const Text(
                  '1',
                  style: TextStyle(fontSize: 20),
                ),
                Radio(value: 2, activeColor: const Color(0xFFB85042)),
                const Text(
                  '2',
                  style: TextStyle(fontSize: 20),
                ),
                Radio(value: 3, activeColor: const Color(0xFFB85042)),
                const Text(
                  '3',
                  style: TextStyle(fontSize: 20),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        //paint color: tap a dot to pick it
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Color: ${widget.data.paintColorName}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFB85042),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8, //space between dots
                runSpacing: 8, //space between lines if they wrap
                children: paintColors.entries.map((entry) {
                  final isSelected = entry.key == widget.data.paintColorName;
                  return Tooltip(
                    message: entry.key,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          widget.data.paintColorName = entry.key;
                        });
                      },
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: entry.value,
                          shape: BoxShape.circle,
                          //rust ring on the picked color, thin grey edge on the rest
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFB85042)
                                : Colors.black26,
                            width: isSelected ? 3 : 1,
                          ),
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                size: 18,
                                color: Colors.black54,
                              )
                            : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        MyButton(
          text: 'Next',
          onPressed: () {
            FocusScope.of(context).unfocus();
            try {
              final coverage = double.parse(_coverageCtrl.text);
              final price = double.parse(_priceCtrl.text);
              if (coverage <= 0 || price <= 0) {
                throw Exception('Must be greater than 0');
              }
              widget.data.coverage = coverage;
              widget.data.pricePerLiter = price;
              DefaultTabController.of(context).animateTo(2);
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please enter numbers greater than 0'),
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
