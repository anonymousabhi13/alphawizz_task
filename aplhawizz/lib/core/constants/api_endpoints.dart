class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = "https://alphawizz-backend.onrender.com/api";

  static const String login = "/auth/login";
  static const String register = "/auth/register";

  static const String categories = "/categories";
  static const String products = "/products";

  static const String cart = "/cart";
  static const String cartAdd = "/cart/add";
  static const String cartItem = "/cart/item";
  static const String cartClear = "/cart/clear";

  static const String addresses = "/addresses";

  static const String orders = "/orders";
  static const String checkout = "/orders/checkout";
}
