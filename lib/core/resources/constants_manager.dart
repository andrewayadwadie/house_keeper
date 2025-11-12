import '../app/constants.dart';
import '../services/cache_helper.dart';

class AppConstants {
  static String hireSerrviceId =
      CachHelper.getData(key: Constants.prefsHirerTypeIdlID);
  static String recruitmentServiceId =
      CachHelper.getData(key: Constants.prefsRecuitmentTypeIdlID);
  static String transferServiceId =
      CachHelper.getData(key: Constants.prefsTransferTypeIdlID);
  static const String empty = "";
  static const int splashDelay = 4;
  static const int successhDelay = 5;
  static const int zero = 0;
  static const int sliderAnimationTime = 300;
  static const double emtyDouble = 0.0;
  static const List emtyList = [];
  static const noRouteFound = "No Route Found";
  static const String clientKey = "943d050a-fba8-4c47-8689-77cd14b1d6dd";
  static const String clientPassword = "e94b0b4a5ae7c51e99ca2fda42ad1bf1";
  static const String applePayMerchantId = "";
}
