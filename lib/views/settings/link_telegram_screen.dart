import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/profile_controller.dart';
import '../../controllers/settings_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';

class LinkTelegramScreen extends StatefulWidget {
  const LinkTelegramScreen({super.key});

  @override
  State<LinkTelegramScreen> createState() => _LinkTelegramScreenState();
}

class _LinkTelegramScreenState extends State<LinkTelegramScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SettingsController>().generateTelegramCode();
    });
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsController>();
    final profile = context.watch<ProfileController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Link Telegram')),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.xl),
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Telegram Linking Code',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              Text(
                settings.telegramCode,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                profile.telegramLinked
                    ? 'Telegram is already linked for this mock account.'
                    : 'Copy this six-digit code, then tap Open Telegram to simulate linking.',
              ),
              const SizedBox(height: 24),
              AppButton(
                label: 'Copy Code',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Code copied to clipboard (simulated)'),
                    ),
                  );
                },
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primaryBlue,
              ),
              const SizedBox(height: 12),
              AppButton(
                label: profile.telegramLinked ? 'Linked' : 'Open Telegram',
                onPressed: profile.telegramLinked
                    ? null
                    : () async {
                        final messenger = ScaffoldMessenger.of(context);
                        await context.read<ProfileController>().linkTelegram();
                        if (!mounted) {
                          return;
                        }
                        messenger.showSnackBar(
                          const SnackBar(
                            content: Text('Telegram linked successfully'),
                          ),
                        );
                      },
                isLoading: profile.isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
