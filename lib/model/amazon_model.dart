class AmazonModel {
  String status;
  String requestId;
  Parameters parameters;
  Data data;

  AmazonModel({
    required this.status,
    required this.requestId,
    required this.parameters,
    required this.data,
  });

  factory AmazonModel.fromJson(Map<String, dynamic> json) => AmazonModel(
    status: json["status"] ?? "",
    requestId: json["request_id"] ?? "",
    parameters: Parameters.fromJson(json["parameters"] ?? {}),
    data: Data.fromJson(json["data"] ?? {}),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "request_id": requestId,
    "parameters": parameters.toJson(),
    "data": data.toJson(),
  };
}

class Data {
  int totalProducts;
  String country;
  String domain;
  List<Product> products;

  Data({
    required this.totalProducts,
    required this.country,
    required this.domain,
    required this.products,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    totalProducts: json["total_products"] ?? 0,
    country: json["country"] ?? "",
    domain: json["domain"] ?? "",
    products: List<Product>.from(
      (json["products"] ?? []).map((x) => Product.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "total_products": totalProducts,
    "country": country,
    "domain": domain,
    "products": List<dynamic>.from(products.map((x) => x.toJson())),
  };
}

class Product {
  String asin;
  String productTitle;
  String productPrice;
  String productOriginalPrice;
  String currency;
  String productStarRating;
  int productNumRatings;
  String productUrl;
  String productPhoto;
  int productNumOffers;
  String productMinimumOfferPrice;
  bool isBestSeller;
  bool isAmazonChoice;
  bool isPrime;
  bool climatePledgeFriendly;
  String salesVolume;
  String delivery;
  bool hasVariations;
  String productBadge;
  String unitPrice;
  int unitCount;
  String couponText;

  Product({
    required this.asin,
    required this.productTitle,
    required this.productPrice,
    required this.productOriginalPrice,
    required this.currency,
    required this.productStarRating,
    required this.productNumRatings,
    required this.productUrl,
    required this.productPhoto,
    required this.productNumOffers,
    required this.productMinimumOfferPrice,
    required this.isBestSeller,
    required this.isAmazonChoice,
    required this.isPrime,
    required this.climatePledgeFriendly,
    required this.salesVolume,
    required this.delivery,
    required this.hasVariations,
    required this.productBadge,
    required this.unitPrice,
    required this.unitCount,
    required this.couponText,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    asin: json["asin"] ?? "",
    productTitle: json["product_title"] ?? "",
    productPrice: json["product_price"] ?? "",
    productOriginalPrice: json["product_original_price"] ?? "",
    currency: json["currency"] ?? "",
    productStarRating: json["product_star_rating"] ?? "",
    productNumRatings: json["product_num_ratings"] ?? 0,
    productUrl: json["product_url"] ?? "",
    productPhoto: json["product_photo"] ?? "",
    productNumOffers: json["product_num_offers"] ?? 0,
    productMinimumOfferPrice: json["product_minimum_offer_price"] ?? "",
    isBestSeller: json["is_best_seller"] ?? false,
    isAmazonChoice: json["is_amazon_choice"] ?? false,
    isPrime: json["is_prime"] ?? false,
    climatePledgeFriendly: json["climate_pledge_friendly"] ?? false,
    salesVolume: json["sales_volume"] ?? "",
    delivery: json["delivery"] ?? "",
    hasVariations: json["has_variations"] ?? false,
    productBadge: json["product_badge"] ?? "",
    unitPrice: json["unit_price"] ?? "",
    unitCount: json["unit_count"] ?? 0,
    couponText: json["coupon_text"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "asin": asin,
    "product_title": productTitle,
    "product_price": productPrice,
    "product_original_price": productOriginalPrice,
    "currency": currency,
    "product_star_rating": productStarRating,
    "product_num_ratings": productNumRatings,
    "product_url": productUrl,
    "product_photo": productPhoto,
    "product_num_offers": productNumOffers,
    "product_minimum_offer_price": productMinimumOfferPrice,
    "is_best_seller": isBestSeller,
    "is_amazon_choice": isAmazonChoice,
    "is_prime": isPrime,
    "climate_pledge_friendly": climatePledgeFriendly,
    "sales_volume": salesVolume,
    "delivery": delivery,
    "has_variations": hasVariations,
    "product_badge": productBadge,
    "unit_price": unitPrice,
    "unit_count": unitCount,
    "coupon_text": couponText,
  };
}

class Parameters {
  String categoryId;
  String country;
  String sortBy;
  int page;
  bool isPrime;
  String language;

  Parameters({
    required this.categoryId,
    required this.country,
    required this.sortBy,
    required this.page,
    required this.isPrime,
    required this.language,
  });

  factory Parameters.fromJson(Map<String, dynamic> json) => Parameters(
    categoryId: json["category_id"] ?? "",
    country: json["country"] ?? "",
    sortBy: json["sort_by"] ?? "",
    page: json["page"] ?? 1,
    isPrime: json["is_prime"] ?? false,
    language: json["language"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "category_id": categoryId,
    "country": country,
    "sort_by": sortBy,
    "page": page,
    "is_prime": isPrime,
    "language": language,
  };
}
