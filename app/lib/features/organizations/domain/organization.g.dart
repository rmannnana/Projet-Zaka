// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'organization.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Organization _$OrganizationFromJson(Map<String, dynamic> json) =>
    _Organization(
      id: json['id'] as String? ?? '',
      type: $enumDecode(_$OrgTypeEnumMap, json['type']),
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      logoUrl: json['logoUrl'] as String?,
      contact: OrgContact.fromJson(json['contact'] as Map<String, dynamic>),
      verification: json['verification'] == null
          ? const Verification()
          : Verification.fromJson(json['verification'] as Map<String, dynamic>),
      subscriptionId: json['subscriptionId'] as String?,
      createdBy: json['createdBy'] as String?,
      deletedAt: const TimestampConverter().fromJson(json['deletedAt']),
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
      updatedAt: const TimestampConverter().fromJson(json['updatedAt']),
    );

Map<String, dynamic> _$OrganizationToJson(_Organization instance) =>
    <String, dynamic>{
      'type': _$OrgTypeEnumMap[instance.type]!,
      'name': instance.name,
      'description': instance.description,
      'logoUrl': ?instance.logoUrl,
      'contact': instance.contact.toJson(),
      'verification': instance.verification.toJson(),
      'subscriptionId': ?instance.subscriptionId,
      'createdBy': ?instance.createdBy,
      'deletedAt': ?const TimestampConverter().toJson(instance.deletedAt),
      'createdAt': ?const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': ?const TimestampConverter().toJson(instance.updatedAt),
    };

const _$OrgTypeEnumMap = {
  OrgType.hotel: 'hotel',
  OrgType.individualOwner: 'individual_owner',
  OrgType.agency: 'agency',
  OrgType.developer: 'developer',
};

_OrgContact _$OrgContactFromJson(Map<String, dynamic> json) => _OrgContact(
  city: json['city'] as String? ?? '',
  country: json['country'] as String? ?? 'BF',
);

Map<String, dynamic> _$OrgContactToJson(_OrgContact instance) =>
    <String, dynamic>{'city': instance.city, 'country': instance.country};

_OrgDetails _$OrgDetailsFromJson(Map<String, dynamic> json) => _OrgDetails(
  contact: json['contact'] == null
      ? const OrgPrivateContact()
      : OrgPrivateContact.fromJson(json['contact'] as Map<String, dynamic>),
  legal: json['legal'] == null
      ? const OrgLegal()
      : OrgLegal.fromJson(json['legal'] as Map<String, dynamic>),
  review: json['verification'] == null
      ? const OrgReview()
      : OrgReview.fromJson(json['verification'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OrgDetailsToJson(_OrgDetails instance) =>
    <String, dynamic>{
      'contact': instance.contact.toJson(),
      'legal': instance.legal.toJson(),
      'verification': instance.review.toJson(),
    };

_OrgPrivateContact _$OrgPrivateContactFromJson(Map<String, dynamic> json) =>
    _OrgPrivateContact(
      phone: json['phone'] as String? ?? '',
      email: json['email'] as String?,
      address: json['address'] as String?,
    );

Map<String, dynamic> _$OrgPrivateContactToJson(_OrgPrivateContact instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'email': ?instance.email,
      'address': ?instance.address,
    };

_OrgLegal _$OrgLegalFromJson(Map<String, dynamic> json) => _OrgLegal(
  ifuNumber: json['ifuNumber'] as String?,
  rccmNumber: json['rccmNumber'] as String?,
  representativeName: json['representativeName'] as String?,
);

Map<String, dynamic> _$OrgLegalToJson(_OrgLegal instance) => <String, dynamic>{
  'ifuNumber': ?instance.ifuNumber,
  'rccmNumber': ?instance.rccmNumber,
  'representativeName': ?instance.representativeName,
};

_VerificationDocuments _$VerificationDocumentsFromJson(
  Map<String, dynamic> json,
) => _VerificationDocuments(
  ifu: json['ifu'] as String?,
  rccm: json['rccm'] as String?,
  proofOfAddress: json['proofOfAddress'] as String?,
);

Map<String, dynamic> _$VerificationDocumentsToJson(
  _VerificationDocuments instance,
) => <String, dynamic>{
  'ifu': ?instance.ifu,
  'rccm': ?instance.rccm,
  'proofOfAddress': ?instance.proofOfAddress,
};

_Verification _$VerificationFromJson(Map<String, dynamic> json) =>
    _Verification(
      status:
          $enumDecodeNullable(_$VerificationStatusEnumMap, json['status']) ??
          VerificationStatus.draft,
      submittedAt: const TimestampConverter().fromJson(json['submittedAt']),
    );

Map<String, dynamic> _$VerificationToJson(_Verification instance) =>
    <String, dynamic>{
      'status': _$VerificationStatusEnumMap[instance.status]!,
      'submittedAt': ?const TimestampConverter().toJson(instance.submittedAt),
    };

const _$VerificationStatusEnumMap = {
  VerificationStatus.draft: 'draft',
  VerificationStatus.pending: 'pending',
  VerificationStatus.verified: 'verified',
  VerificationStatus.rejected: 'rejected',
  VerificationStatus.suspended: 'suspended',
};

_OrgReview _$OrgReviewFromJson(Map<String, dynamic> json) => _OrgReview(
  documents: json['documents'] == null
      ? const VerificationDocuments()
      : VerificationDocuments.fromJson(
          json['documents'] as Map<String, dynamic>,
        ),
  reviewedBy: json['reviewedBy'] as String?,
  reviewedAt: const TimestampConverter().fromJson(json['reviewedAt']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$OrgReviewToJson(_OrgReview instance) =>
    <String, dynamic>{
      'documents': instance.documents.toJson(),
      'reviewedBy': ?instance.reviewedBy,
      'reviewedAt': ?const TimestampConverter().toJson(instance.reviewedAt),
      'note': ?instance.note,
    };

_OrgMember _$OrgMemberFromJson(Map<String, dynamic> json) => _OrgMember(
  id: json['id'] as String? ?? '',
  role: $enumDecode(_$OrgRoleEnumMap, json['role']),
  displayName: json['displayName'] as String?,
  email: json['email'] as String?,
  addedAt: const TimestampConverter().fromJson(json['addedAt']),
);

Map<String, dynamic> _$OrgMemberToJson(_OrgMember instance) =>
    <String, dynamic>{
      'role': _$OrgRoleEnumMap[instance.role]!,
      'displayName': ?instance.displayName,
      'email': ?instance.email,
      'addedAt': ?const TimestampConverter().toJson(instance.addedAt),
    };

const _$OrgRoleEnumMap = {OrgRole.owner: 'owner', OrgRole.editor: 'editor'};
