import 'package:flutter/material.dart';
import '../../controller/chat_controller.dart';

class ChatItemCard extends StatelessWidget {
  final ChatItem chatItem;
  final VoidCallback onTap;
  final VoidCallback? onCallTap;
  final VoidCallback? onMenuTap;
  final bool showCallButton;
  final String? offerAmount;
  final bool isInactive;

  const ChatItemCard({
    Key? key,
    required this.chatItem,
    required this.onTap,
    this.onCallTap,
    this.onMenuTap,
    this.showCallButton = false,
    this.offerAmount,
    this.isInactive = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey[500]!,
            width: 0.6,
          ),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Image with Badge
            Stack(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!, width: 0.5),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: chatItem.profileImage.isNotEmpty
                        ? Image.network(
                      chatItem.profileImage,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: Icon(
                            Icons.person,
                            color: Colors.grey[600],
                            size: 24,
                          ),
                        );
                      },
                    )
                        : Container(
                      color: Colors.grey[300],
                      child: Icon(
                        Icons.person,
                        color: Colors.grey[600],
                        size: 24,
                      ),
                    ),
                  ),
                ),
                // Status Badge (bottom right of profile image)
                if (chatItem.isOnline)
                  Positioned(
                    bottom: -2,
                    right: -2,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
                // Online indicator (top right)
                if (chatItem.isOnline)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: 12),
            // Chat Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and Timestamp Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          chatItem.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: isInactive ? Colors.grey[400] : Colors.black87,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        chatItem.timestamp,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  // Message Row
                  Row(
                    children: [
                      // Message Status Icon
                      if (chatItem.lastSeen != null) ...[
                        Icon(
                          chatItem.callType == 'delivered'
                              ? Icons.done_all
                              : chatItem.callType == 'sent'
                              ? Icons.done
                              : Icons.access_time,
                          size: 16,
                          color: chatItem.callType == 'delivered'
                              ? Colors.blue
                              : Colors.grey[500],
                        ),
                        SizedBox(width: 4),
                      ],
                      // Message Text
                      Expanded(
                        child: Text(
                          chatItem.lastMessage,
                          style: TextStyle(
                            fontSize: 14,
                            color: isInactive ? Colors.grey[400] : Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                  // Offer Badge
                  if (offerAmount != null) ...[
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.local_offer,
                            size: 14,
                            color: Colors.white,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Your Offer: $offerAmount',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  // Inactive Status
                  if (isInactive) ...[
                    SizedBox(height: 4),
                    Text(
                      'Ad inactive. Chat will be deleted in 10 days',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.pink[300],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: 8),
            // Menu Button
            GestureDetector(
              onTap: onMenuTap ?? () {},
              child: Container(
                padding: EdgeInsets.all(4),
                child: Icon(
                  Icons.more_vert,
                  size: 20,
                  color: Colors.grey[600],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}