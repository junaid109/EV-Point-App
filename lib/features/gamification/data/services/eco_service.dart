class EcoService {
  // Mock data for MVP
  // In a real app, this would aggregate data from ChargingSessions
  
  /// Calculates total CO2 saved in kg based on total kWh charged.
  /// Assuming ~3.5 miles per kWh and ~0.25 kg CO2 per mile for a petrol car vs 0 for EV (oversimplified).
  static double calculateCo2Saved(double totalKWh) {
    const milesPerKWh = 3.5;
    const co2PerMilePetrol = 0.28; // kg
    
    final totalMiles = totalKWh * milesPerKWh;
    return totalMiles * co2PerMilePetrol;
  }

  /// Calculates "Trees Planted" equivalent.
  /// One tree absorbs ~25kg CO2 per year.
  static int calculateTreesSaved(double co2SavedKg) {
    return (co2SavedKg / 25).floor(); // 1 tree for every 25kg saved
  }
  
  /// Get current streak (mock)
  static int getCurrentStreak() {
    return 12; // 12 days of green charging
  }
  
  /// Get total trees for the current user (mock + calculated)
  static int getUserTrees() {
    return 14; 
  }
}
