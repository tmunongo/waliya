class GreetingService {
  static String getTimeOfDayGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Good morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good afternoon';
    } else if (hour >= 17 && hour < 22) {
      return 'Good evening';
    } else {
      return 'Good night';
    }
  }

  static String getPersonalizedGreeting(String? userName) {
    final timeGreeting = getTimeOfDayGreeting();

    if (userName != null && userName.isNotEmpty) {
      return '$timeGreeting, $userName';
    }

    return timeGreeting;
  }
}
