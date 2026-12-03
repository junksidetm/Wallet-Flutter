import 'package:flutter_riverpod/flutter_riverpod.dart';

final greetingServiceProvider = Provider<GreetingService>((ref) {
  return GreetingService();
});

class GreetingService {
  String getGreeting({String? userName}) {
    final now = DateTime.now();
    final hour = now.hour;
    final day = now.weekday; // 1 = Monday, 7 = Sunday
    final dayOfMonth = now.day;
    final month = now.month;
    final name = (userName != null && userName.trim().isNotEmpty)
        ? userName.trim()
        : 'Friend';

    // 1. Festivals & Holidays
    if (month == 1 && dayOfMonth == 1) {
      return 'Happy New Year, $name! 🎉 Start strong.';
    }
    if (month == 1 && dayOfMonth == 26) return 'Happy Republic Day, $name! 🇮🇳';
    if (month == 8 && dayOfMonth == 15) return 'Happy Independence Day, $name! 🇮🇳';
    if (month == 10 && dayOfMonth == 2) return 'Gandhi Jayanti, $name 🙏';
    if (month == 12 && dayOfMonth == 25) return 'Merry Christmas, $name! 🎄';

    // 2. Time-of-Day Expressive Phrases (6+ per window, rotating cleanly)
    final List<String> phrases;
    if (hour >= 5 && hour < 12) {
      phrases = [
        if (day == 1)
          'Good morning, $name! Start the week right'
        else if (day >= 6)
          'Happy weekend, $name! Track at ease'
        else
          'Good morning, $name',
        '$name, it\'s time to start the journey',
        'Log the money, $name',
        'It\'s audit time, $name',
        'Rise and balance, $name',
        'Fresh day, clean ledger, $name',
      ];
    } else if (hour >= 12 && hour < 17) {
      phrases = [
        'Good afternoon, $name',
        'It\'s audit time, $name',
        'Log the money, $name',
        'Money follows my brother, $name',
        '$name, check the midday flow',
        'Keep the streak going, $name',
      ];
    } else if (hour >= 17 && hour < 21) {
      phrases = [
        if (day == 5)
          'Friday evening, $name! Spend smart'
        else
          'Good evening, $name',
        'Evening audit time, $name',
        'Log the money before dinner, $name',
        'Money follows my brother, $name',
        '$name, review today\'s moves',
        'Balance the books tonight, $name',
      ];
    } else {
      phrases = [
        'Late night audit, $name',
        'Log the last spend, $name',
        'It\'s audit time before sleep, $name',
        'Money follows my brother — rest easy, $name',
        'Quiet night, clear numbers, $name',
        '$name, close the ledger for today',
      ];
    }

    final slot = (now.year + now.month + now.day + now.hour + (now.minute ~/ 15)) %
        phrases.length;
    return phrases[slot];
  }
}
