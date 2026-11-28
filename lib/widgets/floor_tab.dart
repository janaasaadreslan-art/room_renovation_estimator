import 'package:flutter/material.dart';
import 'package:room_renovation_estimator/models/room_data.dart';

import 'my_text_field.dart';
import 'my_button.dart';

class FloorTab extends StatefulWidget {
  final RoomData data;

  const FloorTab({required this.data, super.key});

  @override
  State<FloorTab> createState() => _FloorTabState();
}

class _FloorTabState extends State<FloorTab> {
  final TextEditingController _tilePriceCtrl =
      TextEditingController(); //controllers
  final TextEditingController _rollPriceCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tilePriceCtrl.text = widget.data.pricePerTile.toString();
    _rollPriceCtrl.text = widget.data.pricePerRoll.toString();
  }

  @override
  void dispose() {
    _tilePriceCtrl.dispose();
    _rollPriceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DropdownMenu<double>(
          label: const Text('Tile size'),
          initialSelection: widget.data.tileSizeCm,
          expandedInsets: EdgeInsets.zero,
          //full width
          onSelected: (val) {
            if (val != null) {
              setState(() {
                widget.data.tileSizeCm = val;
              });
            }
          },
          dropdownMenuEntries: const [
            DropdownMenuEntry(value: 30.0, label: '30 x 30 cm'),
            DropdownMenuEntry(value: 45.0, label: '45 x 45 cm'),
            DropdownMenuEntry(value: 60.0, label: '60 x 60 cm'),
          ],
        ),
        const SizedBox(height: 20),
        MyTextField(
          hint: 'Price per tile (\$)',
          controller: _tilePriceCtrl,
          onChanged: (val) {
            final number = double.tryParse(val);
            if (number != null && number > 0) {
              widget.data.pricePerTile = number;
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
          child: Row(
            children: [
              const Text(
                'Add 10% waste',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFB85042),
                ),
              ),
              const Spacer(),
              Checkbox(
                value: widget.data.wastePercent > 0,
                activeColor: const Color(0xFFB85042),
                onChanged: (value) {
                  setState(() {
                    //true or false if waste more than 0
                    widget.data.wastePercent = value == true
                        ? 10.0
                        : 0.0; //if checked 10 else 0
                  });
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        DropdownMenu<double>(
          label: const Text('Wallpaper roll size'),
          initialSelection: widget.data.rollWidth,
          expandedInsets: EdgeInsets.zero,
          //full width
          onSelected: (val) {
            if (val != null) {
              setState(() {
                widget.data.rollWidth = val;
              });
            }
          },
          dropdownMenuEntries: const [
            DropdownMenuEntry(value: 0.53, label: '0.53 x 10 m'),
            DropdownMenuEntry(value: 0.70, label: '0.70 x 10 m'),
            DropdownMenuEntry(value: 1.06, label: '1.06 x 10 m'),
          ],
        ),
        const SizedBox(height: 20),
        MyTextField(
          hint: 'Price per roll (\$)',
          controller: _rollPriceCtrl,
          onChanged: (val) {
            final number = double.tryParse(val);
            if (number != null && number > 0) {
              widget.data.pricePerRoll = number;
            }
          },
        ),
        const SizedBox(height: 12),

        MyButton(
          text: 'Calculate',
          onPressed: () {
            FocusScope.of(context).unfocus();
            try {
              final tilePrice = double.parse(_tilePriceCtrl.text);
              final rollPrice = double.parse(_rollPriceCtrl.text);
              if (tilePrice <= 0 || rollPrice <= 0) {
                throw Exception('Must be greater than 0');
              }
              widget.data.pricePerTile = tilePrice;
              widget.data.pricePerRoll = rollPrice;
              DefaultTabController.of(context).animateTo(3);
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
