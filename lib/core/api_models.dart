import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_models.freezed.dart';
part 'api_models.g.dart';

@freezed
abstract class MenuProduct with _$MenuProduct {
  const factory MenuProduct({
    required String id,
    required String name,
    String? description,
    required num price,
    @Default(true) bool available,
    String? categoryId,
  }) = _MenuProduct;

  factory MenuProduct.fromJson(Map<String, dynamic> json) =>
      _$MenuProductFromJson(json);
}

@freezed
abstract class ProductPageMeta with _$ProductPageMeta {
  const factory ProductPageMeta({
    required int page,
    required int limit,
    required int totalItems,
    required bool hasNextPage,
  }) = _ProductPageMeta;

  factory ProductPageMeta.fromJson(Map<String, dynamic> json) =>
      _$ProductPageMetaFromJson(json);
}

@freezed
abstract class ProductPage with _$ProductPage {
  const factory ProductPage({
    @Default([]) List<MenuProduct> items,
    required ProductPageMeta meta,
  }) = _ProductPage;

  factory ProductPage.fromJson(Map<String, dynamic> json) =>
      _$ProductPageFromJson(json);
}

@freezed
abstract class MenuCategory with _$MenuCategory {
  const factory MenuCategory({
    required String id,
    required String name,
    @Default([]) List<MenuProduct> products,
  }) = _MenuCategory;

  factory MenuCategory.fromJson(Map<String, dynamic> json) =>
      _$MenuCategoryFromJson(json);
}

@freezed
abstract class TableReference with _$TableReference {
  const factory TableReference({required String id, required String label}) =
      _TableReference;

  factory TableReference.fromJson(Map<String, dynamic> json) =>
      _$TableReferenceFromJson(json);
}

@freezed
abstract class ResolvedTable with _$ResolvedTable {
  const factory ResolvedTable({required String label}) = _ResolvedTable;

  factory ResolvedTable.fromJson(Map<String, dynamic> json) =>
      _$ResolvedTableFromJson(json);
}

@freezed
abstract class ManagedTable with _$ManagedTable {
  const factory ManagedTable({
    required String id,
    required String label,
    required bool active,
    String? menuUrl,
  }) = _ManagedTable;

  factory ManagedTable.fromJson(Map<String, dynamic> json) =>
      _$ManagedTableFromJson(json);
}

@freezed
abstract class SessionItem with _$SessionItem {
  const factory SessionItem({
    required String id,
    required String productId,
    required String name,
    required int quantity,
    String? observation,
    required int unitPriceCents,
    required int lineTotalCents,
  }) = _SessionItem;

  factory SessionItem.fromJson(Map<String, dynamic> json) =>
      _$SessionItemFromJson(json);
}

@freezed
abstract class SessionParticipant with _$SessionParticipant {
  const factory SessionParticipant({
    required String id,
    required String name,
    String? observation,
    @Default([]) List<SessionItem> items,
  }) = _SessionParticipant;

  factory SessionParticipant.fromJson(Map<String, dynamic> json) =>
      _$SessionParticipantFromJson(json);
}

@freezed
abstract class TableSession with _$TableSession {
  const factory TableSession({
    required String sessionId,
    required int revision,
    required bool completed,
    required TableReference table,
    @Default([]) List<SessionParticipant> participants,
    required int totalCents,
    String? participantToken,
    String? participantId,
  }) = _TableSession;

  factory TableSession.fromJson(Map<String, dynamic> json) =>
      _$TableSessionFromJson(json);
}

@freezed
abstract class OrderItemView with _$OrderItemView {
  const factory OrderItemView({
    String? id,
    String? productId,
    String? name,
    required int quantity,
    String? productNameSnapshot,
    String? participantNameSnapshot,
    String? observation,
    int? unitPriceCents,
    int? lineTotalCents,
  }) = _OrderItemView;

  factory OrderItemView.fromJson(Map<String, dynamic> json) =>
      _$OrderItemViewFromJson(json);
}

@freezed
abstract class OrderParticipantView with _$OrderParticipantView {
  const factory OrderParticipantView({
    required String id,
    required String name,
  }) = _OrderParticipantView;

  factory OrderParticipantView.fromJson(Map<String, dynamic> json) =>
      _$OrderParticipantViewFromJson(json);
}

@freezed
abstract class OrderView with _$OrderView {
  const factory OrderView({
    required String id,
    required String status,
    String? customerName,
    DateTime? createdAt,
    @Default([]) List<OrderItemView> items,
    int? subtotalCents,
    int? totalCents,
    String? trackingToken,
    TableReference? table,
    OrderParticipantView? tableOrderParticipant,
  }) = _OrderView;

  factory OrderView.fromJson(Map<String, dynamic> json) =>
      _$OrderViewFromJson(json);
}

@freezed
abstract class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    required String accessToken,
    required String tokenType,
    required int expiresIn,
    String? role,
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}
