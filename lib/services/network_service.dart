import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class NetworkService {
  /// Verifica si hay conexión REAL a internet
  static Future<bool> hasInternet() async {
    final connectivityResult = await Connectivity().checkConnectivity();

    // Sin red (WiFi / datos)
    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }

    // Verificación real de internet
    final hasInternet = await InternetConnection().hasInternetAccess;

    return hasInternet;
  }

  /// Stream para escuchar cambios de red
  static Stream<List<ConnectivityResult>> get onChange {
    return Connectivity().onConnectivityChanged;
  }
}
