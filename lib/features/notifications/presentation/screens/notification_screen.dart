import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Notification'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Today, April 22',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _notificationItem(
            'BBC News',
            'has posted new europe news "Ukraine\'s President Pele..."',
            '15m ago',
            true,
          ),
          _notificationItem(
            'Madelyn Saris',
            'is now following you',
            '1h ago',
            false,
          ),
          _notificationItem(
            'Omar Mendilo',
            'comment to your news "Minting Your First NFT: A..."',
            '1h ago',
            false,
          ),
          const SizedBox(height: 24),
          const Text(
            'Yesterday, April 21',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _notificationItem(
            'Marley Botesh',
            'is now following you',
            '1 day ago',
            false,
          ),
          _notificationItem(
            'Madelyn Saris',
            'likes your news "Minting Your First NFT: A..."',
            '1 day ago',
            false,
          ),
          _notificationItem(
            'CNN',
            'has posted new travel news "Her train broke down. Her pho..."',
            '1 day ago',
            false,
          ),
        ],
      ),
    );
  }

  Widget _notificationItem(
    String name,
    String action,
    String time,
    bool isBlue,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isBlue ? AppColors.extraLightGrey : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.extraLightGrey,
              child: Text(name[0]),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 13,
                      ),
                      children: [
                        TextSpan(
                          text: name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: ' $action'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: const TextStyle(
                      color: AppColors.textBody,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            if (action.contains('following'))
              SizedBox(
                height: 30,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onPressed: () {},
                  child: const Text('Follow', style: TextStyle(fontSize: 10)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
