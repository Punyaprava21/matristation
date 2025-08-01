import 'package:flutter/material.dart';

class AccountSettingsWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const AccountSettingsWidget({
    required this.title,
    required this.icon,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.green[700],
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(title),
      onTap: onTap,
    );
  }
}
