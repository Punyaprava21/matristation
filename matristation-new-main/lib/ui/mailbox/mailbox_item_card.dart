import 'package:flutter/material.dart';
import '../../controller/mailbox_controller.dart';

class MailboxItemCard extends StatelessWidget {
  final MailboxItem item;
  final VoidCallback onTap;
  final VoidCallback? onMessageTap;
  final VoidCallback? onCallTap;
  final VoidCallback? onAccept;
  final VoidCallback? onDecline;
  final bool showRequestActions;
  final bool showCallAction;

  const MailboxItemCard({
    Key? key,
    required this.item,
    required this.onTap,
    this.onMessageTap,
    this.onCallTap,
    this.onAccept,
    this.onDecline,
    this.showRequestActions = false,
    this.showCallAction = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: Colors.white, // Light beige background matching image
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 0.3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.only(right: 20),
          child: Row(
            children: [
              // Profile Image Section
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!, width: 1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: item.profileImage.isNotEmpty
                      ? Image.network(
                          item.profileImage,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return _buildDefaultAvatar();
                          },
                        )
                      : _buildDefaultAvatar(),
                ),
              ),

              SizedBox(width: 16),

              // Profile Information Section
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile ID
                    Text(
                      item.id,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF2C3E50),
                        letterSpacing: 0.5,
                      ),
                    ),

                    SizedBox(height: 4),

                    // Name in Pink/Magenta
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(
                            0xFFE91E63), // Pink/Magenta color matching image
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: 6),

                    // Profession and Location
                    Text(
                      '${item.profession}, ${item.address}',
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF757575), // Gray color matching image
                        fontWeight: FontWeight.w400,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),

              SizedBox(width: 12),

              // Status and Action Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Status Text
                  Text(
                    'Pending',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF9E9E9E), // Light gray matching image
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 12),

                  // View & Reply Button
                  GestureDetector(
                    onTap: onMessageTap ?? onTap,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                      decoration: BoxDecoration(
                        color: Color(0xFF00838F), // Teal color matching image
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'View & Reply',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDefaultAvatar() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFB74D), // Orange gradient for avatar
            Color(0xFFFF8A65),
          ],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.person,
          color: Colors.white,
          size: 40,
        ),
      ),
    );
  }
}
