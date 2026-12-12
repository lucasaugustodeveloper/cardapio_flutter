// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MenuProduct {

 String get id; String get name; String? get description; num get price; bool get available; String? get categoryId;
/// Create a copy of MenuProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuProductCopyWith<MenuProduct> get copyWith => _$MenuProductCopyWithImpl<MenuProduct>(this as MenuProduct, _$identity);

  /// Serializes this MenuProduct to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MenuProduct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuProduct&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MenuProduct;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.price,_this.available,_this.categoryId);
}

@override
String toString() {
  final _this = this as MenuProduct;
  return 'MenuProduct(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, price: ${_this.price}, available: ${_this.available}, categoryId: ${_this.categoryId})';
}


}

/// @nodoc
abstract mixin class $MenuProductCopyWith<$Res>  {
  factory $MenuProductCopyWith(MenuProduct value, $Res Function(MenuProduct) _then) = _$MenuProductCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, num price, bool available, String? categoryId
});




}
/// @nodoc
class _$MenuProductCopyWithImpl<$Res>
    implements $MenuProductCopyWith<$Res> {
  _$MenuProductCopyWithImpl(this._self, this._then);

  final MenuProduct _self;
  final $Res Function(MenuProduct) _then;

/// Create a copy of MenuProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? price = null,Object? available = null,Object? categoryId = freezed,}) {
  return _then(MenuProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuProduct].
extension MenuProductPatterns on MenuProduct {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuProduct() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuProduct value)  $default,){
final _that = this;
switch (_that) {
case _MenuProduct():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuProduct value)?  $default,){
final _that = this;
switch (_that) {
case _MenuProduct() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  num price,  bool available,  String? categoryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuProduct() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.price,_that.available,_that.categoryId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  num price,  bool available,  String? categoryId)  $default,) {final _that = this;
switch (_that) {
case _MenuProduct():
return $default(_that.id,_that.name,_that.description,_that.price,_that.available,_that.categoryId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  num price,  bool available,  String? categoryId)?  $default,) {final _that = this;
switch (_that) {
case _MenuProduct() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.price,_that.available,_that.categoryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MenuProduct implements MenuProduct {
  const _MenuProduct({required this.id, required this.name, this.description, required this.price, this.available = true, this.categoryId});
  factory _MenuProduct.fromJson(Map<String, dynamic> json) => _$MenuProductFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  num price;
@override@JsonKey() final  bool available;
@override final  String? categoryId;

/// Create a copy of MenuProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuProductCopyWith<_MenuProduct> get copyWith => __$MenuProductCopyWithImpl<_MenuProduct>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuProductToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.available, available) || other.available == available)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,price,available,categoryId);
}

@override
String toString() {
    return 'MenuProduct(id: $id, name: $name, description: $description, price: $price, available: $available, categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class _$MenuProductCopyWith<$Res> implements $MenuProductCopyWith<$Res> {
  factory _$MenuProductCopyWith(_MenuProduct value, $Res Function(_MenuProduct) _then) = __$MenuProductCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, num price, bool available, String? categoryId
});




}
/// @nodoc
class __$MenuProductCopyWithImpl<$Res>
    implements _$MenuProductCopyWith<$Res> {
  __$MenuProductCopyWithImpl(this._self, this._then);

  final _MenuProduct _self;
  final $Res Function(_MenuProduct) _then;

/// Create a copy of MenuProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? price = null,Object? available = null,Object? categoryId = freezed,}) {
  return _then(_MenuProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductPageMeta {

 int get page; int get limit; int get totalItems; bool get hasNextPage;
/// Create a copy of ProductPageMeta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductPageMetaCopyWith<ProductPageMeta> get copyWith => _$ProductPageMetaCopyWithImpl<ProductPageMeta>(this as ProductPageMeta, _$identity);

  /// Serializes this ProductPageMeta to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductPageMeta;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductPageMeta&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems)&&(identical(other.hasNextPage, _this.hasNextPage) || other.hasNextPage == _this.hasNextPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductPageMeta;
  return Object.hash(runtimeType,_this.page,_this.limit,_this.totalItems,_this.hasNextPage);
}

@override
String toString() {
  final _this = this as ProductPageMeta;
  return 'ProductPageMeta(page: ${_this.page}, limit: ${_this.limit}, totalItems: ${_this.totalItems}, hasNextPage: ${_this.hasNextPage})';
}


}

/// @nodoc
abstract mixin class $ProductPageMetaCopyWith<$Res>  {
  factory $ProductPageMetaCopyWith(ProductPageMeta value, $Res Function(ProductPageMeta) _then) = _$ProductPageMetaCopyWithImpl;
@useResult
$Res call({
 int page, int limit, int totalItems, bool hasNextPage
});




}
/// @nodoc
class _$ProductPageMetaCopyWithImpl<$Res>
    implements $ProductPageMetaCopyWith<$Res> {
  _$ProductPageMetaCopyWithImpl(this._self, this._then);

  final ProductPageMeta _self;
  final $Res Function(ProductPageMeta) _then;

/// Create a copy of ProductPageMeta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? limit = null,Object? totalItems = null,Object? hasNextPage = null,}) {
  return _then(ProductPageMeta(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductPageMeta].
extension ProductPageMetaPatterns on ProductPageMeta {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductPageMeta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductPageMeta() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductPageMeta value)  $default,){
final _that = this;
switch (_that) {
case _ProductPageMeta():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductPageMeta value)?  $default,){
final _that = this;
switch (_that) {
case _ProductPageMeta() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  int limit,  int totalItems,  bool hasNextPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductPageMeta() when $default != null:
return $default(_that.page,_that.limit,_that.totalItems,_that.hasNextPage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  int limit,  int totalItems,  bool hasNextPage)  $default,) {final _that = this;
switch (_that) {
case _ProductPageMeta():
return $default(_that.page,_that.limit,_that.totalItems,_that.hasNextPage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  int limit,  int totalItems,  bool hasNextPage)?  $default,) {final _that = this;
switch (_that) {
case _ProductPageMeta() when $default != null:
return $default(_that.page,_that.limit,_that.totalItems,_that.hasNextPage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductPageMeta implements ProductPageMeta {
  const _ProductPageMeta({required this.page, required this.limit, required this.totalItems, required this.hasNextPage});
  factory _ProductPageMeta.fromJson(Map<String, dynamic> json) => _$ProductPageMetaFromJson(json);

@override final  int page;
@override final  int limit;
@override final  int totalItems;
@override final  bool hasNextPage;

/// Create a copy of ProductPageMeta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductPageMetaCopyWith<_ProductPageMeta> get copyWith => __$ProductPageMetaCopyWithImpl<_ProductPageMeta>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductPageMetaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductPageMeta&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.hasNextPage, hasNextPage) || other.hasNextPage == hasNextPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,page,limit,totalItems,hasNextPage);
}

@override
String toString() {
    return 'ProductPageMeta(page: $page, limit: $limit, totalItems: $totalItems, hasNextPage: $hasNextPage)';
}


}

/// @nodoc
abstract mixin class _$ProductPageMetaCopyWith<$Res> implements $ProductPageMetaCopyWith<$Res> {
  factory _$ProductPageMetaCopyWith(_ProductPageMeta value, $Res Function(_ProductPageMeta) _then) = __$ProductPageMetaCopyWithImpl;
@override @useResult
$Res call({
 int page, int limit, int totalItems, bool hasNextPage
});




}
/// @nodoc
class __$ProductPageMetaCopyWithImpl<$Res>
    implements _$ProductPageMetaCopyWith<$Res> {
  __$ProductPageMetaCopyWithImpl(this._self, this._then);

  final _ProductPageMeta _self;
  final $Res Function(_ProductPageMeta) _then;

/// Create a copy of ProductPageMeta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? limit = null,Object? totalItems = null,Object? hasNextPage = null,}) {
  return _then(_ProductPageMeta(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,hasNextPage: null == hasNextPage ? _self.hasNextPage : hasNextPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ProductPage {

 List<MenuProduct> get items; ProductPageMeta get meta;
/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductPageCopyWith<ProductPage> get copyWith => _$ProductPageCopyWithImpl<ProductPage>(this as ProductPage, _$identity);

  /// Serializes this ProductPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.meta, _this.meta) || other.meta == _this.meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.meta);
}

@override
String toString() {
  final _this = this as ProductPage;
  return 'ProductPage(items: ${_this.items}, meta: ${_this.meta})';
}


}

/// @nodoc
abstract mixin class $ProductPageCopyWith<$Res>  {
  factory $ProductPageCopyWith(ProductPage value, $Res Function(ProductPage) _then) = _$ProductPageCopyWithImpl;
@useResult
$Res call({
 List<MenuProduct> items, ProductPageMeta meta
});


$ProductPageMetaCopyWith<$Res> get meta;

}
/// @nodoc
class _$ProductPageCopyWithImpl<$Res>
    implements $ProductPageCopyWith<$Res> {
  _$ProductPageCopyWithImpl(this._self, this._then);

  final ProductPage _self;
  final $Res Function(ProductPage) _then;

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? meta = null,}) {
  return _then(ProductPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MenuProduct>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as ProductPageMeta,
  ));
}
/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductPageMetaCopyWith<$Res> get meta {
  
  return $ProductPageMetaCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductPage].
extension ProductPagePatterns on ProductPage {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductPage value)  $default,){
final _that = this;
switch (_that) {
case _ProductPage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductPage value)?  $default,){
final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MenuProduct> items,  ProductPageMeta meta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that.items,_that.meta);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MenuProduct> items,  ProductPageMeta meta)  $default,) {final _that = this;
switch (_that) {
case _ProductPage():
return $default(_that.items,_that.meta);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MenuProduct> items,  ProductPageMeta meta)?  $default,) {final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that.items,_that.meta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductPage implements ProductPage {
  const _ProductPage({ List<MenuProduct> items = const [], required this.meta}): _items = items;
  factory _ProductPage.fromJson(Map<String, dynamic> json) => _$ProductPageFromJson(json);

 final  List<MenuProduct> _items;
@override@JsonKey() List<MenuProduct> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  ProductPageMeta meta;

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductPageCopyWith<_ProductPage> get copyWith => __$ProductPageCopyWithImpl<_ProductPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.meta, meta) || other.meta == meta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),meta);
}

@override
String toString() {
    return 'ProductPage(items: $items, meta: $meta)';
}


}

/// @nodoc
abstract mixin class _$ProductPageCopyWith<$Res> implements $ProductPageCopyWith<$Res> {
  factory _$ProductPageCopyWith(_ProductPage value, $Res Function(_ProductPage) _then) = __$ProductPageCopyWithImpl;
@override @useResult
$Res call({
 List<MenuProduct> items, ProductPageMeta meta
});


@override $ProductPageMetaCopyWith<$Res> get meta;

}
/// @nodoc
class __$ProductPageCopyWithImpl<$Res>
    implements _$ProductPageCopyWith<$Res> {
  __$ProductPageCopyWithImpl(this._self, this._then);

  final _ProductPage _self;
  final $Res Function(_ProductPage) _then;

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? meta = null,}) {
  return _then(_ProductPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MenuProduct>,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as ProductPageMeta,
  ));
}

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductPageMetaCopyWith<$Res> get meta {
  
  return $ProductPageMetaCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// @nodoc
mixin _$MenuCategory {

 String get id; String get name; List<MenuProduct> get products;
/// Create a copy of MenuCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MenuCategoryCopyWith<MenuCategory> get copyWith => _$MenuCategoryCopyWithImpl<MenuCategory>(this as MenuCategory, _$identity);

  /// Serializes this MenuCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MenuCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MenuCategory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.products, _this.products));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MenuCategory;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.products));
}

@override
String toString() {
  final _this = this as MenuCategory;
  return 'MenuCategory(id: ${_this.id}, name: ${_this.name}, products: ${_this.products})';
}


}

