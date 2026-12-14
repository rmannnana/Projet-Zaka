// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'organization.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Organization {

@JsonKey(includeToJson: false) String get id; OrgType get type; String get name; String get description; String? get logoUrl; OrgContact get contact; Verification get verification; String? get subscriptionId; String? get createdBy;@TimestampConverter() DateTime? get deletedAt;@TimestampConverter() DateTime? get createdAt;@TimestampConverter() DateTime? get updatedAt;
/// Create a copy of Organization
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrganizationCopyWith<Organization> get copyWith => _$OrganizationCopyWithImpl<Organization>(this as Organization, _$identity);

  /// Serializes this Organization to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Organization&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.verification, verification) || other.verification == verification)&&(identical(other.subscriptionId, subscriptionId) || other.subscriptionId == subscriptionId)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,name,description,logoUrl,contact,verification,subscriptionId,createdBy,deletedAt,createdAt,updatedAt);

@override
String toString() {
  return 'Organization(id: $id, type: $type, name: $name, description: $description, logoUrl: $logoUrl, contact: $contact, verification: $verification, subscriptionId: $subscriptionId, createdBy: $createdBy, deletedAt: $deletedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $OrganizationCopyWith<$Res>  {
  factory $OrganizationCopyWith(Organization value, $Res Function(Organization) _then) = _$OrganizationCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, OrgType type, String name, String description, String? logoUrl, OrgContact contact, Verification verification, String? subscriptionId, String? createdBy,@TimestampConverter() DateTime? deletedAt,@TimestampConverter() DateTime? createdAt,@TimestampConverter() DateTime? updatedAt
});


$OrgContactCopyWith<$Res> get contact;$VerificationCopyWith<$Res> get verification;

}
/// @nodoc
class _$OrganizationCopyWithImpl<$Res>
    implements $OrganizationCopyWith<$Res> {
  _$OrganizationCopyWithImpl(this._self, this._then);

  final Organization _self;
  final $Res Function(Organization) _then;

/// Create a copy of Organization
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? name = null,Object? description = null,Object? logoUrl = freezed,Object? contact = null,Object? verification = null,Object? subscriptionId = freezed,Object? createdBy = freezed,Object? deletedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OrgType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as OrgContact,verification: null == verification ? _self.verification : verification // ignore: cast_nullable_to_non_nullable
as Verification,subscriptionId: freezed == subscriptionId ? _self.subscriptionId : subscriptionId // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Organization
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrgContactCopyWith<$Res> get contact {
  
  return $OrgContactCopyWith<$Res>(_self.contact, (value) {
    return _then(_self.copyWith(contact: value));
  });
}/// Create a copy of Organization
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationCopyWith<$Res> get verification {
  
  return $VerificationCopyWith<$Res>(_self.verification, (value) {
    return _then(_self.copyWith(verification: value));
  });
}
}


/// Adds pattern-matching-related methods to [Organization].
extension OrganizationPatterns on Organization {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Organization value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Organization() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Organization value)  $default,){
final _that = this;
switch (_that) {
case _Organization():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Organization value)?  $default,){
final _that = this;
switch (_that) {
case _Organization() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  OrgType type,  String name,  String description,  String? logoUrl,  OrgContact contact,  Verification verification,  String? subscriptionId,  String? createdBy, @TimestampConverter()  DateTime? deletedAt, @TimestampConverter()  DateTime? createdAt, @TimestampConverter()  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Organization() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.description,_that.logoUrl,_that.contact,_that.verification,_that.subscriptionId,_that.createdBy,_that.deletedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  OrgType type,  String name,  String description,  String? logoUrl,  OrgContact contact,  Verification verification,  String? subscriptionId,  String? createdBy, @TimestampConverter()  DateTime? deletedAt, @TimestampConverter()  DateTime? createdAt, @TimestampConverter()  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Organization():
return $default(_that.id,_that.type,_that.name,_that.description,_that.logoUrl,_that.contact,_that.verification,_that.subscriptionId,_that.createdBy,_that.deletedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  OrgType type,  String name,  String description,  String? logoUrl,  OrgContact contact,  Verification verification,  String? subscriptionId,  String? createdBy, @TimestampConverter()  DateTime? deletedAt, @TimestampConverter()  DateTime? createdAt, @TimestampConverter()  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Organization() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.description,_that.logoUrl,_that.contact,_that.verification,_that.subscriptionId,_that.createdBy,_that.deletedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Organization extends Organization {
  const _Organization({@JsonKey(includeToJson: false) this.id = '', required this.type, required this.name, this.description = '', this.logoUrl, required this.contact, this.verification = const Verification(), this.subscriptionId, this.createdBy, @TimestampConverter() this.deletedAt, @TimestampConverter() this.createdAt, @TimestampConverter() this.updatedAt}): super._();
  factory _Organization.fromJson(Map<String, dynamic> json) => _$OrganizationFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  OrgType type;
@override final  String name;
@override@JsonKey() final  String description;
@override final  String? logoUrl;
@override final  OrgContact contact;
@override@JsonKey() final  Verification verification;
@override final  String? subscriptionId;
@override final  String? createdBy;
@override@TimestampConverter() final  DateTime? deletedAt;
@override@TimestampConverter() final  DateTime? createdAt;
@override@TimestampConverter() final  DateTime? updatedAt;

/// Create a copy of Organization
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrganizationCopyWith<_Organization> get copyWith => __$OrganizationCopyWithImpl<_Organization>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrganizationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Organization&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.verification, verification) || other.verification == verification)&&(identical(other.subscriptionId, subscriptionId) || other.subscriptionId == subscriptionId)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,name,description,logoUrl,contact,verification,subscriptionId,createdBy,deletedAt,createdAt,updatedAt);

@override
String toString() {
  return 'Organization(id: $id, type: $type, name: $name, description: $description, logoUrl: $logoUrl, contact: $contact, verification: $verification, subscriptionId: $subscriptionId, createdBy: $createdBy, deletedAt: $deletedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$OrganizationCopyWith<$Res> implements $OrganizationCopyWith<$Res> {
  factory _$OrganizationCopyWith(_Organization value, $Res Function(_Organization) _then) = __$OrganizationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, OrgType type, String name, String description, String? logoUrl, OrgContact contact, Verification verification, String? subscriptionId, String? createdBy,@TimestampConverter() DateTime? deletedAt,@TimestampConverter() DateTime? createdAt,@TimestampConverter() DateTime? updatedAt
});


