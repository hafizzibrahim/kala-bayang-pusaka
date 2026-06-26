import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TimerController extends GetxController with WidgetsBindingObserver {
  // 3 hours = 10800 seconds
  final RxInt remainingSeconds = 10800.obs;
  Timer? _timer;
  
  static const String _keyLastBackgroundTime = 'last_background_time';
  static const String _keyRemainingSeconds = 'remaining_seconds';

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    _loadState();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      _saveState();
    } else if (state == AppLifecycleState.resumed) {
      _calculateBackgroundTime();
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> _saveState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyRemainingSeconds, remainingSeconds.value);
    await prefs.setInt(_keyLastBackgroundTime, DateTime.now().millisecondsSinceEpoch);
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    final savedSeconds = prefs.getInt(_keyRemainingSeconds);
    if (savedSeconds != null) {
      remainingSeconds.value = savedSeconds;
    }
    await _calculateBackgroundTime();
    _startTimer();
  }

  Future<void> _calculateBackgroundTime() async {
    final prefs = await SharedPreferences.getInstance();
    final lastTime = prefs.getInt(_keyLastBackgroundTime);
    
    if (lastTime != null) {
      final lastDateTime = DateTime.fromMillisecondsSinceEpoch(lastTime);
      final difference = DateTime.now().difference(lastDateTime).inSeconds;
      
      if (difference > 0) {
        if (remainingSeconds.value > difference) {
          remainingSeconds.value -= difference;
        } else {
          remainingSeconds.value = 0;
        }
      }
      
      await prefs.remove(_keyLastBackgroundTime);
    }
  }
}
