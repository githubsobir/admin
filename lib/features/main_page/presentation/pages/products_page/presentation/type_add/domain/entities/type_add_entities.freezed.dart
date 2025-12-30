// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'type_add_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TypeAddEntities {

 String get id; String get image; bool get isActive; String get name; String get sortOrder;
/// Create a copy of TypeAddEntities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypeAddEntitiesCopyWith<TypeAddEntities> get copyWith => _$TypeAddEntitiesCopyWithImpl<TypeAddEntities>(this as TypeAddEntities, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TypeAddEntities&&(identical(other.id, id) || other.id == id)&&(identical(other.image, image) || other.image == image)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,id,image,isActive,name,sortOrder);

@override
String toString() {
  return 'TypeAddEntities(id: $id, image: $image, isActive: $isActive, name: $name, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $TypeAddEntitiesCopyWith<$Res>  {
  factory $TypeAddEntitiesCopyWith(TypeAddEntities value, $Res Function(TypeAddEntities) _then) = _$TypeAddEntitiesCopyWithImpl;
@useResult
$Res call({
 String id, String image, bool isActive, String name, String sortOrder
});




}
/// @nodoc
class _$TypeAddEntitiesCopyWithImpl<$Res>
    implements $TypeAddEntitiesCopyWith<$Res> {
  _$TypeAddEntitiesCopyWithImpl(this._self, this._then);

  final TypeAddEntities _self;
  final $Res Function(TypeAddEntities) _then;

/// Create a copy of TypeAddEntities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? image = null,Object? isActive = null,Object? name = null,Object? sortOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TypeAddEntities].
extension TypeAddEntitiesPatterns on TypeAddEntities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TypeAddEntities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TypeAddEntities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TypeAddEntities value)  $default,){
final _that = this;
switch (_that) {
case _TypeAddEntities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TypeAddEntities value)?  $default,){
final _that = this;
switch (_that) {
case _TypeAddEntities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String image,  bool isActive,  String name,  String sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TypeAddEntities() when $default != null:
return $default(_that.id,_that.image,_that.isActive,_that.name,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String image,  bool isActive,  String name,  String sortOrder)  $default,) {final _that = this;
switch (_that) {
case _TypeAddEntities():
return $default(_that.id,_that.image,_that.isActive,_that.name,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String image,  bool isActive,  String name,  String sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _TypeAddEntities() when $default != null:
return $default(_that.id,_that.image,_that.isActive,_that.name,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc


class _TypeAddEntities implements TypeAddEntities {
   _TypeAddEntities({required this.id, required this.image, required this.isActive, required this.name, required this.sortOrder});
  

@override final  String id;
@override final  String image;
@override final  bool isActive;
@override final  String name;
@override final  String sortOrder;

/// Create a copy of TypeAddEntities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TypeAddEntitiesCopyWith<_TypeAddEntities> get copyWith => __$TypeAddEntitiesCopyWithImpl<_TypeAddEntities>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TypeAddEntities&&(identical(other.id, id) || other.id == id)&&(identical(other.image, image) || other.image == image)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.name, name) || other.name == name)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,id,image,isActive,name,sortOrder);

@override
String toString() {
  return 'TypeAddEntities(id: $id, image: $image, isActive: $isActive, name: $name, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$TypeAddEntitiesCopyWith<$Res> implements $TypeAddEntitiesCopyWith<$Res> {
  factory _$TypeAddEntitiesCopyWith(_TypeAddEntities value, $Res Function(_TypeAddEntities) _then) = __$TypeAddEntitiesCopyWithImpl;
@override @useResult
$Res call({
 String id, String image, bool isActive, String name, String sortOrder
});




}
/// @nodoc
class __$TypeAddEntitiesCopyWithImpl<$Res>
    implements _$TypeAddEntitiesCopyWith<$Res> {
  __$TypeAddEntitiesCopyWithImpl(this._self, this._then);

  final _TypeAddEntities _self;
  final $Res Function(_TypeAddEntities) _then;

/// Create a copy of TypeAddEntities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? image = null,Object? isActive = null,Object? name = null,Object? sortOrder = null,}) {
  return _then(_TypeAddEntities(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
