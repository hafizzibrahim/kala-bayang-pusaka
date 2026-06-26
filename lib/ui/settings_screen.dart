import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.abyssalBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 64.0, vertical: 32.0),
          child: Row(
            children: [
              // Left Panel (Settings Menu)
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SETTINGS',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        color: AppColors.kalaRed,
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    // Mock Settings Options
                    Expanded(
                      child: ListView(
                        children: [
                          _buildSliderSetting(context, 'BGM Volume', 0.8),
                          const SizedBox(height: 16),
                          _buildSliderSetting(context, 'SFX Volume', 1.0),
                          const SizedBox(height: 16),
                          _buildSwitchSetting(context, 'Haptic Feedback', true),
                          const SizedBox(height: 16),
                          _buildSwitchSetting(context, 'Show Timer HUD', true),
                        ],
                      ),
                    ),
                    
                    // Back Button
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Text(
                        'BACK',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.ghostWhite,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Right Panel (Empty for now, could be setting descriptions or preview)
              Expanded(flex: 3, child: Container()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSliderSetting(BuildContext context, String title, double value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.ghostWhite,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Slider(
                value: value,
                onChanged: (val) {},
                activeColor: AppColors.kalaRed,
                inactiveColor: AppColors.twilightGrey,
              ),
            ),
            Text(
              '${(value * 100).toInt()}%',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.fadedUI,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSwitchSetting(BuildContext context, String title, bool value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.ghostWhite,
          ),
        ),
        Switch(
          value: value,
          onChanged: (val) {},
          activeColor: AppColors.kalaRed,
          activeTrackColor: AppColors.corruptedGlow,
          inactiveThumbColor: AppColors.fadedUI,
          inactiveTrackColor: AppColors.twilightGrey,
        ),
      ],
    );
  }
}