@override $OrgContactCopyWith<$Res> get contact;@override $VerificationCopyWith<$Res> get verification;

}
/// @nodoc
class __$OrganizationCopyWithImpl<$Res>
    implements _$OrganizationCopyWith<$Res> {
  __$OrganizationCopyWithImpl(this._self, this._then);

  final _Organization _self;
  final $Res Function(_Organization) _then;

/// Create a copy of Organization
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? name = null,Object? description = null,Object? logoUrl = freezed,Object? contact = null,Object? verification = null,Object? subscriptionId = freezed,Object? createdBy = freezed,Object? deletedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_Organization(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OrgType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as OrgContact,verification: null == verification ? _self.verification : verification // ignore: cast_nullable_to_non_nullable
as Verification,subscriptionId: freezed == subscriptionId ? _self.subscriptionId : subscriptionId // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Organization
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrgContactCopyWith<$Res> get contact {
  
  return $OrgContactCopyWith<$Res>(_self.contact, (value) {
    return _then(_self.copyWith(contact: value));
  });
}/// Create a copy of Organization
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationCopyWith<$Res> get verification {
  
  return $VerificationCopyWith<$Res>(_self.verification, (value) {
    return _then(_self.copyWith(verification: value));
  });
}
}


/// @nodoc
mixin _$OrgContact {

// Valeurs par défaut : un espace particulier anonymisé n'a plus de ville.
 String get city; String get country;
/// Create a copy of OrgContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgContactCopyWith<OrgContact> get copyWith => _$OrgContactCopyWithImpl<OrgContact>(this as OrgContact, _$identity);

  /// Serializes this OrgContact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgContact&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,country);

@override
String toString() {
  return 'OrgContact(city: $city, country: $country)';
}


}

/// @nodoc
abstract mixin class $OrgContactCopyWith<$Res>  {
  factory $OrgContactCopyWith(OrgContact value, $Res Function(OrgContact) _then) = _$OrgContactCopyWithImpl;
@useResult
$Res call({
 String city, String country
});




}
/// @nodoc
class _$OrgContactCopyWithImpl<$Res>
    implements $OrgContactCopyWith<$Res> {
  _$OrgContactCopyWithImpl(this._self, this._then);

  final OrgContact _self;
  final $Res Function(OrgContact) _then;

/// Create a copy of OrgContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? city = null,Object? country = null,}) {
  return _then(_self.copyWith(
city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrgContact].
extension OrgContactPatterns on OrgContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgContact value)  $default,){
final _that = this;
switch (_that) {
case _OrgContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgContact value)?  $default,){
final _that = this;
switch (_that) {
case _OrgContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String city,  String country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgContact() when $default != null:
return $default(_that.city,_that.country);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String city,  String country)  $default,) {final _that = this;
switch (_that) {
case _OrgContact():
return $default(_that.city,_that.country);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String city,  String country)?  $default,) {final _that = this;
switch (_that) {
case _OrgContact() when $default != null:
return $default(_that.city,_that.country);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrgContact implements OrgContact {
  const _OrgContact({this.city = '', this.country = 'BF'});
  factory _OrgContact.fromJson(Map<String, dynamic> json) => _$OrgContactFromJson(json);

// Valeurs par défaut : un espace particulier anonymisé n'a plus de ville.
@override@JsonKey() final  String city;
@override@JsonKey() final  String country;

/// Create a copy of OrgContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgContactCopyWith<_OrgContact> get copyWith => __$OrgContactCopyWithImpl<_OrgContact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrgContactToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgContact&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,country);

@override
String toString() {
  return 'OrgContact(city: $city, country: $country)';
}


}

/// @nodoc
abstract mixin class _$OrgContactCopyWith<$Res> implements $OrgContactCopyWith<$Res> {
  factory _$OrgContactCopyWith(_OrgContact value, $Res Function(_OrgContact) _then) = __$OrgContactCopyWithImpl;
@override @useResult
$Res call({
 String city, String country
});




}
/// @nodoc
class __$OrgContactCopyWithImpl<$Res>
    implements _$OrgContactCopyWith<$Res> {
  __$OrgContactCopyWithImpl(this._self, this._then);

  final _OrgContact _self;
  final $Res Function(_OrgContact) _then;

/// Create a copy of OrgContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? city = null,Object? country = null,}) {
  return _then(_OrgContact(
city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OrgDetails {

 OrgPrivateContact get contact; OrgLegal get legal;@JsonKey(name: 'verification') OrgReview get review;
/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgDetailsCopyWith<OrgDetails> get copyWith => _$OrgDetailsCopyWithImpl<OrgDetails>(this as OrgDetails, _$identity);

  /// Serializes this OrgDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgDetails&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.legal, legal) || other.legal == legal)&&(identical(other.review, review) || other.review == review));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contact,legal,review);

@override
String toString() {
  return 'OrgDetails(contact: $contact, legal: $legal, review: $review)';
}


}

/// @nodoc
abstract mixin class $OrgDetailsCopyWith<$Res>  {
  factory $OrgDetailsCopyWith(OrgDetails value, $Res Function(OrgDetails) _then) = _$OrgDetailsCopyWithImpl;
@useResult
$Res call({
 OrgPrivateContact contact, OrgLegal legal,@JsonKey(name: 'verification') OrgReview review
});


$OrgPrivateContactCopyWith<$Res> get contact;$OrgLegalCopyWith<$Res> get legal;$OrgReviewCopyWith<$Res> get review;

}
/// @nodoc
class _$OrgDetailsCopyWithImpl<$Res>
    implements $OrgDetailsCopyWith<$Res> {
  _$OrgDetailsCopyWithImpl(this._self, this._then);

  final OrgDetails _self;
  final $Res Function(OrgDetails) _then;

/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contact = null,Object? legal = null,Object? review = null,}) {
  return _then(_self.copyWith(
contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as OrgPrivateContact,legal: null == legal ? _self.legal : legal // ignore: cast_nullable_to_non_nullable
as OrgLegal,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as OrgReview,
  ));
}
/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrgPrivateContactCopyWith<$Res> get contact {
  
  return $OrgPrivateContactCopyWith<$Res>(_self.contact, (value) {
    return _then(_self.copyWith(contact: value));
  });
}/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrgLegalCopyWith<$Res> get legal {
  
  return $OrgLegalCopyWith<$Res>(_self.legal, (value) {
    return _then(_self.copyWith(legal: value));
  });
}/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrgReviewCopyWith<$Res> get review {
  
  return $OrgReviewCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrgDetails].
extension OrgDetailsPatterns on OrgDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgDetails value)  $default,){
final _that = this;
switch (_that) {
case _OrgDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgDetails value)?  $default,){
final _that = this;
switch (_that) {
case _OrgDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrgPrivateContact contact,  OrgLegal legal, @JsonKey(name: 'verification')  OrgReview review)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgDetails() when $default != null:
return $default(_that.contact,_that.legal,_that.review);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrgPrivateContact contact,  OrgLegal legal, @JsonKey(name: 'verification')  OrgReview review)  $default,) {final _that = this;
switch (_that) {
case _OrgDetails():
return $default(_that.contact,_that.legal,_that.review);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrgPrivateContact contact,  OrgLegal legal, @JsonKey(name: 'verification')  OrgReview review)?  $default,) {final _that = this;
switch (_that) {
case _OrgDetails() when $default != null:
return $default(_that.contact,_that.legal,_that.review);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrgDetails implements OrgDetails {
  const _OrgDetails({this.contact = const OrgPrivateContact(), this.legal = const OrgLegal(), @JsonKey(name: 'verification') this.review = const OrgReview()});
  factory _OrgDetails.fromJson(Map<String, dynamic> json) => _$OrgDetailsFromJson(json);

@override@JsonKey() final  OrgPrivateContact contact;
@override@JsonKey() final  OrgLegal legal;
@override@JsonKey(name: 'verification') final  OrgReview review;

/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgDetailsCopyWith<_OrgDetails> get copyWith => __$OrgDetailsCopyWithImpl<_OrgDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrgDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgDetails&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.legal, legal) || other.legal == legal)&&(identical(other.review, review) || other.review == review));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contact,legal,review);

@override
String toString() {
  return 'OrgDetails(contact: $contact, legal: $legal, review: $review)';
}


}

