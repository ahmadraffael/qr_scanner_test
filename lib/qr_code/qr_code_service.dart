import 'package:dio/dio.dart';
import '../models/ticket.dart';

class QrCodeService {
  static final _baseUrl = 'https://event-ticketing-ruddy.vercel.app';

  final _dio = Dio(BaseOptions(baseUrl: _baseUrl));

  Future<void> scanTicket(String qrData) async {
    await _dio.post('/api/scan', data: {'qr_data': qrData});
  }

  String generateQrData(Ticket ticket) {
  return ticket.id;
}

}