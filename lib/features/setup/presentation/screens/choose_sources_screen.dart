import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';
import 'fill_profile_screen.dart';

class ChooseSourcesScreen extends StatefulWidget {
  const ChooseSourcesScreen({super.key});

  @override
  State<ChooseSourcesScreen> createState() => _ChooseSourcesScreenState();
}

class _ChooseSourcesScreenState extends State<ChooseSourcesScreen> {
  final List<Map<String, String>> _sources = [
    {'name': 'CNBC', 'logo': '🏦'},
    {'name': 'Vice', 'logo': '🎮'},
    {'name': 'Vox', 'logo': '🎤'},
    {'name': 'BBC News', 'logo': '📺'},
    {'name': 'SCMP', 'logo': '📰'},
    {'name': 'CNN', 'logo': '📡'},
    {'name': 'MSN', 'logo': '💻'},
    {'name': 'CNET', 'logo': '📱'},
    {'name': 'USA Today', 'logo': '🇺🇸'},
  ];

  final Set<String> _following = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Choose your News Sources'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.black,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 8.0,
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                suffixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _sources.length,
              itemBuilder: (context, index) {
                final source = _sources[index];
                final isFollowing = _following.contains(source['name']);

                return Column(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: AppColors.extraLightGrey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          source['logo']!,
                          style: const TextStyle(fontSize: 32),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      source['name']!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 30,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFollowing
                              ? AppColors.primary
                              : AppColors.white,
                          foregroundColor: isFollowing
                              ? AppColors.white
                              : AppColors.primary,
                          side: BorderSide(color: AppColors.primary),
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            if (isFollowing) {
                              _following.remove(source['name']!);
                            } else {
                              _following.add(source['name']!);
                            }
                          });
                        },
                        child: Text(
                          isFollowing ? 'Following' : 'Follow',
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FillProfileScreen(),
                  ),
                );
              },
              child: const Text('Next'),
            ),
          ),
        ],
      ),
    );
  }
}