/// @nodoc
abstract mixin class _$OrgDetailsCopyWith<$Res> implements $OrgDetailsCopyWith<$Res> {
  factory _$OrgDetailsCopyWith(_OrgDetails value, $Res Function(_OrgDetails) _then) = __$OrgDetailsCopyWithImpl;
@override @useResult
$Res call({
 OrgPrivateContact contact, OrgLegal legal,@JsonKey(name: 'verification') OrgReview review
});


@override $OrgPrivateContactCopyWith<$Res> get contact;@override $OrgLegalCopyWith<$Res> get legal;@override $OrgReviewCopyWith<$Res> get review;

}
/// @nodoc
class __$OrgDetailsCopyWithImpl<$Res>
    implements _$OrgDetailsCopyWith<$Res> {
  __$OrgDetailsCopyWithImpl(this._self, this._then);

  final _OrgDetails _self;
  final $Res Function(_OrgDetails) _then;

/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contact = null,Object? legal = null,Object? review = null,}) {
  return _then(_OrgDetails(
contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as OrgPrivateContact,legal: null == legal ? _self.legal : legal // ignore: cast_nullable_to_non_nullable
as OrgLegal,review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as OrgReview,
  ));
}

/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrgPrivateContactCopyWith<$Res> get contact {
  
  return $OrgPrivateContactCopyWith<$Res>(_self.contact, (value) {
    return _then(_self.copyWith(contact: value));
  });
}/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrgLegalCopyWith<$Res> get legal {
  
  return $OrgLegalCopyWith<$Res>(_self.legal, (value) {
    return _then(_self.copyWith(legal: value));
  });
}/// Create a copy of OrgDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrgReviewCopyWith<$Res> get review {
  
  return $OrgReviewCopyWith<$Res>(_self.review, (value) {
    return _then(_self.copyWith(review: value));
  });
}
}


