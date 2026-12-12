// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MenuProduct _$MenuProductFromJson(Map<String, dynamic> json) => _MenuProduct(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  price: json['price'] as num,
  available: json['available'] as bool? ?? true,
  categoryId: json['categoryId'] as String?,
);

Map<String, dynamic> _$MenuProductToJson(_MenuProduct instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'available': instance.available,
      'categoryId': instance.categoryId,
    };

_ProductPageMeta _$ProductPageMetaFromJson(Map<String, dynamic> json) =>
    _ProductPageMeta(
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalItems: (json['totalItems'] as num).toInt(),
      hasNextPage: json['hasNextPage'] as bool,
    );

Map<String, dynamic> _$ProductPageMetaToJson(_ProductPageMeta instance) =>
    <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'totalItems': instance.totalItems,
      'hasNextPage': instance.hasNextPage,
    };

_ProductPage _$ProductPageFromJson(Map<String, dynamic> json) => _ProductPage(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => MenuProduct.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  meta: ProductPageMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductPageToJson(_ProductPage instance) =>
    <String, dynamic>{'items': instance.items, 'meta': instance.meta};

_MenuCategory _$MenuCategoryFromJson(Map<String, dynamic> json) =>
    _MenuCategory(
      id: json['id'] as String,
      name: json['name'] as String,
      products:
          (json['products'] as List<dynamic>?)
              ?.map((e) => MenuProduct.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MenuCategoryToJson(_MenuCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'products': instance.products,
    };

_TableReference _$TableReferenceFromJson(Map<String, dynamic> json) =>
    _TableReference(id: json['id'] as String, label: json['label'] as String);

Map<String, dynamic> _$TableReferenceToJson(_TableReference instance) =>
    <String, dynamic>{'id': instance.id, 'label': instance.label};

_ResolvedTable _$ResolvedTableFromJson(Map<String, dynamic> json) =>
    _ResolvedTable(label: json['label'] as String);

Map<String, dynamic> _$ResolvedTableToJson(_ResolvedTable instance) =>
    <String, dynamic>{'label': instance.label};

_ManagedTable _$ManagedTableFromJson(Map<String, dynamic> json) =>
    _ManagedTable(
      id: json['id'] as String,
      label: json['label'] as String,
      active: json['active'] as bool,
      menuUrl: json['menuUrl'] as String?,
    );

Map<String, dynamic> _$ManagedTableToJson(_ManagedTable instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'active': instance.active,
      'menuUrl': instance.menuUrl,
    };

_SessionItem _$SessionItemFromJson(Map<String, dynamic> json) => _SessionItem(
  id: json['id'] as String,
  productId: json['productId'] as String,
  name: json['name'] as String,
  quantity: (json['quantity'] as num).toInt(),
  observation: json['observation'] as String?,
  unitPriceCents: (json['unitPriceCents'] as num).toInt(),
  lineTotalCents: (json['lineTotalCents'] as num).toInt(),
);

Map<String, dynamic> _$SessionItemToJson(_SessionItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'name': instance.name,
      'quantity': instance.quantity,
      'observation': instance.observation,
      'unitPriceCents': instance.unitPriceCents,
      'lineTotalCents': instance.lineTotalCents,
    };

_SessionParticipant _$SessionParticipantFromJson(Map<String, dynamic> json) =>
    _SessionParticipant(
      id: json['id'] as String,
      name: json['name'] as String,
      observation: json['observation'] as String?,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => SessionItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$SessionParticipantToJson(_SessionParticipant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'observation': instance.observation,
      'items': instance.items,
    };

_TableSession _$TableSessionFromJson(Map<String, dynamic> json) =>
    _TableSession(
      sessionId: json['sessionId'] as String,
      revision: (json['revision'] as num).toInt(),
      completed: json['completed'] as bool,
      table: TableReference.fromJson(json['table'] as Map<String, dynamic>),
      participants:
          (json['participants'] as List<dynamic>?)
              ?.map(
                (e) => SessionParticipant.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      totalCents: (json['totalCents'] as num).toInt(),
      participantToken: json['participantToken'] as String?,
      participantId: json['participantId'] as String?,
    );

Map<String, dynamic> _$TableSessionToJson(_TableSession instance) =>
    <String, dynamic>{
      'sessionId': instance.sessionId,
      'revision': instance.revision,
      'completed': instance.completed,
      'table': instance.table,
      'participants': instance.participants,
      'totalCents': instance.totalCents,
      'participantToken': instance.participantToken,
      'participantId': instance.participantId,
    };

_OrderItemView _$OrderItemViewFromJson(Map<String, dynamic> json) =>
    _OrderItemView(
      id: json['id'] as String?,
      productId: json['productId'] as String?,
      name: json['name'] as String?,
      quantity: (json['quantity'] as num).toInt(),
      productNameSnapshot: json['productNameSnapshot'] as String?,
      participantNameSnapshot: json['participantNameSnapshot'] as String?,
      observation: json['observation'] as String?,
      unitPriceCents: (json['unitPriceCents'] as num?)?.toInt(),
      lineTotalCents: (json['lineTotalCents'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OrderItemViewToJson(_OrderItemView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'name': instance.name,
      'quantity': instance.quantity,
      'productNameSnapshot': instance.productNameSnapshot,
      'participantNameSnapshot': instance.participantNameSnapshot,
      'observation': instance.observation,
      'unitPriceCents': instance.unitPriceCents,
      'lineTotalCents': instance.lineTotalCents,
    };

_OrderParticipantView _$OrderParticipantViewFromJson(
  Map<String, dynamic> json,
) => _OrderParticipantView(
  id: json['id'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$OrderParticipantViewToJson(
  _OrderParticipantView instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

_OrderView _$OrderViewFromJson(Map<String, dynamic> json) => _OrderView(
  id: json['id'] as String,
  status: json['status'] as String,
  customerName: json['customerName'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => OrderItemView.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  subtotalCents: (json['subtotalCents'] as num?)?.toInt(),
  totalCents: (json['totalCents'] as num?)?.toInt(),
  trackingToken: json['trackingToken'] as String?,
  table: json['table'] == null
      ? null
      : TableReference.fromJson(json['table'] as Map<String, dynamic>),
  tableOrderParticipant: json['tableOrderParticipant'] == null
      ? null
      : OrderParticipantView.fromJson(
          json['tableOrderParticipant'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$OrderViewToJson(_OrderView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'customerName': instance.customerName,
      'createdAt': instance.createdAt?.toIso8601String(),
      'items': instance.items,
      'subtotalCents': instance.subtotalCents,
      'totalCents': instance.totalCents,
      'trackingToken': instance.trackingToken,
      'table': instance.table,
      'tableOrderParticipant': instance.tableOrderParticipant,
    };

_AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) =>
    _AuthResponse(
      accessToken: json['accessToken'] as String,
      tokenType: json['tokenType'] as String,
      expiresIn: (json['expiresIn'] as num).toInt(),
      role: json['role'] as String?,
    );

Map<String, dynamic> _$AuthResponseToJson(_AuthResponse instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'tokenType': instance.tokenType,
      'expiresIn': instance.expiresIn,
      'role': instance.role,
    };
