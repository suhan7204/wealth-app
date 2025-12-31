

class NavigationService {
  static Function()? navigateToOtp;
  static Function()? navigateToPan;
  static Function()? navigateToNoFunds;
  static Function()? navigateToHome;
  static Function()? handleLogout;

  static void setNavigationCallbacks({
    Function()? navigateToOtp,
    Function()? navigateToPan,
    Function()? navigateToNoFunds,
    Function()? navigateToHome,
    Function()? handleLogout,
  }) {
    NavigationService.navigateToOtp = navigateToOtp;
    NavigationService.navigateToPan = navigateToPan;
    NavigationService.navigateToNoFunds = navigateToNoFunds;
    NavigationService.navigateToHome = navigateToHome;
    NavigationService.handleLogout = handleLogout;
  }

  static void goToOtp() {
    navigateToOtp?.call();
  }

  static void goToPan() {
    navigateToPan?.call();
  }

  static void goToNoFunds() {
    navigateToNoFunds?.call();
  }

  static void goToHome() {
    navigateToHome?.call();
  }

  static void logout() {
    handleLogout?.call();
  }
}
