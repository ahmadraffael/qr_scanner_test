import '../home/home_controller.dart';

class QrCodeController {
  final HomeController homeController;

  QrCodeController(this.homeController);

  void onScan(String qrValue) {
    homeController.redeem(qrValue);
  }
}
