import 'package:equatable/equatable.dart';
import 'package:megaladon/core/utils/parser.dart';
import 'package:megaladon/data/models/dictionary/category_model.dart';
import 'package:megaladon/data/models/dictionary/city_model.dart';
import 'package:megaladon/data/models/dictionary/file_model.dart';
import 'package:megaladon/data/models/dictionary/moderation_status.dart';
import 'package:megaladon/data/models/user_model.dart';

/// Услуга исполнителя или магазина: `/services`.
///
/// Категорий несколько; [categoryNames] — подпись для карточки и деталки.
class ServiceModel extends Equatable {
  const ServiceModel(
      {required this.id,
      required this.title,
      required this.description,
      this.price,
      this.categories = const [],
      this.additionalPhone,
      this.city,
      this.media = const [],
      this.user,
      this.createdAt,
      this.status = ModerationStatus.active,
      this.rejectReason});

  factory ServiceModel.fromJson(Map<String, dynamic> data) => ServiceModel(
      id: data['id'] as int,
      title: data['title'] as String,
      description: (data['description'] as String?) ?? '',
      price: data['price'] != null ? Parser.toInt(data['price']) : null,
      media: data['media'] != null ? FileModel.listFromJson(data['media']) : [],
      categories: data['categories'] is List
          ? CategoryModel.listFromJson(data['categories'] as List<dynamic>)
          : const [],
      city: data['city'] != null
          ? CityModel.fromJson(data['city'] as Map<String, dynamic>)
          : null,
      additionalPhone: data['additional_phone'] as String?,
      user: data['user'] != null
          ? UserModel.fromJson(data['user'] as Map<String, dynamic>)
          : null,
      createdAt: Parser.toDate(data['created_at']),
      status: ModerationStatus.parse(data['status']),
      rejectReason: data['reject_reason'] as String?);

  final int id;
  final String title;
  final String description;
  final int? price;

  /// Конечные категории из дерева услуг, от одной.
  final List<CategoryModel> categories;
  final CityModel? city;
  final String? additionalPhone;
  final List<FileModel> media;
  final UserModel? user;

  /// Уже в виде `dd.MM.yyyy`; null, если дата не пришла или не разобралась.
  final String? createdAt;
  final ModerationStatus status;
  final String? rejectReason;

  String get categoryNames => categories.map((c) => c.name).join(', ');

  /// Цена с разделителями разрядов; `null`, если цену не указали.
  String? get priceFormatted =>
      price != null && price! > 0 ? Parser.toPrice(price) : null;

  static List<ServiceModel> listFromJson(List<dynamic> data) => data
      .map<ServiceModel>(
          (data) => ServiceModel.fromJson(data as Map<String, dynamic>))
      .toList();

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        price,
        categories,
        additionalPhone,
        media,
        createdAt,
        status,
        rejectReason
      ];
}
