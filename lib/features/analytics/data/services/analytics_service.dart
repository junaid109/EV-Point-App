import '../../../../core/services/storage_service.dart';

class AnalyticsService {
  /// Calculate total cost for a given time period
  static double calculateTotalCost(List<ChargingSession> sessions) {
    return sessions.fold(0.0, (sum, session) => sum + session.cost);
  }

  /// Calculate average cost per session
  static double calculateAverageCost(List<ChargingSession> sessions) {
    if (sessions.isEmpty) return 0.0;
    return calculateTotalCost(sessions) / sessions.length;
  }

  /// Group sessions by week and calculate weekly totals
  static Map<String, double> getWeeklyCosts(List<ChargingSession> sessions) {
    final Map<String, double> weeklyCosts = {};
    
    for (var session in sessions) {
      final weekKey = _getWeekKey(session.date);
      weeklyCosts[weekKey] = (weeklyCosts[weekKey] ?? 0) + session.cost;
    }
    
    return weeklyCosts;
  }

  /// Group sessions by month and calculate monthly totals
  static Map<String, double> getMonthlyCosts(List<ChargingSession> sessions) {
    final Map<String, double> monthlyCosts = {};
    
    for (var session in sessions) {
      final monthKey = _getMonthKey(session.date);
      monthlyCosts[monthKey] = (monthlyCosts[monthKey] ?? 0) + session.cost;
    }
    
    return monthlyCosts;
  }

  /// Get sessions from the last N days
  static List<ChargingSession> getRecentSessions(
    List<ChargingSession> sessions,
    int days,
  ) {
    final cutoffDate = DateTime.now().subtract(Duration(days: days));
    return sessions.where((s) => s.date.isAfter(cutoffDate)).toList();
  }

  static String _getWeekKey(DateTime date) {
    final weekStart = date.subtract(Duration(days: date.weekday - 1));
    return '${weekStart.month}/${weekStart.day}';
  }

  static String _getMonthKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}';
  }
}