/// @nodoc
mixin _$OrgPrivateContact {

 String get phone; String? get email; String? get address;
/// Create a copy of OrgPrivateContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgPrivateContactCopyWith<OrgPrivateContact> get copyWith => _$OrgPrivateContactCopyWithImpl<OrgPrivateContact>(this as OrgPrivateContact, _$identity);

  /// Serializes this OrgPrivateContact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgPrivateContact&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phone,email,address);

@override
String toString() {
  return 'OrgPrivateContact(phone: $phone, email: $email, address: $address)';
}


}

/// @nodoc
abstract mixin class $OrgPrivateContactCopyWith<$Res>  {
  factory $OrgPrivateContactCopyWith(OrgPrivateContact value, $Res Function(OrgPrivateContact) _then) = _$OrgPrivateContactCopyWithImpl;
@useResult
$Res call({
 String phone, String? email, String? address
});




}
/// @nodoc
class _$OrgPrivateContactCopyWithImpl<$Res>
    implements $OrgPrivateContactCopyWith<$Res> {
  _$OrgPrivateContactCopyWithImpl(this._self, this._then);

  final OrgPrivateContact _self;
  final $Res Function(OrgPrivateContact) _then;

/// Create a copy of OrgPrivateContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,Object? email = freezed,Object? address = freezed,}) {
  return _then(_self.copyWith(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrgPrivateContact].
extension OrgPrivateContactPatterns on OrgPrivateContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgPrivateContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgPrivateContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgPrivateContact value)  $default,){
final _that = this;
switch (_that) {
case _OrgPrivateContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgPrivateContact value)?  $default,){
final _that = this;
switch (_that) {
case _OrgPrivateContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phone,  String? email,  String? address)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgPrivateContact() when $default != null:
return $default(_that.phone,_that.email,_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phone,  String? email,  String? address)  $default,) {final _that = this;
switch (_that) {
case _OrgPrivateContact():
return $default(_that.phone,_that.email,_that.address);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phone,  String? email,  String? address)?  $default,) {final _that = this;
switch (_that) {
case _OrgPrivateContact() when $default != null:
return $default(_that.phone,_that.email,_that.address);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrgPrivateContact implements OrgPrivateContact {
  const _OrgPrivateContact({this.phone = '', this.email, this.address});
  factory _OrgPrivateContact.fromJson(Map<String, dynamic> json) => _$OrgPrivateContactFromJson(json);

@override@JsonKey() final  String phone;
@override final  String? email;
@override final  String? address;

/// Create a copy of OrgPrivateContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgPrivateContactCopyWith<_OrgPrivateContact> get copyWith => __$OrgPrivateContactCopyWithImpl<_OrgPrivateContact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrgPrivateContactToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgPrivateContact&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phone,email,address);

@override
String toString() {
  return 'OrgPrivateContact(phone: $phone, email: $email, address: $address)';
}


}

/// @nodoc
abstract mixin class _$OrgPrivateContactCopyWith<$Res> implements $OrgPrivateContactCopyWith<$Res> {
  factory _$OrgPrivateContactCopyWith(_OrgPrivateContact value, $Res Function(_OrgPrivateContact) _then) = __$OrgPrivateContactCopyWithImpl;
@override @useResult
$Res call({
 String phone, String? email, String? address
});




}
/// @nodoc
class __$OrgPrivateContactCopyWithImpl<$Res>
    implements _$OrgPrivateContactCopyWith<$Res> {
  __$OrgPrivateContactCopyWithImpl(this._self, this._then);

  final _OrgPrivateContact _self;
  final $Res Function(_OrgPrivateContact) _then;

/// Create a copy of OrgPrivateContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? email = freezed,Object? address = freezed,}) {
  return _then(_OrgPrivateContact(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrgLegal {

 String? get ifuNumber; String? get rccmNumber; String? get representativeName;
/// Create a copy of OrgLegal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgLegalCopyWith<OrgLegal> get copyWith => _$OrgLegalCopyWithImpl<OrgLegal>(this as OrgLegal, _$identity);

  /// Serializes this OrgLegal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgLegal&&(identical(other.ifuNumber, ifuNumber) || other.ifuNumber == ifuNumber)&&(identical(other.rccmNumber, rccmNumber) || other.rccmNumber == rccmNumber)&&(identical(other.representativeName, representativeName) || other.representativeName == representativeName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ifuNumber,rccmNumber,representativeName);

@override
String toString() {
  return 'OrgLegal(ifuNumber: $ifuNumber, rccmNumber: $rccmNumber, representativeName: $representativeName)';
}


}

/// @nodoc
abstract mixin class $OrgLegalCopyWith<$Res>  {
  factory $OrgLegalCopyWith(OrgLegal value, $Res Function(OrgLegal) _then) = _$OrgLegalCopyWithImpl;
@useResult
$Res call({
 String? ifuNumber, String? rccmNumber, String? representativeName
});




}
/// @nodoc
class _$OrgLegalCopyWithImpl<$Res>
    implements $OrgLegalCopyWith<$Res> {
  _$OrgLegalCopyWithImpl(this._self, this._then);

  final OrgLegal _self;
  final $Res Function(OrgLegal) _then;

/// Create a copy of OrgLegal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ifuNumber = freezed,Object? rccmNumber = freezed,Object? representativeName = freezed,}) {
  return _then(_self.copyWith(
ifuNumber: freezed == ifuNumber ? _self.ifuNumber : ifuNumber // ignore: cast_nullable_to_non_nullable
as String?,rccmNumber: freezed == rccmNumber ? _self.rccmNumber : rccmNumber // ignore: cast_nullable_to_non_nullable
as String?,representativeName: freezed == representativeName ? _self.representativeName : representativeName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrgLegal].
extension OrgLegalPatterns on OrgLegal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgLegal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgLegal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgLegal value)  $default,){
final _that = this;
switch (_that) {
case _OrgLegal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgLegal value)?  $default,){
final _that = this;
switch (_that) {
case _OrgLegal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? ifuNumber,  String? rccmNumber,  String? representativeName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgLegal() when $default != null:
return $default(_that.ifuNumber,_that.rccmNumber,_that.representativeName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? ifuNumber,  String? rccmNumber,  String? representativeName)  $default,) {final _that = this;
switch (_that) {
case _OrgLegal():
return $default(_that.ifuNumber,_that.rccmNumber,_that.representativeName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? ifuNumber,  String? rccmNumber,  String? representativeName)?  $default,) {final _that = this;
switch (_that) {
case _OrgLegal() when $default != null:
return $default(_that.ifuNumber,_that.rccmNumber,_that.representativeName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrgLegal implements OrgLegal {
  const _OrgLegal({this.ifuNumber, this.rccmNumber, this.representativeName});
  factory _OrgLegal.fromJson(Map<String, dynamic> json) => _$OrgLegalFromJson(json);

@override final  String? ifuNumber;
@override final  String? rccmNumber;
@override final  String? representativeName;

/// Create a copy of OrgLegal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgLegalCopyWith<_OrgLegal> get copyWith => __$OrgLegalCopyWithImpl<_OrgLegal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrgLegalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgLegal&&(identical(other.ifuNumber, ifuNumber) || other.ifuNumber == ifuNumber)&&(identical(other.rccmNumber, rccmNumber) || other.rccmNumber == rccmNumber)&&(identical(other.representativeName, representativeName) || other.representativeName == representativeName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ifuNumber,rccmNumber,representativeName);

@override
String toString() {
  return 'OrgLegal(ifuNumber: $ifuNumber, rccmNumber: $rccmNumber, representativeName: $representativeName)';
}


}

/// @nodoc
abstract mixin class _$OrgLegalCopyWith<$Res> implements $OrgLegalCopyWith<$Res> {
  factory _$OrgLegalCopyWith(_OrgLegal value, $Res Function(_OrgLegal) _then) = __$OrgLegalCopyWithImpl;
@override @useResult
$Res call({
 String? ifuNumber, String? rccmNumber, String? representativeName
});




}
/// @nodoc
class __$OrgLegalCopyWithImpl<$Res>
    implements _$OrgLegalCopyWith<$Res> {
  __$OrgLegalCopyWithImpl(this._self, this._then);

  final _OrgLegal _self;
  final $Res Function(_OrgLegal) _then;

/// Create a copy of OrgLegal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ifuNumber = freezed,Object? rccmNumber = freezed,Object? representativeName = freezed,}) {
  return _then(_OrgLegal(
ifuNumber: freezed == ifuNumber ? _self.ifuNumber : ifuNumber // ignore: cast_nullable_to_non_nullable
as String?,rccmNumber: freezed == rccmNumber ? _self.rccmNumber : rccmNumber // ignore: cast_nullable_to_non_nullable
as String?,representativeName: freezed == representativeName ? _self.representativeName : representativeName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$VerificationDocuments {

 String? get ifu; String? get rccm; String? get proofOfAddress;
/// Create a copy of VerificationDocuments
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerificationDocumentsCopyWith<VerificationDocuments> get copyWith => _$VerificationDocumentsCopyWithImpl<VerificationDocuments>(this as VerificationDocuments, _$identity);

  /// Serializes this VerificationDocuments to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationDocuments&&(identical(other.ifu, ifu) || other.ifu == ifu)&&(identical(other.rccm, rccm) || other.rccm == rccm)&&(identical(other.proofOfAddress, proofOfAddress) || other.proofOfAddress == proofOfAddress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ifu,rccm,proofOfAddress);

@override
String toString() {
  return 'VerificationDocuments(ifu: $ifu, rccm: $rccm, proofOfAddress: $proofOfAddress)';
}


}

/// @nodoc
abstract mixin class $VerificationDocumentsCopyWith<$Res>  {
  factory $VerificationDocumentsCopyWith(VerificationDocuments value, $Res Function(VerificationDocuments) _then) = _$VerificationDocumentsCopyWithImpl;
@useResult
$Res call({
 String? ifu, String? rccm, String? proofOfAddress
});




}
/// @nodoc
class _$VerificationDocumentsCopyWithImpl<$Res>
    implements $VerificationDocumentsCopyWith<$Res> {
  _$VerificationDocumentsCopyWithImpl(this._self, this._then);

  final VerificationDocuments _self;
  final $Res Function(VerificationDocuments) _then;

/// Create a copy of VerificationDocuments
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ifu = freezed,Object? rccm = freezed,Object? proofOfAddress = freezed,}) {
  return _then(_self.copyWith(
ifu: freezed == ifu ? _self.ifu : ifu // ignore: cast_nullable_to_non_nullable
as String?,rccm: freezed == rccm ? _self.rccm : rccm // ignore: cast_nullable_to_non_nullable
as String?,proofOfAddress: freezed == proofOfAddress ? _self.proofOfAddress : proofOfAddress // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VerificationDocuments].
extension VerificationDocumentsPatterns on VerificationDocuments {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerificationDocuments value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerificationDocuments() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerificationDocuments value)  $default,){
final _that = this;
switch (_that) {
case _VerificationDocuments():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerificationDocuments value)?  $default,){
final _that = this;
switch (_that) {
case _VerificationDocuments() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? ifu,  String? rccm,  String? proofOfAddress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerificationDocuments() when $default != null:
return $default(_that.ifu,_that.rccm,_that.proofOfAddress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? ifu,  String? rccm,  String? proofOfAddress)  $default,) {final _that = this;
switch (_that) {
case _VerificationDocuments():
return $default(_that.ifu,_that.rccm,_that.proofOfAddress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? ifu,  String? rccm,  String? proofOfAddress)?  $default,) {final _that = this;
switch (_that) {
case _VerificationDocuments() when $default != null:
return $default(_that.ifu,_that.rccm,_that.proofOfAddress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerificationDocuments implements VerificationDocuments {
  const _VerificationDocuments({this.ifu, this.rccm, this.proofOfAddress});
  factory _VerificationDocuments.fromJson(Map<String, dynamic> json) => _$VerificationDocumentsFromJson(json);

@override final  String? ifu;
@override final  String? rccm;
@override final  String? proofOfAddress;

/// Create a copy of VerificationDocuments
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerificationDocumentsCopyWith<_VerificationDocuments> get copyWith => __$VerificationDocumentsCopyWithImpl<_VerificationDocuments>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerificationDocumentsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerificationDocuments&&(identical(other.ifu, ifu) || other.ifu == ifu)&&(identical(other.rccm, rccm) || other.rccm == rccm)&&(identical(other.proofOfAddress, proofOfAddress) || other.proofOfAddress == proofOfAddress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ifu,rccm,proofOfAddress);

@override
String toString() {
  return 'VerificationDocuments(ifu: $ifu, rccm: $rccm, proofOfAddress: $proofOfAddress)';
}


}

/// @nodoc
abstract mixin class _$VerificationDocumentsCopyWith<$Res> implements $VerificationDocumentsCopyWith<$Res> {
  factory _$VerificationDocumentsCopyWith(_VerificationDocuments value, $Res Function(_VerificationDocuments) _then) = __$VerificationDocumentsCopyWithImpl;
@override @useResult
$Res call({
 String? ifu, String? rccm, String? proofOfAddress
});




}
/// @nodoc
class __$VerificationDocumentsCopyWithImpl<$Res>
    implements _$VerificationDocumentsCopyWith<$Res> {
  __$VerificationDocumentsCopyWithImpl(this._self, this._then);

  final _VerificationDocuments _self;
  final $Res Function(_VerificationDocuments) _then;

/// Create a copy of VerificationDocuments
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ifu = freezed,Object? rccm = freezed,Object? proofOfAddress = freezed,}) {
  return _then(_VerificationDocuments(
ifu: freezed == ifu ? _self.ifu : ifu // ignore: cast_nullable_to_non_nullable
as String?,rccm: freezed == rccm ? _self.rccm : rccm // ignore: cast_nullable_to_non_nullable
as String?,proofOfAddress: freezed == proofOfAddress ? _self.proofOfAddress : proofOfAddress // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Verification {

 VerificationStatus get status;@TimestampConverter() DateTime? get submittedAt;
/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerificationCopyWith<Verification> get copyWith => _$VerificationCopyWithImpl<Verification>(this as Verification, _$identity);

  /// Serializes this Verification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Verification&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,submittedAt);

@override
String toString() {
  return 'Verification(status: $status, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class $VerificationCopyWith<$Res>  {
  factory $VerificationCopyWith(Verification value, $Res Function(Verification) _then) = _$VerificationCopyWithImpl;
@useResult
$Res call({
 VerificationStatus status,@TimestampConverter() DateTime? submittedAt
});




}
/// @nodoc
class _$VerificationCopyWithImpl<$Res>
    implements $VerificationCopyWith<$Res> {
  _$VerificationCopyWithImpl(this._self, this._then);

  final Verification _self;
  final $Res Function(Verification) _then;

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? submittedAt = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VerificationStatus,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Verification].
extension VerificationPatterns on Verification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Verification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Verification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Verification value)  $default,){
final _that = this;
switch (_that) {
case _Verification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Verification value)?  $default,){
final _that = this;
switch (_that) {
case _Verification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VerificationStatus status, @TimestampConverter()  DateTime? submittedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Verification() when $default != null:
return $default(_that.status,_that.submittedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VerificationStatus status, @TimestampConverter()  DateTime? submittedAt)  $default,) {final _that = this;
switch (_that) {
case _Verification():
return $default(_that.status,_that.submittedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VerificationStatus status, @TimestampConverter()  DateTime? submittedAt)?  $default,) {final _that = this;
switch (_that) {
case _Verification() when $default != null:
return $default(_that.status,_that.submittedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Verification implements Verification {
  const _Verification({this.status = VerificationStatus.draft, @TimestampConverter() this.submittedAt});
  factory _Verification.fromJson(Map<String, dynamic> json) => _$VerificationFromJson(json);

@override@JsonKey() final  VerificationStatus status;
@override@TimestampConverter() final  DateTime? submittedAt;

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerificationCopyWith<_Verification> get copyWith => __$VerificationCopyWithImpl<_Verification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Verification&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,submittedAt);

@override
String toString() {
  return 'Verification(status: $status, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class _$VerificationCopyWith<$Res> implements $VerificationCopyWith<$Res> {
  factory _$VerificationCopyWith(_Verification value, $Res Function(_Verification) _then) = __$VerificationCopyWithImpl;
@override @useResult
$Res call({
 VerificationStatus status,@TimestampConverter() DateTime? submittedAt
});




}
/// @nodoc
class __$VerificationCopyWithImpl<$Res>
    implements _$VerificationCopyWith<$Res> {
  __$VerificationCopyWithImpl(this._self, this._then);

  final _Verification _self;
  final $Res Function(_Verification) _then;

/// Create a copy of Verification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? submittedAt = freezed,}) {
  return _then(_Verification(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VerificationStatus,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$OrgReview {

 VerificationDocuments get documents; String? get reviewedBy;@TimestampConverter() DateTime? get reviewedAt; String? get note;
/// Create a copy of OrgReview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgReviewCopyWith<OrgReview> get copyWith => _$OrgReviewCopyWithImpl<OrgReview>(this as OrgReview, _$identity);

  /// Serializes this OrgReview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgReview&&(identical(other.documents, documents) || other.documents == documents)&&(identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documents,reviewedBy,reviewedAt,note);

@override
String toString() {
  return 'OrgReview(documents: $documents, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt, note: $note)';
}


}

/// @nodoc
abstract mixin class $OrgReviewCopyWith<$Res>  {
  factory $OrgReviewCopyWith(OrgReview value, $Res Function(OrgReview) _then) = _$OrgReviewCopyWithImpl;
@useResult
$Res call({
 VerificationDocuments documents, String? reviewedBy,@TimestampConverter() DateTime? reviewedAt, String? note
});


$VerificationDocumentsCopyWith<$Res> get documents;

}
/// @nodoc
class _$OrgReviewCopyWithImpl<$Res>
    implements $OrgReviewCopyWith<$Res> {
  _$OrgReviewCopyWithImpl(this._self, this._then);

  final OrgReview _self;
  final $Res Function(OrgReview) _then;

/// Create a copy of OrgReview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documents = null,Object? reviewedBy = freezed,Object? reviewedAt = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as VerificationDocuments,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OrgReview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationDocumentsCopyWith<$Res> get documents {
  
  return $VerificationDocumentsCopyWith<$Res>(_self.documents, (value) {
    return _then(_self.copyWith(documents: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrgReview].
extension OrgReviewPatterns on OrgReview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgReview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgReview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgReview value)  $default,){
final _that = this;
switch (_that) {
case _OrgReview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgReview value)?  $default,){
final _that = this;
switch (_that) {
case _OrgReview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VerificationDocuments documents,  String? reviewedBy, @TimestampConverter()  DateTime? reviewedAt,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgReview() when $default != null:
return $default(_that.documents,_that.reviewedBy,_that.reviewedAt,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VerificationDocuments documents,  String? reviewedBy, @TimestampConverter()  DateTime? reviewedAt,  String? note)  $default,) {final _that = this;
switch (_that) {
case _OrgReview():
return $default(_that.documents,_that.reviewedBy,_that.reviewedAt,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VerificationDocuments documents,  String? reviewedBy, @TimestampConverter()  DateTime? reviewedAt,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _OrgReview() when $default != null:
return $default(_that.documents,_that.reviewedBy,_that.reviewedAt,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrgReview implements OrgReview {
  const _OrgReview({this.documents = const VerificationDocuments(), this.reviewedBy, @TimestampConverter() this.reviewedAt, this.note});
  factory _OrgReview.fromJson(Map<String, dynamic> json) => _$OrgReviewFromJson(json);

@override@JsonKey() final  VerificationDocuments documents;
@override final  String? reviewedBy;
@override@TimestampConverter() final  DateTime? reviewedAt;
@override final  String? note;

/// Create a copy of OrgReview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgReviewCopyWith<_OrgReview> get copyWith => __$OrgReviewCopyWithImpl<_OrgReview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrgReviewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgReview&&(identical(other.documents, documents) || other.documents == documents)&&(identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documents,reviewedBy,reviewedAt,note);

@override
String toString() {
  return 'OrgReview(documents: $documents, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt, note: $note)';
}


}

/// @nodoc
abstract mixin class _$OrgReviewCopyWith<$Res> implements $OrgReviewCopyWith<$Res> {
  factory _$OrgReviewCopyWith(_OrgReview value, $Res Function(_OrgReview) _then) = __$OrgReviewCopyWithImpl;
@override @useResult
$Res call({
 VerificationDocuments documents, String? reviewedBy,@TimestampConverter() DateTime? reviewedAt, String? note
});


@override $VerificationDocumentsCopyWith<$Res> get documents;

}
/// @nodoc
class __$OrgReviewCopyWithImpl<$Res>
    implements _$OrgReviewCopyWith<$Res> {
  __$OrgReviewCopyWithImpl(this._self, this._then);

  final _OrgReview _self;
  final $Res Function(_OrgReview) _then;

/// Create a copy of OrgReview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documents = null,Object? reviewedBy = freezed,Object? reviewedAt = freezed,Object? note = freezed,}) {
  return _then(_OrgReview(
documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as VerificationDocuments,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OrgReview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationDocumentsCopyWith<$Res> get documents {
  
  return $VerificationDocumentsCopyWith<$Res>(_self.documents, (value) {
    return _then(_self.copyWith(documents: value));
  });
}
}


/// @nodoc
mixin _$OrgMember {

@JsonKey(includeToJson: false) String get id; OrgRole get role; String? get displayName; String? get email;@TimestampConverter() DateTime? get addedAt;
/// Create a copy of OrgMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgMemberCopyWith<OrgMember> get copyWith => _$OrgMemberCopyWithImpl<OrgMember>(this as OrgMember, _$identity);

  /// Serializes this OrgMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgMember&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.email, email) || other.email == email)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,role,displayName,email,addedAt);

@override
String toString() {
  return 'OrgMember(id: $id, role: $role, displayName: $displayName, email: $email, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class $OrgMemberCopyWith<$Res>  {
  factory $OrgMemberCopyWith(OrgMember value, $Res Function(OrgMember) _then) = _$OrgMemberCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, OrgRole role, String? displayName, String? email,@TimestampConverter() DateTime? addedAt
});




}
/// @nodoc
class _$OrgMemberCopyWithImpl<$Res>
    implements $OrgMemberCopyWith<$Res> {
  _$OrgMemberCopyWithImpl(this._self, this._then);

  final OrgMember _self;
  final $Res Function(OrgMember) _then;

/// Create a copy of OrgMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? role = null,Object? displayName = freezed,Object? email = freezed,Object? addedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as OrgRole,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrgMember].
extension OrgMemberPatterns on OrgMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgMember value)  $default,){
final _that = this;
switch (_that) {
case _OrgMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgMember value)?  $default,){
final _that = this;
switch (_that) {
case _OrgMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  OrgRole role,  String? displayName,  String? email, @TimestampConverter()  DateTime? addedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgMember() when $default != null:
return $default(_that.id,_that.role,_that.displayName,_that.email,_that.addedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  OrgRole role,  String? displayName,  String? email, @TimestampConverter()  DateTime? addedAt)  $default,) {final _that = this;
switch (_that) {
case _OrgMember():
return $default(_that.id,_that.role,_that.displayName,_that.email,_that.addedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  OrgRole role,  String? displayName,  String? email, @TimestampConverter()  DateTime? addedAt)?  $default,) {final _that = this;
switch (_that) {
case _OrgMember() when $default != null:
return $default(_that.id,_that.role,_that.displayName,_that.email,_that.addedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrgMember implements OrgMember {
  const _OrgMember({@JsonKey(includeToJson: false) this.id = '', required this.role, this.displayName, this.email, @TimestampConverter() this.addedAt});
  factory _OrgMember.fromJson(Map<String, dynamic> json) => _$OrgMemberFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  OrgRole role;
@override final  String? displayName;
@override final  String? email;
@override@TimestampConverter() final  DateTime? addedAt;

/// Create a copy of OrgMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgMemberCopyWith<_OrgMember> get copyWith => __$OrgMemberCopyWithImpl<_OrgMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrgMemberToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgMember&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.email, email) || other.email == email)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,role,displayName,email,addedAt);

@override
String toString() {
  return 'OrgMember(id: $id, role: $role, displayName: $displayName, email: $email, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class _$OrgMemberCopyWith<$Res> implements $OrgMemberCopyWith<$Res> {
  factory _$OrgMemberCopyWith(_OrgMember value, $Res Function(_OrgMember) _then) = __$OrgMemberCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, OrgRole role, String? displayName, String? email,@TimestampConverter() DateTime? addedAt
});




}
/// @nodoc
class __$OrgMemberCopyWithImpl<$Res>
    implements _$OrgMemberCopyWith<$Res> {
  __$OrgMemberCopyWithImpl(this._self, this._then);

  final _OrgMember _self;
  final $Res Function(_OrgMember) _then;

/// Create a copy of OrgMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? role = null,Object? displayName = freezed,Object? email = freezed,Object? addedAt = freezed,}) {
  return _then(_OrgMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as OrgRole,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
