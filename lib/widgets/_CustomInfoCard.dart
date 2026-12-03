import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class _CustomInfoCard extends StatelessWidget {
  final VoidCallback onClose;

  const _CustomInfoCard({required this.onClose});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Profile + Name + Address
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage('assets/user.jpg'), // Use NetworkImage if needed
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Jules Boutin", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text("Age 26"),
                        Text("7 Fairwood Circle, Brampton, Ontario", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(height: 10),

              // Rating Bar
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(4)),
                    child: Row(
                      children: [
                        Icon(Icons.star, color: Colors.white, size: 14),
                        SizedBox(width: 4),
                        Text("4.5", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Text("133 ratings and 16 reviews", style: TextStyle(fontSize: 12)),
                ],
              ),
              SizedBox(height: 8),

              // Description
              Text(
                "All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary.",
                style: TextStyle(fontSize: 12),
              ),
              SizedBox(height: 12),

              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ActionButton(text: "CHAT"),
                  _ActionButton(text: "RATE"),
                  _ActionButton(text: "REPORT", color: Colors.red),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String text;
  final Color color;

  const _ActionButton({required this.text, this.color = Colors.black});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color),
      ),
      child: Text(text),
    );
  }
}
