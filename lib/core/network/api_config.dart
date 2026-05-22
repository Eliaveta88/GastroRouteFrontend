/// Пути к backend API монолита (все под /api/v1/).
abstract final class ApiPaths {
  static const _b = '/api/v1';

  // Identity
  static const identityLogin = '$_b/identity/login';
  static const identityRefresh = '$_b/identity/refresh';
  static const identityLogout = '$_b/identity/logout';
  static const identityMe = '$_b/identity/users/me';
  static const identityRegisterUsers = '$_b/identity/users';

  static String identityUsersList({int skip = 0, int limit = 50}) =>
      '$_b/identity/users?skip=$skip&limit=$limit';

  // Catalog
  static String catalogProducts({int skip = 0, int limit = 50}) =>
      '$_b/catalog/products?skip=$skip&limit=$limit';

  static const catalogProductsCreate = '$_b/catalog/products';
  static String catalogProduct(int id) => '$_b/catalog/products/$id';

  static String catalogAutocomplete(String query, {int limit = 10}) =>
      '$_b/catalog/products/autocomplete?query=${Uri.encodeQueryComponent(query)}&limit=$limit';

  // Finance
  static String financeTransactions(int clientId, {int skip = 0, int limit = 50}) =>
      '$_b/finance/transactions?client_id=$clientId&skip=$skip&limit=$limit';

  static String financeBalance(int clientId) => '$_b/finance/balance/$clientId';

  static String financeRevenue(int clientId, {required String fromIso, required String toIso}) {
    final q = Uri(queryParameters: {'from': fromIso, 'to': toIso}).query;
    return '$_b/finance/revenue/$clientId?$q';
  }

  static const financeTransactionsPost = '$_b/finance/transactions';
  static const financeInvoiceGenerate = '$_b/finance/invoices';

  // Orders
  static String ordersList({
    int skip = 0,
    int limit = 50,
    String? createdFromIso,
    String? createdToIso,
  }) {
    final params = <String, String>{'skip': '$skip', 'limit': '$limit'};
    if (createdFromIso != null) params['created_from'] = createdFromIso;
    if (createdToIso != null) params['created_to'] = createdToIso;
    return '$_b/orders?${Uri(queryParameters: params).query}';
  }

  static const ordersCreate = '$_b/orders';
  static String ordersOrder(int id) => '$_b/orders/$id';
  static String ordersUpdateStatus(int id) => '$_b/orders/$id/status';

  // Warehouse
  static String warehouseStock({int skip = 0, int limit = 50}) =>
      '$_b/warehouse?skip=$skip&limit=$limit';

  static const warehouseReceive = '$_b/warehouse/receive';
  static const warehouseReserve = '$_b/warehouse/reserve';
  static const warehouseRelease = '$_b/warehouse/release';

  // Logistics
  static String logisticsRoutes({int skip = 0, int limit = 50, String? status}) {
    final params = <String, String>{'skip': '$skip', 'limit': '$limit'};
    if (status != null && status.isNotEmpty) params['status'] = status;
    return '$_b/logistics?${Uri(queryParameters: params).query}';
  }

  static const logisticsRoutesCreate = '$_b/logistics';
  static String logisticsAssignOrder(int routeId) => '$_b/logistics/$routeId/assign';
  static String logisticsUpdatePointStatus(int pointId) =>
      '$_b/logistics/points/$pointId/status';
}