/// @nodoc
abstract mixin class $MenuCategoryCopyWith<$Res>  {
  factory $MenuCategoryCopyWith(MenuCategory value, $Res Function(MenuCategory) _then) = _$MenuCategoryCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<MenuProduct> products
});




}
/// @nodoc
class _$MenuCategoryCopyWithImpl<$Res>
    implements $MenuCategoryCopyWith<$Res> {
  _$MenuCategoryCopyWithImpl(this._self, this._then);

  final MenuCategory _self;
  final $Res Function(MenuCategory) _then;

/// Create a copy of MenuCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? products = null,}) {
  return _then(MenuCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<MenuProduct>,
  ));
}

}


/// Adds pattern-matching-related methods to [MenuCategory].
extension MenuCategoryPatterns on MenuCategory {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MenuCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MenuCategory() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MenuCategory value)  $default,){
final _that = this;
switch (_that) {
case _MenuCategory():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MenuCategory value)?  $default,){
final _that = this;
switch (_that) {
case _MenuCategory() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<MenuProduct> products)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MenuCategory() when $default != null:
return $default(_that.id,_that.name,_that.products);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<MenuProduct> products)  $default,) {final _that = this;
switch (_that) {
case _MenuCategory():
return $default(_that.id,_that.name,_that.products);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<MenuProduct> products)?  $default,) {final _that = this;
switch (_that) {
case _MenuCategory() when $default != null:
return $default(_that.id,_that.name,_that.products);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MenuCategory implements MenuCategory {
  const _MenuCategory({required this.id, required this.name,  List<MenuProduct> products = const []}): _products = products;
  factory _MenuCategory.fromJson(Map<String, dynamic> json) => _$MenuCategoryFromJson(json);

@override final  String id;
@override final  String name;
 final  List<MenuProduct> _products;
@override@JsonKey() List<MenuProduct> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of MenuCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MenuCategoryCopyWith<_MenuCategory> get copyWith => __$MenuCategoryCopyWithImpl<_MenuCategory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MenuCategoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MenuCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.products, _products));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_products));
}

@override
String toString() {
    return 'MenuCategory(id: $id, name: $name, products: $products)';
}


}

/// @nodoc
abstract mixin class _$MenuCategoryCopyWith<$Res> implements $MenuCategoryCopyWith<$Res> {
  factory _$MenuCategoryCopyWith(_MenuCategory value, $Res Function(_MenuCategory) _then) = __$MenuCategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<MenuProduct> products
});




}
/// @nodoc
class __$MenuCategoryCopyWithImpl<$Res>
    implements _$MenuCategoryCopyWith<$Res> {
  __$MenuCategoryCopyWithImpl(this._self, this._then);

  final _MenuCategory _self;
  final $Res Function(_MenuCategory) _then;

/// Create a copy of MenuCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? products = null,}) {
  return _then(_MenuCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<MenuProduct>,
  ));
}


}


/// @nodoc
mixin _$TableReference {

 String get id; String get label;
/// Create a copy of TableReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableReferenceCopyWith<TableReference> get copyWith => _$TableReferenceCopyWithImpl<TableReference>(this as TableReference, _$identity);

  /// Serializes this TableReference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TableReference;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableReference&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TableReference;
  return Object.hash(runtimeType,_this.id,_this.label);
}

