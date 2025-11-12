class Urls {
  static String domain = "https://ofaq.ifuture.sa/api";
  static String login = "$domain/login/clients";
  static String register = "$domain/register/clients";
  static String housekeeperIds = "$domain/housekeeper/ids/";
  static String validateToken = "$domain/login/token-validate/clients";
  static String employmentTypes = "$domain/employment-type";
  static String customPackages = "$domain/custom-packages";
  static String servicesId = "$domain/services";
  static String addRecruitment = "$domain/recruitment-requests/";
  static String addHire = "$domain/hire-requests/";
  static String addTransfer = "$domain/transfer-requests/";

  static String getNtionalitiesApi(String requestTypeId) {
    return "$domain/custom-packages-by-request-type/$requestTypeId";
  }

  static String getRequests(String userId) {
    return "$domain/requests/?requester_id=$userId";
  }

  static String getHousekeepersApi(
      String employmentId, String nationalityId, String serviceId) {
    if (employmentId.isEmpty) {
      return "$domain/housekeepers/get-housekeeper_nationality_request_type_employment_type/?request_type=$serviceId&nationality_type=$nationalityId";
    } else if (nationalityId.isEmpty) {
      return "$domain/housekeepers/get-housekeeper_nationality_request_type_employment_type/?request_type=$serviceId&employment_type=$employmentId";
    } else if (nationalityId.isEmpty && employmentId.isEmpty) {
      return "$domain/housekeepers/get-housekeeper_nationality_request_type_employment_type/?request_type=$serviceId";
    }
    return "$domain/housekeepers/get-housekeeper_nationality_request_type_employment_type/?request_type=$serviceId&employment_type=$employmentId&nationality_type=$nationalityId";
  }
}
