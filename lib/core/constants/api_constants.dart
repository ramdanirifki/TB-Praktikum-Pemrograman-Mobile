class ApiConstants {
  static const String health = '/health';

  static const String register = '/api/v1/auth/register';
  static const String login = '/api/v1/auth/login';
  static const String logout = '/api/v1/auth/logout';

  static const String me = '/api/v1/me';

  static const String categories = '/api/v1/categories';
  static const String events = '/api/v1/events';
  static String eventDetail(int id) => '/api/v1/events/$id';

  static const String orders = '/api/v1/orders';
  static String orderDetail(int id) => '/api/v1/orders/$id';
  static String cancelOrder(int id) => '/api/v1/orders/$id/cancel';
  static String payOrder(int id) => '/api/v1/orders/$id/pay';

  static const String tickets = '/api/v1/tickets';
  static String ticketDetail(int id) => '/api/v1/tickets/$id';
}