@override
String toString() {
  final _this = this as TableReference;
  return 'TableReference(id: ${_this.id}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $TableReferenceCopyWith<$Res>  {
  factory $TableReferenceCopyWith(TableReference value, $Res Function(TableReference) _then) = _$TableReferenceCopyWithImpl;
@useResult
$Res call({
 String id, String label
});




}
/// @nodoc
class _$TableReferenceCopyWithImpl<$Res>
    implements $TableReferenceCopyWith<$Res> {
  _$TableReferenceCopyWithImpl(this._self, this._then);

  final TableReference _self;
  final $Res Function(TableReference) _then;

/// Create a copy of TableReference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,}) {
  return _then(TableReference(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TableReference].
extension TableReferencePatterns on TableReference {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TableReference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TableReference() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TableReference value)  $default,){
final _that = this;
switch (_that) {
case _TableReference():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TableReference value)?  $default,){
final _that = this;
switch (_that) {
case _TableReference() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TableReference() when $default != null:
return $default(_that.id,_that.label);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label)  $default,) {final _that = this;
switch (_that) {
case _TableReference():
return $default(_that.id,_that.label);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label)?  $default,) {final _that = this;
switch (_that) {
case _TableReference() when $default != null:
return $default(_that.id,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TableReference implements TableReference {
  const _TableReference({required this.id, required this.label});
  factory _TableReference.fromJson(Map<String, dynamic> json) => _$TableReferenceFromJson(json);

@override final  String id;
@override final  String label;

/// Create a copy of TableReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TableReferenceCopyWith<_TableReference> get copyWith => __$TableReferenceCopyWithImpl<_TableReference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TableReferenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TableReference&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label);
}

@override
String toString() {
    return 'TableReference(id: $id, label: $label)';
}


}

/// @nodoc
abstract mixin class _$TableReferenceCopyWith<$Res> implements $TableReferenceCopyWith<$Res> {
  factory _$TableReferenceCopyWith(_TableReference value, $Res Function(_TableReference) _then) = __$TableReferenceCopyWithImpl;
@override @useResult
$Res call({
 String id, String label
});




}
/// @nodoc
class __$TableReferenceCopyWithImpl<$Res>
    implements _$TableReferenceCopyWith<$Res> {
  __$TableReferenceCopyWithImpl(this._self, this._then);

  final _TableReference _self;
  final $Res Function(_TableReference) _then;

/// Create a copy of TableReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,}) {
  return _then(_TableReference(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ResolvedTable {

 String get label;
/// Create a copy of ResolvedTable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResolvedTableCopyWith<ResolvedTable> get copyWith => _$ResolvedTableCopyWithImpl<ResolvedTable>(this as ResolvedTable, _$identity);

  /// Serializes this ResolvedTable to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResolvedTable;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResolvedTable&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResolvedTable;
  return Object.hash(runtimeType,_this.label);
}

@override
String toString() {
  final _this = this as ResolvedTable;
  return 'ResolvedTable(label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $ResolvedTableCopyWith<$Res>  {
  factory $ResolvedTableCopyWith(ResolvedTable value, $Res Function(ResolvedTable) _then) = _$ResolvedTableCopyWithImpl;
@useResult
$Res call({
 String label
});




}
/// @nodoc
class _$ResolvedTableCopyWithImpl<$Res>
    implements $ResolvedTableCopyWith<$Res> {
  _$ResolvedTableCopyWithImpl(this._self, this._then);

  final ResolvedTable _self;
  final $Res Function(ResolvedTable) _then;

/// Create a copy of ResolvedTable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,}) {
  return _then(ResolvedTable(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResolvedTable].
extension ResolvedTablePatterns on ResolvedTable {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResolvedTable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResolvedTable() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResolvedTable value)  $default,){
final _that = this;
switch (_that) {
case _ResolvedTable():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResolvedTable value)?  $default,){
final _that = this;
switch (_that) {
case _ResolvedTable() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResolvedTable() when $default != null:
return $default(_that.label);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label)  $default,) {final _that = this;
switch (_that) {
case _ResolvedTable():
return $default(_that.label);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label)?  $default,) {final _that = this;
switch (_that) {
case _ResolvedTable() when $default != null:
return $default(_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResolvedTable implements ResolvedTable {
  const _ResolvedTable({required this.label});
  factory _ResolvedTable.fromJson(Map<String, dynamic> json) => _$ResolvedTableFromJson(json);

@override final  String label;

/// Create a copy of ResolvedTable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResolvedTableCopyWith<_ResolvedTable> get copyWith => __$ResolvedTableCopyWithImpl<_ResolvedTable>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResolvedTableToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResolvedTable&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label);
}

@override
String toString() {
    return 'ResolvedTable(label: $label)';
}


}

/// @nodoc
abstract mixin class _$ResolvedTableCopyWith<$Res> implements $ResolvedTableCopyWith<$Res> {
  factory _$ResolvedTableCopyWith(_ResolvedTable value, $Res Function(_ResolvedTable) _then) = __$ResolvedTableCopyWithImpl;
@override @useResult
$Res call({
 String label
});




}
/// @nodoc
class __$ResolvedTableCopyWithImpl<$Res>
    implements _$ResolvedTableCopyWith<$Res> {
  __$ResolvedTableCopyWithImpl(this._self, this._then);

  final _ResolvedTable _self;
  final $Res Function(_ResolvedTable) _then;

/// Create a copy of ResolvedTable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,}) {
  return _then(_ResolvedTable(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ManagedTable {

 String get id; String get label; bool get active; String? get menuUrl;
/// Create a copy of ManagedTable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedTableCopyWith<ManagedTable> get copyWith => _$ManagedTableCopyWithImpl<ManagedTable>(this as ManagedTable, _$identity);

  /// Serializes this ManagedTable to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManagedTable;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedTable&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.menuUrl, _this.menuUrl) || other.menuUrl == _this.menuUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManagedTable;
  return Object.hash(runtimeType,_this.id,_this.label,_this.active,_this.menuUrl);
}

@override
String toString() {
  final _this = this as ManagedTable;
  return 'ManagedTable(id: ${_this.id}, label: ${_this.label}, active: ${_this.active}, menuUrl: ${_this.menuUrl})';
}


}

/// @nodoc
abstract mixin class $ManagedTableCopyWith<$Res>  {
  factory $ManagedTableCopyWith(ManagedTable value, $Res Function(ManagedTable) _then) = _$ManagedTableCopyWithImpl;
@useResult
$Res call({
 String id, String label, bool active, String? menuUrl
});




}
/// @nodoc
class _$ManagedTableCopyWithImpl<$Res>
    implements $ManagedTableCopyWith<$Res> {
  _$ManagedTableCopyWithImpl(this._self, this._then);

  final ManagedTable _self;
  final $Res Function(ManagedTable) _then;

/// Create a copy of ManagedTable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? active = null,Object? menuUrl = freezed,}) {
  return _then(ManagedTable(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,menuUrl: freezed == menuUrl ? _self.menuUrl : menuUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManagedTable].
extension ManagedTablePatterns on ManagedTable {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManagedTable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManagedTable() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManagedTable value)  $default,){
final _that = this;
switch (_that) {
case _ManagedTable():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManagedTable value)?  $default,){
final _that = this;
switch (_that) {
case _ManagedTable() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  bool active,  String? menuUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManagedTable() when $default != null:
return $default(_that.id,_that.label,_that.active,_that.menuUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  bool active,  String? menuUrl)  $default,) {final _that = this;
switch (_that) {
case _ManagedTable():
return $default(_that.id,_that.label,_that.active,_that.menuUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  bool active,  String? menuUrl)?  $default,) {final _that = this;
switch (_that) {
case _ManagedTable() when $default != null:
return $default(_that.id,_that.label,_that.active,_that.menuUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManagedTable implements ManagedTable {
  const _ManagedTable({required this.id, required this.label, required this.active, this.menuUrl});
  factory _ManagedTable.fromJson(Map<String, dynamic> json) => _$ManagedTableFromJson(json);

@override final  String id;
@override final  String label;
@override final  bool active;
@override final  String? menuUrl;

/// Create a copy of ManagedTable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagedTableCopyWith<_ManagedTable> get copyWith => __$ManagedTableCopyWithImpl<_ManagedTable>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagedTableToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagedTable&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.active, active) || other.active == active)&&(identical(other.menuUrl, menuUrl) || other.menuUrl == menuUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,active,menuUrl);
}

@override
String toString() {
    return 'ManagedTable(id: $id, label: $label, active: $active, menuUrl: $menuUrl)';
}


}

/// @nodoc
abstract mixin class _$ManagedTableCopyWith<$Res> implements $ManagedTableCopyWith<$Res> {
  factory _$ManagedTableCopyWith(_ManagedTable value, $Res Function(_ManagedTable) _then) = __$ManagedTableCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, bool active, String? menuUrl
});




}
/// @nodoc
class __$ManagedTableCopyWithImpl<$Res>
    implements _$ManagedTableCopyWith<$Res> {
  __$ManagedTableCopyWithImpl(this._self, this._then);

  final _ManagedTable _self;
  final $Res Function(_ManagedTable) _then;

/// Create a copy of ManagedTable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? active = null,Object? menuUrl = freezed,}) {
  return _then(_ManagedTable(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,menuUrl: freezed == menuUrl ? _self.menuUrl : menuUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SessionItem {

 String get id; String get productId; String get name; int get quantity; String? get observation; int get unitPriceCents; int get lineTotalCents;
/// Create a copy of SessionItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionItemCopyWith<SessionItem> get copyWith => _$SessionItemCopyWithImpl<SessionItem>(this as SessionItem, _$identity);

  /// Serializes this SessionItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.observation, _this.observation) || other.observation == _this.observation)&&(identical(other.unitPriceCents, _this.unitPriceCents) || other.unitPriceCents == _this.unitPriceCents)&&(identical(other.lineTotalCents, _this.lineTotalCents) || other.lineTotalCents == _this.lineTotalCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionItem;
  return Object.hash(runtimeType,_this.id,_this.productId,_this.name,_this.quantity,_this.observation,_this.unitPriceCents,_this.lineTotalCents);
}

@override
String toString() {
  final _this = this as SessionItem;
  return 'SessionItem(id: ${_this.id}, productId: ${_this.productId}, name: ${_this.name}, quantity: ${_this.quantity}, observation: ${_this.observation}, unitPriceCents: ${_this.unitPriceCents}, lineTotalCents: ${_this.lineTotalCents})';
}


}

/// @nodoc
abstract mixin class $SessionItemCopyWith<$Res>  {
  factory $SessionItemCopyWith(SessionItem value, $Res Function(SessionItem) _then) = _$SessionItemCopyWithImpl;
@useResult
$Res call({
 String id, String productId, String name, int quantity, String? observation, int unitPriceCents, int lineTotalCents
});




}
/// @nodoc
class _$SessionItemCopyWithImpl<$Res>
    implements $SessionItemCopyWith<$Res> {
  _$SessionItemCopyWithImpl(this._self, this._then);

  final SessionItem _self;
  final $Res Function(SessionItem) _then;

/// Create a copy of SessionItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? productId = null,Object? name = null,Object? quantity = null,Object? observation = freezed,Object? unitPriceCents = null,Object? lineTotalCents = null,}) {
  return _then(SessionItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,observation: freezed == observation ? _self.observation : observation // ignore: cast_nullable_to_non_nullable
as String?,unitPriceCents: null == unitPriceCents ? _self.unitPriceCents : unitPriceCents // ignore: cast_nullable_to_non_nullable
as int,lineTotalCents: null == lineTotalCents ? _self.lineTotalCents : lineTotalCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionItem].
extension SessionItemPatterns on SessionItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionItem value)  $default,){
final _that = this;
switch (_that) {
case _SessionItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionItem value)?  $default,){
final _that = this;
switch (_that) {
case _SessionItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String productId,  String name,  int quantity,  String? observation,  int unitPriceCents,  int lineTotalCents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionItem() when $default != null:
return $default(_that.id,_that.productId,_that.name,_that.quantity,_that.observation,_that.unitPriceCents,_that.lineTotalCents);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String productId,  String name,  int quantity,  String? observation,  int unitPriceCents,  int lineTotalCents)  $default,) {final _that = this;
switch (_that) {
case _SessionItem():
return $default(_that.id,_that.productId,_that.name,_that.quantity,_that.observation,_that.unitPriceCents,_that.lineTotalCents);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String productId,  String name,  int quantity,  String? observation,  int unitPriceCents,  int lineTotalCents)?  $default,) {final _that = this;
switch (_that) {
case _SessionItem() when $default != null:
return $default(_that.id,_that.productId,_that.name,_that.quantity,_that.observation,_that.unitPriceCents,_that.lineTotalCents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionItem implements SessionItem {
  const _SessionItem({required this.id, required this.productId, required this.name, required this.quantity, this.observation, required this.unitPriceCents, required this.lineTotalCents});
  factory _SessionItem.fromJson(Map<String, dynamic> json) => _$SessionItemFromJson(json);

@override final  String id;
@override final  String productId;
@override final  String name;
@override final  int quantity;
@override final  String? observation;
@override final  int unitPriceCents;
@override final  int lineTotalCents;

/// Create a copy of SessionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionItemCopyWith<_SessionItem> get copyWith => __$SessionItemCopyWithImpl<_SessionItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionItem&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.observation, observation) || other.observation == observation)&&(identical(other.unitPriceCents, unitPriceCents) || other.unitPriceCents == unitPriceCents)&&(identical(other.lineTotalCents, lineTotalCents) || other.lineTotalCents == lineTotalCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,productId,name,quantity,observation,unitPriceCents,lineTotalCents);
}

@override
String toString() {
    return 'SessionItem(id: $id, productId: $productId, name: $name, quantity: $quantity, observation: $observation, unitPriceCents: $unitPriceCents, lineTotalCents: $lineTotalCents)';
}


}

/// @nodoc
abstract mixin class _$SessionItemCopyWith<$Res> implements $SessionItemCopyWith<$Res> {
  factory _$SessionItemCopyWith(_SessionItem value, $Res Function(_SessionItem) _then) = __$SessionItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String productId, String name, int quantity, String? observation, int unitPriceCents, int lineTotalCents
});




}
/// @nodoc
class __$SessionItemCopyWithImpl<$Res>
    implements _$SessionItemCopyWith<$Res> {
  __$SessionItemCopyWithImpl(this._self, this._then);

  final _SessionItem _self;
  final $Res Function(_SessionItem) _then;

/// Create a copy of SessionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? productId = null,Object? name = null,Object? quantity = null,Object? observation = freezed,Object? unitPriceCents = null,Object? lineTotalCents = null,}) {
  return _then(_SessionItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,observation: freezed == observation ? _self.observation : observation // ignore: cast_nullable_to_non_nullable
as String?,unitPriceCents: null == unitPriceCents ? _self.unitPriceCents : unitPriceCents // ignore: cast_nullable_to_non_nullable
as int,lineTotalCents: null == lineTotalCents ? _self.lineTotalCents : lineTotalCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SessionParticipant {

 String get id; String get name; String? get observation; List<SessionItem> get items;
/// Create a copy of SessionParticipant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionParticipantCopyWith<SessionParticipant> get copyWith => _$SessionParticipantCopyWithImpl<SessionParticipant>(this as SessionParticipant, _$identity);

  /// Serializes this SessionParticipant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionParticipant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionParticipant&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.observation, _this.observation) || other.observation == _this.observation)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionParticipant;
  return Object.hash(runtimeType,_this.id,_this.name,_this.observation,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as SessionParticipant;
  return 'SessionParticipant(id: ${_this.id}, name: ${_this.name}, observation: ${_this.observation}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $SessionParticipantCopyWith<$Res>  {
  factory $SessionParticipantCopyWith(SessionParticipant value, $Res Function(SessionParticipant) _then) = _$SessionParticipantCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? observation, List<SessionItem> items
});




}
/// @nodoc
class _$SessionParticipantCopyWithImpl<$Res>
    implements $SessionParticipantCopyWith<$Res> {
  _$SessionParticipantCopyWithImpl(this._self, this._then);

  final SessionParticipant _self;
  final $Res Function(SessionParticipant) _then;

/// Create a copy of SessionParticipant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? observation = freezed,Object? items = null,}) {
  return _then(SessionParticipant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,observation: freezed == observation ? _self.observation : observation // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SessionItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionParticipant].
extension SessionParticipantPatterns on SessionParticipant {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionParticipant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionParticipant() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionParticipant value)  $default,){
final _that = this;
switch (_that) {
case _SessionParticipant():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionParticipant value)?  $default,){
final _that = this;
switch (_that) {
case _SessionParticipant() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? observation,  List<SessionItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionParticipant() when $default != null:
return $default(_that.id,_that.name,_that.observation,_that.items);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? observation,  List<SessionItem> items)  $default,) {final _that = this;
switch (_that) {
case _SessionParticipant():
return $default(_that.id,_that.name,_that.observation,_that.items);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? observation,  List<SessionItem> items)?  $default,) {final _that = this;
switch (_that) {
case _SessionParticipant() when $default != null:
return $default(_that.id,_that.name,_that.observation,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionParticipant implements SessionParticipant {
  const _SessionParticipant({required this.id, required this.name, this.observation,  List<SessionItem> items = const []}): _items = items;
  factory _SessionParticipant.fromJson(Map<String, dynamic> json) => _$SessionParticipantFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? observation;
 final  List<SessionItem> _items;
@override@JsonKey() List<SessionItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of SessionParticipant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionParticipantCopyWith<_SessionParticipant> get copyWith => __$SessionParticipantCopyWithImpl<_SessionParticipant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionParticipantToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionParticipant&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.observation, observation) || other.observation == observation)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,observation,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'SessionParticipant(id: $id, name: $name, observation: $observation, items: $items)';
}


}

/// @nodoc
abstract mixin class _$SessionParticipantCopyWith<$Res> implements $SessionParticipantCopyWith<$Res> {
  factory _$SessionParticipantCopyWith(_SessionParticipant value, $Res Function(_SessionParticipant) _then) = __$SessionParticipantCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? observation, List<SessionItem> items
});




}
/// @nodoc
class __$SessionParticipantCopyWithImpl<$Res>
    implements _$SessionParticipantCopyWith<$Res> {
  __$SessionParticipantCopyWithImpl(this._self, this._then);

  final _SessionParticipant _self;
  final $Res Function(_SessionParticipant) _then;

/// Create a copy of SessionParticipant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? observation = freezed,Object? items = null,}) {
  return _then(_SessionParticipant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,observation: freezed == observation ? _self.observation : observation // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SessionItem>,
  ));
}


}


/// @nodoc
mixin _$TableSession {

 String get sessionId; int get revision; bool get completed; TableReference get table; List<SessionParticipant> get participants; int get totalCents; String? get participantToken; String? get participantId;
/// Create a copy of TableSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableSessionCopyWith<TableSession> get copyWith => _$TableSessionCopyWithImpl<TableSession>(this as TableSession, _$identity);

  /// Serializes this TableSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TableSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableSession&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.revision, _this.revision) || other.revision == _this.revision)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.table, _this.table) || other.table == _this.table)&&const DeepCollectionEquality().equals(other.participants, _this.participants)&&(identical(other.totalCents, _this.totalCents) || other.totalCents == _this.totalCents)&&(identical(other.participantToken, _this.participantToken) || other.participantToken == _this.participantToken)&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TableSession;
  return Object.hash(runtimeType,_this.sessionId,_this.revision,_this.completed,_this.table,const DeepCollectionEquality().hash(_this.participants),_this.totalCents,_this.participantToken,_this.participantId);
}

@override
String toString() {
  final _this = this as TableSession;
  return 'TableSession(sessionId: ${_this.sessionId}, revision: ${_this.revision}, completed: ${_this.completed}, table: ${_this.table}, participants: ${_this.participants}, totalCents: ${_this.totalCents}, participantToken: ${_this.participantToken}, participantId: ${_this.participantId})';
}


}

/// @nodoc
abstract mixin class $TableSessionCopyWith<$Res>  {
  factory $TableSessionCopyWith(TableSession value, $Res Function(TableSession) _then) = _$TableSessionCopyWithImpl;
@useResult
$Res call({
 String sessionId, int revision, bool completed, TableReference table, List<SessionParticipant> participants, int totalCents, String? participantToken, String? participantId
});


$TableReferenceCopyWith<$Res> get table;

}
/// @nodoc
class _$TableSessionCopyWithImpl<$Res>
    implements $TableSessionCopyWith<$Res> {
  _$TableSessionCopyWithImpl(this._self, this._then);

  final TableSession _self;
  final $Res Function(TableSession) _then;

/// Create a copy of TableSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? revision = null,Object? completed = null,Object? table = null,Object? participants = null,Object? totalCents = null,Object? participantToken = freezed,Object? participantId = freezed,}) {
  return _then(TableSession(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,table: null == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as TableReference,participants: null == participants ? _self.participants : participants // ignore: cast_nullable_to_non_nullable
as List<SessionParticipant>,totalCents: null == totalCents ? _self.totalCents : totalCents // ignore: cast_nullable_to_non_nullable
as int,participantToken: freezed == participantToken ? _self.participantToken : participantToken // ignore: cast_nullable_to_non_nullable
as String?,participantId: freezed == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of TableSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TableReferenceCopyWith<$Res> get table {
  
  return $TableReferenceCopyWith<$Res>(_self.table, (value) {
    return _then(_self.copyWith(table: value));
  });
}
}


/// Adds pattern-matching-related methods to [TableSession].
extension TableSessionPatterns on TableSession {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TableSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TableSession() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TableSession value)  $default,){
final _that = this;
switch (_that) {
case _TableSession():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TableSession value)?  $default,){
final _that = this;
switch (_that) {
case _TableSession() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  int revision,  bool completed,  TableReference table,  List<SessionParticipant> participants,  int totalCents,  String? participantToken,  String? participantId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TableSession() when $default != null:
return $default(_that.sessionId,_that.revision,_that.completed,_that.table,_that.participants,_that.totalCents,_that.participantToken,_that.participantId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  int revision,  bool completed,  TableReference table,  List<SessionParticipant> participants,  int totalCents,  String? participantToken,  String? participantId)  $default,) {final _that = this;
switch (_that) {
case _TableSession():
return $default(_that.sessionId,_that.revision,_that.completed,_that.table,_that.participants,_that.totalCents,_that.participantToken,_that.participantId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  int revision,  bool completed,  TableReference table,  List<SessionParticipant> participants,  int totalCents,  String? participantToken,  String? participantId)?  $default,) {final _that = this;
switch (_that) {
case _TableSession() when $default != null:
return $default(_that.sessionId,_that.revision,_that.completed,_that.table,_that.participants,_that.totalCents,_that.participantToken,_that.participantId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TableSession implements TableSession {
  const _TableSession({required this.sessionId, required this.revision, required this.completed, required this.table,  List<SessionParticipant> participants = const [], required this.totalCents, this.participantToken, this.participantId}): _participants = participants;
  factory _TableSession.fromJson(Map<String, dynamic> json) => _$TableSessionFromJson(json);

@override final  String sessionId;
@override final  int revision;
@override final  bool completed;
@override final  TableReference table;
 final  List<SessionParticipant> _participants;
@override@JsonKey() List<SessionParticipant> get participants {
  if (_participants is EqualUnmodifiableListView) return _participants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participants);
}

@override final  int totalCents;
@override final  String? participantToken;
@override final  String? participantId;

/// Create a copy of TableSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TableSessionCopyWith<_TableSession> get copyWith => __$TableSessionCopyWithImpl<_TableSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TableSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TableSession&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.table, table) || other.table == table)&&const DeepCollectionEquality().equals(other.participants, _participants)&&(identical(other.totalCents, totalCents) || other.totalCents == totalCents)&&(identical(other.participantToken, participantToken) || other.participantToken == participantToken)&&(identical(other.participantId, participantId) || other.participantId == participantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,revision,completed,table,const DeepCollectionEquality().hash(_participants),totalCents,participantToken,participantId);
}

@override
String toString() {
    return 'TableSession(sessionId: $sessionId, revision: $revision, completed: $completed, table: $table, participants: $participants, totalCents: $totalCents, participantToken: $participantToken, participantId: $participantId)';
}


}

/// @nodoc
abstract mixin class _$TableSessionCopyWith<$Res> implements $TableSessionCopyWith<$Res> {
  factory _$TableSessionCopyWith(_TableSession value, $Res Function(_TableSession) _then) = __$TableSessionCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, int revision, bool completed, TableReference table, List<SessionParticipant> participants, int totalCents, String? participantToken, String? participantId
});


@override $TableReferenceCopyWith<$Res> get table;

}
/// @nodoc
class __$TableSessionCopyWithImpl<$Res>
    implements _$TableSessionCopyWith<$Res> {
  __$TableSessionCopyWithImpl(this._self, this._then);

  final _TableSession _self;
  final $Res Function(_TableSession) _then;

/// Create a copy of TableSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? revision = null,Object? completed = null,Object? table = null,Object? participants = null,Object? totalCents = null,Object? participantToken = freezed,Object? participantId = freezed,}) {
  return _then(_TableSession(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,table: null == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as TableReference,participants: null == participants ? _self._participants : participants // ignore: cast_nullable_to_non_nullable
as List<SessionParticipant>,totalCents: null == totalCents ? _self.totalCents : totalCents // ignore: cast_nullable_to_non_nullable
as int,participantToken: freezed == participantToken ? _self.participantToken : participantToken // ignore: cast_nullable_to_non_nullable
as String?,participantId: freezed == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of TableSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TableReferenceCopyWith<$Res> get table {
  
  return $TableReferenceCopyWith<$Res>(_self.table, (value) {
    return _then(_self.copyWith(table: value));
  });
}
}


/// @nodoc
mixin _$OrderItemView {

 String? get id; String? get productId; String? get name; int get quantity; String? get productNameSnapshot; String? get participantNameSnapshot; String? get observation; int? get unitPriceCents; int? get lineTotalCents;
/// Create a copy of OrderItemView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemViewCopyWith<OrderItemView> get copyWith => _$OrderItemViewCopyWithImpl<OrderItemView>(this as OrderItemView, _$identity);

  /// Serializes this OrderItemView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderItemView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItemView&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.productNameSnapshot, _this.productNameSnapshot) || other.productNameSnapshot == _this.productNameSnapshot)&&(identical(other.participantNameSnapshot, _this.participantNameSnapshot) || other.participantNameSnapshot == _this.participantNameSnapshot)&&(identical(other.observation, _this.observation) || other.observation == _this.observation)&&(identical(other.unitPriceCents, _this.unitPriceCents) || other.unitPriceCents == _this.unitPriceCents)&&(identical(other.lineTotalCents, _this.lineTotalCents) || other.lineTotalCents == _this.lineTotalCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderItemView;
  return Object.hash(runtimeType,_this.id,_this.productId,_this.name,_this.quantity,_this.productNameSnapshot,_this.participantNameSnapshot,_this.observation,_this.unitPriceCents,_this.lineTotalCents);
}

@override
String toString() {
  final _this = this as OrderItemView;
  return 'OrderItemView(id: ${_this.id}, productId: ${_this.productId}, name: ${_this.name}, quantity: ${_this.quantity}, productNameSnapshot: ${_this.productNameSnapshot}, participantNameSnapshot: ${_this.participantNameSnapshot}, observation: ${_this.observation}, unitPriceCents: ${_this.unitPriceCents}, lineTotalCents: ${_this.lineTotalCents})';
}


}

/// @nodoc
abstract mixin class $OrderItemViewCopyWith<$Res>  {
  factory $OrderItemViewCopyWith(OrderItemView value, $Res Function(OrderItemView) _then) = _$OrderItemViewCopyWithImpl;
@useResult
$Res call({
 String? id, String? productId, String? name, int quantity, String? productNameSnapshot, String? participantNameSnapshot, String? observation, int? unitPriceCents, int? lineTotalCents
});




}
/// @nodoc
class _$OrderItemViewCopyWithImpl<$Res>
    implements $OrderItemViewCopyWith<$Res> {
  _$OrderItemViewCopyWithImpl(this._self, this._then);

  final OrderItemView _self;
  final $Res Function(OrderItemView) _then;

/// Create a copy of OrderItemView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? productId = freezed,Object? name = freezed,Object? quantity = null,Object? productNameSnapshot = freezed,Object? participantNameSnapshot = freezed,Object? observation = freezed,Object? unitPriceCents = freezed,Object? lineTotalCents = freezed,}) {
  return _then(OrderItemView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,productNameSnapshot: freezed == productNameSnapshot ? _self.productNameSnapshot : productNameSnapshot // ignore: cast_nullable_to_non_nullable
as String?,participantNameSnapshot: freezed == participantNameSnapshot ? _self.participantNameSnapshot : participantNameSnapshot // ignore: cast_nullable_to_non_nullable
as String?,observation: freezed == observation ? _self.observation : observation // ignore: cast_nullable_to_non_nullable
as String?,unitPriceCents: freezed == unitPriceCents ? _self.unitPriceCents : unitPriceCents // ignore: cast_nullable_to_non_nullable
as int?,lineTotalCents: freezed == lineTotalCents ? _self.lineTotalCents : lineTotalCents // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderItemView].
extension OrderItemViewPatterns on OrderItemView {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItemView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItemView() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItemView value)  $default,){
final _that = this;
switch (_that) {
case _OrderItemView():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItemView value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItemView() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? productId,  String? name,  int quantity,  String? productNameSnapshot,  String? participantNameSnapshot,  String? observation,  int? unitPriceCents,  int? lineTotalCents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItemView() when $default != null:
return $default(_that.id,_that.productId,_that.name,_that.quantity,_that.productNameSnapshot,_that.participantNameSnapshot,_that.observation,_that.unitPriceCents,_that.lineTotalCents);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? productId,  String? name,  int quantity,  String? productNameSnapshot,  String? participantNameSnapshot,  String? observation,  int? unitPriceCents,  int? lineTotalCents)  $default,) {final _that = this;
switch (_that) {
case _OrderItemView():
return $default(_that.id,_that.productId,_that.name,_that.quantity,_that.productNameSnapshot,_that.participantNameSnapshot,_that.observation,_that.unitPriceCents,_that.lineTotalCents);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? productId,  String? name,  int quantity,  String? productNameSnapshot,  String? participantNameSnapshot,  String? observation,  int? unitPriceCents,  int? lineTotalCents)?  $default,) {final _that = this;
switch (_that) {
case _OrderItemView() when $default != null:
return $default(_that.id,_that.productId,_that.name,_that.quantity,_that.productNameSnapshot,_that.participantNameSnapshot,_that.observation,_that.unitPriceCents,_that.lineTotalCents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItemView implements OrderItemView {
  const _OrderItemView({this.id, this.productId, this.name, required this.quantity, this.productNameSnapshot, this.participantNameSnapshot, this.observation, this.unitPriceCents, this.lineTotalCents});
  factory _OrderItemView.fromJson(Map<String, dynamic> json) => _$OrderItemViewFromJson(json);

@override final  String? id;
@override final  String? productId;
@override final  String? name;
@override final  int quantity;
@override final  String? productNameSnapshot;
@override final  String? participantNameSnapshot;
@override final  String? observation;
@override final  int? unitPriceCents;
@override final  int? lineTotalCents;

/// Create a copy of OrderItemView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemViewCopyWith<_OrderItemView> get copyWith => __$OrderItemViewCopyWithImpl<_OrderItemView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemViewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItemView&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.productNameSnapshot, productNameSnapshot) || other.productNameSnapshot == productNameSnapshot)&&(identical(other.participantNameSnapshot, participantNameSnapshot) || other.participantNameSnapshot == participantNameSnapshot)&&(identical(other.observation, observation) || other.observation == observation)&&(identical(other.unitPriceCents, unitPriceCents) || other.unitPriceCents == unitPriceCents)&&(identical(other.lineTotalCents, lineTotalCents) || other.lineTotalCents == lineTotalCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,productId,name,quantity,productNameSnapshot,participantNameSnapshot,observation,unitPriceCents,lineTotalCents);
}

@override
String toString() {
    return 'OrderItemView(id: $id, productId: $productId, name: $name, quantity: $quantity, productNameSnapshot: $productNameSnapshot, participantNameSnapshot: $participantNameSnapshot, observation: $observation, unitPriceCents: $unitPriceCents, lineTotalCents: $lineTotalCents)';
}


}

/// @nodoc
abstract mixin class _$OrderItemViewCopyWith<$Res> implements $OrderItemViewCopyWith<$Res> {
  factory _$OrderItemViewCopyWith(_OrderItemView value, $Res Function(_OrderItemView) _then) = __$OrderItemViewCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? productId, String? name, int quantity, String? productNameSnapshot, String? participantNameSnapshot, String? observation, int? unitPriceCents, int? lineTotalCents
});




}
/// @nodoc
class __$OrderItemViewCopyWithImpl<$Res>
    implements _$OrderItemViewCopyWith<$Res> {
  __$OrderItemViewCopyWithImpl(this._self, this._then);

  final _OrderItemView _self;
  final $Res Function(_OrderItemView) _then;

/// Create a copy of OrderItemView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? productId = freezed,Object? name = freezed,Object? quantity = null,Object? productNameSnapshot = freezed,Object? participantNameSnapshot = freezed,Object? observation = freezed,Object? unitPriceCents = freezed,Object? lineTotalCents = freezed,}) {
  return _then(_OrderItemView(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,productNameSnapshot: freezed == productNameSnapshot ? _self.productNameSnapshot : productNameSnapshot // ignore: cast_nullable_to_non_nullable
as String?,participantNameSnapshot: freezed == participantNameSnapshot ? _self.participantNameSnapshot : participantNameSnapshot // ignore: cast_nullable_to_non_nullable
as String?,observation: freezed == observation ? _self.observation : observation // ignore: cast_nullable_to_non_nullable
as String?,unitPriceCents: freezed == unitPriceCents ? _self.unitPriceCents : unitPriceCents // ignore: cast_nullable_to_non_nullable
as int?,lineTotalCents: freezed == lineTotalCents ? _self.lineTotalCents : lineTotalCents // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$OrderParticipantView {

 String get id; String get name;
/// Create a copy of OrderParticipantView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderParticipantViewCopyWith<OrderParticipantView> get copyWith => _$OrderParticipantViewCopyWithImpl<OrderParticipantView>(this as OrderParticipantView, _$identity);

  /// Serializes this OrderParticipantView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderParticipantView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderParticipantView&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderParticipantView;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as OrderParticipantView;
  return 'OrderParticipantView(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $OrderParticipantViewCopyWith<$Res>  {
  factory $OrderParticipantViewCopyWith(OrderParticipantView value, $Res Function(OrderParticipantView) _then) = _$OrderParticipantViewCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$OrderParticipantViewCopyWithImpl<$Res>
    implements $OrderParticipantViewCopyWith<$Res> {
  _$OrderParticipantViewCopyWithImpl(this._self, this._then);

  final OrderParticipantView _self;
  final $Res Function(OrderParticipantView) _then;

/// Create a copy of OrderParticipantView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(OrderParticipantView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderParticipantView].
extension OrderParticipantViewPatterns on OrderParticipantView {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderParticipantView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderParticipantView() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderParticipantView value)  $default,){
final _that = this;
switch (_that) {
case _OrderParticipantView():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderParticipantView value)?  $default,){
final _that = this;
switch (_that) {
case _OrderParticipantView() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderParticipantView() when $default != null:
return $default(_that.id,_that.name);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _OrderParticipantView():
return $default(_that.id,_that.name);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _OrderParticipantView() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderParticipantView implements OrderParticipantView {
  const _OrderParticipantView({required this.id, required this.name});
  factory _OrderParticipantView.fromJson(Map<String, dynamic> json) => _$OrderParticipantViewFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of OrderParticipantView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderParticipantViewCopyWith<_OrderParticipantView> get copyWith => __$OrderParticipantViewCopyWithImpl<_OrderParticipantView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderParticipantViewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderParticipantView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'OrderParticipantView(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$OrderParticipantViewCopyWith<$Res> implements $OrderParticipantViewCopyWith<$Res> {
  factory _$OrderParticipantViewCopyWith(_OrderParticipantView value, $Res Function(_OrderParticipantView) _then) = __$OrderParticipantViewCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$OrderParticipantViewCopyWithImpl<$Res>
    implements _$OrderParticipantViewCopyWith<$Res> {
  __$OrderParticipantViewCopyWithImpl(this._self, this._then);

  final _OrderParticipantView _self;
  final $Res Function(_OrderParticipantView) _then;

/// Create a copy of OrderParticipantView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_OrderParticipantView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OrderView {

 String get id; String get status; String? get customerName; DateTime? get createdAt; List<OrderItemView> get items; int? get subtotalCents; int? get totalCents; String? get trackingToken; TableReference? get table; OrderParticipantView? get tableOrderParticipant;
/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderViewCopyWith<OrderView> get copyWith => _$OrderViewCopyWithImpl<OrderView>(this as OrderView, _$identity);

  /// Serializes this OrderView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderView&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.subtotalCents, _this.subtotalCents) || other.subtotalCents == _this.subtotalCents)&&(identical(other.totalCents, _this.totalCents) || other.totalCents == _this.totalCents)&&(identical(other.trackingToken, _this.trackingToken) || other.trackingToken == _this.trackingToken)&&(identical(other.table, _this.table) || other.table == _this.table)&&(identical(other.tableOrderParticipant, _this.tableOrderParticipant) || other.tableOrderParticipant == _this.tableOrderParticipant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderView;
  return Object.hash(runtimeType,_this.id,_this.status,_this.customerName,_this.createdAt,const DeepCollectionEquality().hash(_this.items),_this.subtotalCents,_this.totalCents,_this.trackingToken,_this.table,_this.tableOrderParticipant);
}

@override
String toString() {
  final _this = this as OrderView;
  return 'OrderView(id: ${_this.id}, status: ${_this.status}, customerName: ${_this.customerName}, createdAt: ${_this.createdAt}, items: ${_this.items}, subtotalCents: ${_this.subtotalCents}, totalCents: ${_this.totalCents}, trackingToken: ${_this.trackingToken}, table: ${_this.table}, tableOrderParticipant: ${_this.tableOrderParticipant})';
}


}

/// @nodoc
abstract mixin class $OrderViewCopyWith<$Res>  {
  factory $OrderViewCopyWith(OrderView value, $Res Function(OrderView) _then) = _$OrderViewCopyWithImpl;
@useResult
$Res call({
 String id, String status, String? customerName, DateTime? createdAt, List<OrderItemView> items, int? subtotalCents, int? totalCents, String? trackingToken, TableReference? table, OrderParticipantView? tableOrderParticipant
});


$TableReferenceCopyWith<$Res>? get table;$OrderParticipantViewCopyWith<$Res>? get tableOrderParticipant;

}
/// @nodoc
class _$OrderViewCopyWithImpl<$Res>
    implements $OrderViewCopyWith<$Res> {
  _$OrderViewCopyWithImpl(this._self, this._then);

  final OrderView _self;
  final $Res Function(OrderView) _then;

/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? customerName = freezed,Object? createdAt = freezed,Object? items = null,Object? subtotalCents = freezed,Object? totalCents = freezed,Object? trackingToken = freezed,Object? table = freezed,Object? tableOrderParticipant = freezed,}) {
  return _then(OrderView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemView>,subtotalCents: freezed == subtotalCents ? _self.subtotalCents : subtotalCents // ignore: cast_nullable_to_non_nullable
as int?,totalCents: freezed == totalCents ? _self.totalCents : totalCents // ignore: cast_nullable_to_non_nullable
as int?,trackingToken: freezed == trackingToken ? _self.trackingToken : trackingToken // ignore: cast_nullable_to_non_nullable
as String?,table: freezed == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as TableReference?,tableOrderParticipant: freezed == tableOrderParticipant ? _self.tableOrderParticipant : tableOrderParticipant // ignore: cast_nullable_to_non_nullable
as OrderParticipantView?,
  ));
}
/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TableReferenceCopyWith<$Res>? get table {
    if (_self.table == null) {
    return null;
  }

  return $TableReferenceCopyWith<$Res>(_self.table!, (value) {
    return _then(_self.copyWith(table: value));
  });
}/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderParticipantViewCopyWith<$Res>? get tableOrderParticipant {
    if (_self.tableOrderParticipant == null) {
    return null;
  }

  return $OrderParticipantViewCopyWith<$Res>(_self.tableOrderParticipant!, (value) {
    return _then(_self.copyWith(tableOrderParticipant: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderView].
extension OrderViewPatterns on OrderView {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderView() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderView value)  $default,){
final _that = this;
switch (_that) {
case _OrderView():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderView value)?  $default,){
final _that = this;
switch (_that) {
case _OrderView() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String status,  String? customerName,  DateTime? createdAt,  List<OrderItemView> items,  int? subtotalCents,  int? totalCents,  String? trackingToken,  TableReference? table,  OrderParticipantView? tableOrderParticipant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderView() when $default != null:
return $default(_that.id,_that.status,_that.customerName,_that.createdAt,_that.items,_that.subtotalCents,_that.totalCents,_that.trackingToken,_that.table,_that.tableOrderParticipant);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String status,  String? customerName,  DateTime? createdAt,  List<OrderItemView> items,  int? subtotalCents,  int? totalCents,  String? trackingToken,  TableReference? table,  OrderParticipantView? tableOrderParticipant)  $default,) {final _that = this;
switch (_that) {
case _OrderView():
return $default(_that.id,_that.status,_that.customerName,_that.createdAt,_that.items,_that.subtotalCents,_that.totalCents,_that.trackingToken,_that.table,_that.tableOrderParticipant);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String status,  String? customerName,  DateTime? createdAt,  List<OrderItemView> items,  int? subtotalCents,  int? totalCents,  String? trackingToken,  TableReference? table,  OrderParticipantView? tableOrderParticipant)?  $default,) {final _that = this;
switch (_that) {
case _OrderView() when $default != null:
return $default(_that.id,_that.status,_that.customerName,_that.createdAt,_that.items,_that.subtotalCents,_that.totalCents,_that.trackingToken,_that.table,_that.tableOrderParticipant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderView implements OrderView {
  const _OrderView({required this.id, required this.status, this.customerName, this.createdAt,  List<OrderItemView> items = const [], this.subtotalCents, this.totalCents, this.trackingToken, this.table, this.tableOrderParticipant}): _items = items;
  factory _OrderView.fromJson(Map<String, dynamic> json) => _$OrderViewFromJson(json);

@override final  String id;
@override final  String status;
@override final  String? customerName;
@override final  DateTime? createdAt;
 final  List<OrderItemView> _items;
@override@JsonKey() List<OrderItemView> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int? subtotalCents;
@override final  int? totalCents;
@override final  String? trackingToken;
@override final  TableReference? table;
@override final  OrderParticipantView? tableOrderParticipant;

/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderViewCopyWith<_OrderView> get copyWith => __$OrderViewCopyWithImpl<_OrderView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderViewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderView&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.subtotalCents, subtotalCents) || other.subtotalCents == subtotalCents)&&(identical(other.totalCents, totalCents) || other.totalCents == totalCents)&&(identical(other.trackingToken, trackingToken) || other.trackingToken == trackingToken)&&(identical(other.table, table) || other.table == table)&&(identical(other.tableOrderParticipant, tableOrderParticipant) || other.tableOrderParticipant == tableOrderParticipant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,customerName,createdAt,const DeepCollectionEquality().hash(_items),subtotalCents,totalCents,trackingToken,table,tableOrderParticipant);
}

@override
String toString() {
    return 'OrderView(id: $id, status: $status, customerName: $customerName, createdAt: $createdAt, items: $items, subtotalCents: $subtotalCents, totalCents: $totalCents, trackingToken: $trackingToken, table: $table, tableOrderParticipant: $tableOrderParticipant)';
}


}

/// @nodoc
abstract mixin class _$OrderViewCopyWith<$Res> implements $OrderViewCopyWith<$Res> {
  factory _$OrderViewCopyWith(_OrderView value, $Res Function(_OrderView) _then) = __$OrderViewCopyWithImpl;
@override @useResult
$Res call({
 String id, String status, String? customerName, DateTime? createdAt, List<OrderItemView> items, int? subtotalCents, int? totalCents, String? trackingToken, TableReference? table, OrderParticipantView? tableOrderParticipant
});


@override $TableReferenceCopyWith<$Res>? get table;@override $OrderParticipantViewCopyWith<$Res>? get tableOrderParticipant;

}
/// @nodoc
class __$OrderViewCopyWithImpl<$Res>
    implements _$OrderViewCopyWith<$Res> {
  __$OrderViewCopyWithImpl(this._self, this._then);

  final _OrderView _self;
  final $Res Function(_OrderView) _then;

/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? customerName = freezed,Object? createdAt = freezed,Object? items = null,Object? subtotalCents = freezed,Object? totalCents = freezed,Object? trackingToken = freezed,Object? table = freezed,Object? tableOrderParticipant = freezed,}) {
  return _then(_OrderView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemView>,subtotalCents: freezed == subtotalCents ? _self.subtotalCents : subtotalCents // ignore: cast_nullable_to_non_nullable
as int?,totalCents: freezed == totalCents ? _self.totalCents : totalCents // ignore: cast_nullable_to_non_nullable
as int?,trackingToken: freezed == trackingToken ? _self.trackingToken : trackingToken // ignore: cast_nullable_to_non_nullable
as String?,table: freezed == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as TableReference?,tableOrderParticipant: freezed == tableOrderParticipant ? _self.tableOrderParticipant : tableOrderParticipant // ignore: cast_nullable_to_non_nullable
as OrderParticipantView?,
  ));
}

/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TableReferenceCopyWith<$Res>? get table {
    if (_self.table == null) {
    return null;
  }

  return $TableReferenceCopyWith<$Res>(_self.table!, (value) {
    return _then(_self.copyWith(table: value));
  });
}/// Create a copy of OrderView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderParticipantViewCopyWith<$Res>? get tableOrderParticipant {
    if (_self.tableOrderParticipant == null) {
    return null;
  }

  return $OrderParticipantViewCopyWith<$Res>(_self.tableOrderParticipant!, (value) {
    return _then(_self.copyWith(tableOrderParticipant: value));
  });
}
}


/// @nodoc
mixin _$AuthResponse {

 String get accessToken; String get tokenType; int get expiresIn; String? get role;
/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthResponseCopyWith<AuthResponse> get copyWith => _$AuthResponseCopyWithImpl<AuthResponse>(this as AuthResponse, _$identity);

  /// Serializes this AuthResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthResponse&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken)&&(identical(other.tokenType, _this.tokenType) || other.tokenType == _this.tokenType)&&(identical(other.expiresIn, _this.expiresIn) || other.expiresIn == _this.expiresIn)&&(identical(other.role, _this.role) || other.role == _this.role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthResponse;
  return Object.hash(runtimeType,_this.accessToken,_this.tokenType,_this.expiresIn,_this.role);
}

@override
String toString() {
  final _this = this as AuthResponse;
  return 'AuthResponse(accessToken: ${_this.accessToken}, tokenType: ${_this.tokenType}, expiresIn: ${_this.expiresIn}, role: ${_this.role})';
}


}

/// @nodoc
abstract mixin class $AuthResponseCopyWith<$Res>  {
  factory $AuthResponseCopyWith(AuthResponse value, $Res Function(AuthResponse) _then) = _$AuthResponseCopyWithImpl;
@useResult
$Res call({
 String accessToken, String tokenType, int expiresIn, String? role
});




}
/// @nodoc
class _$AuthResponseCopyWithImpl<$Res>
    implements $AuthResponseCopyWith<$Res> {
  _$AuthResponseCopyWithImpl(this._self, this._then);

  final AuthResponse _self;
  final $Res Function(AuthResponse) _then;

/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? tokenType = null,Object? expiresIn = null,Object? role = freezed,}) {
  return _then(AuthResponse(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,tokenType: null == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthResponse].
extension AuthResponsePatterns on AuthResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthResponse value)  $default,){
final _that = this;
switch (_that) {
case _AuthResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AuthResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accessToken,  String tokenType,  int expiresIn,  String? role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthResponse() when $default != null:
return $default(_that.accessToken,_that.tokenType,_that.expiresIn,_that.role);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accessToken,  String tokenType,  int expiresIn,  String? role)  $default,) {final _that = this;
switch (_that) {
case _AuthResponse():
return $default(_that.accessToken,_that.tokenType,_that.expiresIn,_that.role);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accessToken,  String tokenType,  int expiresIn,  String? role)?  $default,) {final _that = this;
switch (_that) {
case _AuthResponse() when $default != null:
return $default(_that.accessToken,_that.tokenType,_that.expiresIn,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthResponse implements AuthResponse {
  const _AuthResponse({required this.accessToken, required this.tokenType, required this.expiresIn, this.role});
  factory _AuthResponse.fromJson(Map<String, dynamic> json) => _$AuthResponseFromJson(json);

@override final  String accessToken;
@override final  String tokenType;
@override final  int expiresIn;
@override final  String? role;

/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthResponseCopyWith<_AuthResponse> get copyWith => __$AuthResponseCopyWithImpl<_AuthResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthResponse&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accessToken,tokenType,expiresIn,role);
}

@override
String toString() {
    return 'AuthResponse(accessToken: $accessToken, tokenType: $tokenType, expiresIn: $expiresIn, role: $role)';
}


}

/// @nodoc
abstract mixin class _$AuthResponseCopyWith<$Res> implements $AuthResponseCopyWith<$Res> {
  factory _$AuthResponseCopyWith(_AuthResponse value, $Res Function(_AuthResponse) _then) = __$AuthResponseCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String tokenType, int expiresIn, String? role
});




}
/// @nodoc
class __$AuthResponseCopyWithImpl<$Res>
    implements _$AuthResponseCopyWith<$Res> {
  __$AuthResponseCopyWithImpl(this._self, this._then);

  final _AuthResponse _self;
  final $Res Function(_AuthResponse) _then;

/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? tokenType = null,Object? expiresIn = null,Object? role = freezed,}) {
  return _then(_AuthResponse(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,tokenType: null == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
