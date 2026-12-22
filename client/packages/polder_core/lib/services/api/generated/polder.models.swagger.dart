// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';

import 'dart:convert';

import 'polder.enums.swagger.dart' as enums;

part 'polder.models.swagger.g.dart';

@JsonSerializable(explicitToJson: true)
class AcceptInviteRequest {
  const AcceptInviteRequest({required this.provider, required this.token});

  factory AcceptInviteRequest.fromJson(Map<String, dynamic> json) => _$AcceptInviteRequestFromJson(json);

  static const toJsonFactory = _$AcceptInviteRequestToJson;
  Map<String, dynamic> toJson() => _$AcceptInviteRequestToJson(this);

  @JsonKey(name: 'provider', includeIfNull: false)
  final String provider;
  @JsonKey(name: 'token', includeIfNull: false)
  final String token;
  static const fromJsonFactory = _$AcceptInviteRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AcceptInviteRequest &&
            (identical(other.provider, provider) || const DeepCollectionEquality().equals(other.provider, provider)) &&
            (identical(other.token, token) || const DeepCollectionEquality().equals(other.token, token)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(provider) ^ const DeepCollectionEquality().hash(token) ^ runtimeType.hashCode;
}

extension $AcceptInviteRequestExtension on AcceptInviteRequest {
  AcceptInviteRequest copyWith({String? provider, String? token}) {
    return AcceptInviteRequest(provider: provider ?? this.provider, token: token ?? this.token);
  }

  AcceptInviteRequest copyWithWrapped({Wrapped<String>? provider, Wrapped<String>? token}) {
    return AcceptInviteRequest(
      provider: (provider != null ? provider.value : this.provider),
      token: (token != null ? token.value : this.token),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Alarm {
  const Alarm({required this.action, this.at, this.description, this.offsetMinutes, this.relativeToEnd});

  factory Alarm.fromJson(Map<String, dynamic> json) => _$AlarmFromJson(json);

  static const toJsonFactory = _$AlarmToJson;
  Map<String, dynamic> toJson() => _$AlarmToJson(this);

  @JsonKey(name: 'action', includeIfNull: false)
  final String action;
  @JsonKey(name: 'at', includeIfNull: false)
  final DateTime? at;
  @JsonKey(name: 'description', includeIfNull: false)
  final String? description;
  @JsonKey(name: 'offsetMinutes', includeIfNull: false)
  final int? offsetMinutes;
  @JsonKey(name: 'relativeToEnd', includeIfNull: false)
  final bool? relativeToEnd;
  static const fromJsonFactory = _$AlarmFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Alarm &&
            (identical(other.action, action) || const DeepCollectionEquality().equals(other.action, action)) &&
            (identical(other.at, at) || const DeepCollectionEquality().equals(other.at, at)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(other.description, description)) &&
            (identical(other.offsetMinutes, offsetMinutes) ||
                const DeepCollectionEquality().equals(other.offsetMinutes, offsetMinutes)) &&
            (identical(other.relativeToEnd, relativeToEnd) ||
                const DeepCollectionEquality().equals(other.relativeToEnd, relativeToEnd)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(action) ^
      const DeepCollectionEquality().hash(at) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(offsetMinutes) ^
      const DeepCollectionEquality().hash(relativeToEnd) ^
      runtimeType.hashCode;
}

extension $AlarmExtension on Alarm {
  Alarm copyWith({String? action, DateTime? at, String? description, int? offsetMinutes, bool? relativeToEnd}) {
    return Alarm(
      action: action ?? this.action,
      at: at ?? this.at,
      description: description ?? this.description,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      relativeToEnd: relativeToEnd ?? this.relativeToEnd,
    );
  }

  Alarm copyWithWrapped({
    Wrapped<String>? action,
    Wrapped<DateTime?>? at,
    Wrapped<String?>? description,
    Wrapped<int?>? offsetMinutes,
    Wrapped<bool?>? relativeToEnd,
  }) {
    return Alarm(
      action: (action != null ? action.value : this.action),
      at: (at != null ? at.value : this.at),
      description: (description != null ? description.value : this.description),
      offsetMinutes: (offsetMinutes != null ? offsetMinutes.value : this.offsetMinutes),
      relativeToEnd: (relativeToEnd != null ? relativeToEnd.value : this.relativeToEnd),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class AppPassword {
  const AppPassword({
    required this.createdAt,
    required this.id,
    required this.lastUsedAddress,
    this.lastUsedAt,
    required this.name,
    required this.readOnly,
  });

  factory AppPassword.fromJson(Map<String, dynamic> json) => _$AppPasswordFromJson(json);

  static const toJsonFactory = _$AppPasswordToJson;
  Map<String, dynamic> toJson() => _$AppPasswordToJson(this);

  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'lastUsedAddress', includeIfNull: false)
  final String lastUsedAddress;
  @JsonKey(name: 'lastUsedAt', includeIfNull: false)
  final DateTime? lastUsedAt;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'readOnly', includeIfNull: false)
  final bool readOnly;
  static const fromJsonFactory = _$AppPasswordFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AppPassword &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.lastUsedAddress, lastUsedAddress) ||
                const DeepCollectionEquality().equals(other.lastUsedAddress, lastUsedAddress)) &&
            (identical(other.lastUsedAt, lastUsedAt) ||
                const DeepCollectionEquality().equals(other.lastUsedAt, lastUsedAt)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.readOnly, readOnly) || const DeepCollectionEquality().equals(other.readOnly, readOnly)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(lastUsedAddress) ^
      const DeepCollectionEquality().hash(lastUsedAt) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(readOnly) ^
      runtimeType.hashCode;
}

extension $AppPasswordExtension on AppPassword {
  AppPassword copyWith({
    DateTime? createdAt,
    int? id,
    String? lastUsedAddress,
    DateTime? lastUsedAt,
    String? name,
    bool? readOnly,
  }) {
    return AppPassword(
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      lastUsedAddress: lastUsedAddress ?? this.lastUsedAddress,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      name: name ?? this.name,
      readOnly: readOnly ?? this.readOnly,
    );
  }

  AppPassword copyWithWrapped({
    Wrapped<DateTime>? createdAt,
    Wrapped<int>? id,
    Wrapped<String>? lastUsedAddress,
    Wrapped<DateTime?>? lastUsedAt,
    Wrapped<String>? name,
    Wrapped<bool>? readOnly,
  }) {
    return AppPassword(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      id: (id != null ? id.value : this.id),
      lastUsedAddress: (lastUsedAddress != null ? lastUsedAddress.value : this.lastUsedAddress),
      lastUsedAt: (lastUsedAt != null ? lastUsedAt.value : this.lastUsedAt),
      name: (name != null ? name.value : this.name),
      readOnly: (readOnly != null ? readOnly.value : this.readOnly),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class AppPasswordRequest {
  const AppPasswordRequest({required this.currentPassword, required this.name, this.readOnly});

  factory AppPasswordRequest.fromJson(Map<String, dynamic> json) => _$AppPasswordRequestFromJson(json);

  static const toJsonFactory = _$AppPasswordRequestToJson;
  Map<String, dynamic> toJson() => _$AppPasswordRequestToJson(this);

  @JsonKey(name: 'currentPassword', includeIfNull: false)
  final String currentPassword;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'readOnly', includeIfNull: false)
  final bool? readOnly;
  static const fromJsonFactory = _$AppPasswordRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AppPasswordRequest &&
            (identical(other.currentPassword, currentPassword) ||
                const DeepCollectionEquality().equals(other.currentPassword, currentPassword)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.readOnly, readOnly) || const DeepCollectionEquality().equals(other.readOnly, readOnly)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(currentPassword) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(readOnly) ^
      runtimeType.hashCode;
}

extension $AppPasswordRequestExtension on AppPasswordRequest {
  AppPasswordRequest copyWith({String? currentPassword, String? name, bool? readOnly}) {
    return AppPasswordRequest(
      currentPassword: currentPassword ?? this.currentPassword,
      name: name ?? this.name,
      readOnly: readOnly ?? this.readOnly,
    );
  }

  AppPasswordRequest copyWithWrapped({
    Wrapped<String>? currentPassword,
    Wrapped<String>? name,
    Wrapped<bool?>? readOnly,
  }) {
    return AppPasswordRequest(
      currentPassword: (currentPassword != null ? currentPassword.value : this.currentPassword),
      name: (name != null ? name.value : this.name),
      readOnly: (readOnly != null ? readOnly.value : this.readOnly),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Appearance {
  const Appearance({this.accentColor, this.theme});

  factory Appearance.fromJson(Map<String, dynamic> json) => _$AppearanceFromJson(json);

  static const toJsonFactory = _$AppearanceToJson;
  Map<String, dynamic> toJson() => _$AppearanceToJson(this);

  @JsonKey(name: 'accentColor', includeIfNull: false)
  final String? accentColor;
  @JsonKey(
    name: 'theme',
    includeIfNull: false,
    toJson: appearanceThemeNullableToJson,
    fromJson: appearanceThemeNullableFromJson,
  )
  final enums.AppearanceTheme? theme;
  static const fromJsonFactory = _$AppearanceFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Appearance &&
            (identical(other.accentColor, accentColor) ||
                const DeepCollectionEquality().equals(other.accentColor, accentColor)) &&
            (identical(other.theme, theme) || const DeepCollectionEquality().equals(other.theme, theme)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accentColor) ^
      const DeepCollectionEquality().hash(theme) ^
      runtimeType.hashCode;
}

extension $AppearanceExtension on Appearance {
  Appearance copyWith({String? accentColor, enums.AppearanceTheme? theme}) {
    return Appearance(accentColor: accentColor ?? this.accentColor, theme: theme ?? this.theme);
  }

  Appearance copyWithWrapped({Wrapped<String?>? accentColor, Wrapped<enums.AppearanceTheme?>? theme}) {
    return Appearance(
      accentColor: (accentColor != null ? accentColor.value : this.accentColor),
      theme: (theme != null ? theme.value : this.theme),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ApproveLoginInputBody {
  const ApproveLoginInputBody({required this.number});

  factory ApproveLoginInputBody.fromJson(Map<String, dynamic> json) => _$ApproveLoginInputBodyFromJson(json);

  static const toJsonFactory = _$ApproveLoginInputBodyToJson;
  Map<String, dynamic> toJson() => _$ApproveLoginInputBodyToJson(this);

  @JsonKey(name: 'number', includeIfNull: false)
  final int number;
  static const fromJsonFactory = _$ApproveLoginInputBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ApproveLoginInputBody &&
            (identical(other.number, number) || const DeepCollectionEquality().equals(other.number, number)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(number) ^ runtimeType.hashCode;
}

extension $ApproveLoginInputBodyExtension on ApproveLoginInputBody {
  ApproveLoginInputBody copyWith({int? number}) {
    return ApproveLoginInputBody(number: number ?? this.number);
  }

  ApproveLoginInputBody copyWithWrapped({Wrapped<int>? number}) {
    return ApproveLoginInputBody(number: (number != null ? number.value : this.number));
  }
}

@JsonSerializable(explicitToJson: true)
class Attendee {
  const Attendee({
    required this.email,
    this.name,
    this.role,
    this.scheduleStatus,
    required this.self,
    required this.status,
  });

  factory Attendee.fromJson(Map<String, dynamic> json) => _$AttendeeFromJson(json);

  static const toJsonFactory = _$AttendeeToJson;
  Map<String, dynamic> toJson() => _$AttendeeToJson(this);

  @JsonKey(name: 'email', includeIfNull: false)
  final String email;
  @JsonKey(name: 'name', includeIfNull: false)
  final String? name;
  @JsonKey(name: 'role', includeIfNull: false)
  final String? role;
  @JsonKey(name: 'scheduleStatus', includeIfNull: false)
  final String? scheduleStatus;
  @JsonKey(name: 'self', includeIfNull: false)
  final bool self;
  @JsonKey(name: 'status', includeIfNull: false)
  final String status;
  static const fromJsonFactory = _$AttendeeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Attendee &&
            (identical(other.email, email) || const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.role, role) || const DeepCollectionEquality().equals(other.role, role)) &&
            (identical(other.scheduleStatus, scheduleStatus) ||
                const DeepCollectionEquality().equals(other.scheduleStatus, scheduleStatus)) &&
            (identical(other.self, self) || const DeepCollectionEquality().equals(other.self, self)) &&
            (identical(other.status, status) || const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(role) ^
      const DeepCollectionEquality().hash(scheduleStatus) ^
      const DeepCollectionEquality().hash(self) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $AttendeeExtension on Attendee {
  Attendee copyWith({String? email, String? name, String? role, String? scheduleStatus, bool? self, String? status}) {
    return Attendee(
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      scheduleStatus: scheduleStatus ?? this.scheduleStatus,
      self: self ?? this.self,
      status: status ?? this.status,
    );
  }

  Attendee copyWithWrapped({
    Wrapped<String>? email,
    Wrapped<String?>? name,
    Wrapped<String?>? role,
    Wrapped<String?>? scheduleStatus,
    Wrapped<bool>? self,
    Wrapped<String>? status,
  }) {
    return Attendee(
      email: (email != null ? email.value : this.email),
      name: (name != null ? name.value : this.name),
      role: (role != null ? role.value : this.role),
      scheduleStatus: (scheduleStatus != null ? scheduleStatus.value : this.scheduleStatus),
      self: (self != null ? self.value : this.self),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class AttendeeInput {
  const AttendeeInput({required this.email, this.name, this.role});

  factory AttendeeInput.fromJson(Map<String, dynamic> json) => _$AttendeeInputFromJson(json);

  static const toJsonFactory = _$AttendeeInputToJson;
  Map<String, dynamic> toJson() => _$AttendeeInputToJson(this);

  @JsonKey(name: 'email', includeIfNull: false)
  final String email;
  @JsonKey(name: 'name', includeIfNull: false)
  final String? name;
  @JsonKey(name: 'role', includeIfNull: false)
  final String? role;
  static const fromJsonFactory = _$AttendeeInputFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AttendeeInput &&
            (identical(other.email, email) || const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.role, role) || const DeepCollectionEquality().equals(other.role, role)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(role) ^
      runtimeType.hashCode;
}

extension $AttendeeInputExtension on AttendeeInput {
  AttendeeInput copyWith({String? email, String? name, String? role}) {
    return AttendeeInput(email: email ?? this.email, name: name ?? this.name, role: role ?? this.role);
  }

  AttendeeInput copyWithWrapped({Wrapped<String>? email, Wrapped<String?>? name, Wrapped<String?>? role}) {
    return AttendeeInput(
      email: (email != null ? email.value : this.email),
      name: (name != null ? name.value : this.name),
      role: (role != null ? role.value : this.role),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class AuthProvider {
  const AuthProvider({
    required this.allowSignup,
    required this.callbackUrl,
    required this.clientId,
    required this.clientSecretSet,
    required this.enabled,
    required this.id,
    required this.issuer,
    required this.kind,
    required this.label,
    required this.linkByEmail,
    required this.linkedUsers,
    required this.managedByConfig,
    required this.position,
    required this.preset,
    required this.scopes,
    required this.usernameClaim,
  });

  factory AuthProvider.fromJson(Map<String, dynamic> json) => _$AuthProviderFromJson(json);

  static const toJsonFactory = _$AuthProviderToJson;
  Map<String, dynamic> toJson() => _$AuthProviderToJson(this);

  @JsonKey(name: 'allowSignup', includeIfNull: false)
  final bool allowSignup;
  @JsonKey(name: 'callbackUrl', includeIfNull: false)
  final String callbackUrl;
  @JsonKey(name: 'clientId', includeIfNull: false)
  final String clientId;
  @JsonKey(name: 'clientSecretSet', includeIfNull: false)
  final bool clientSecretSet;
  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool enabled;
  @JsonKey(name: 'id', includeIfNull: false)
  final String id;
  @JsonKey(name: 'issuer', includeIfNull: false)
  final String issuer;
  @JsonKey(name: 'kind', includeIfNull: false, toJson: authProviderKindToJson, fromJson: authProviderKindFromJson)
  final enums.AuthProviderKind kind;
  @JsonKey(name: 'label', includeIfNull: false)
  final String label;
  @JsonKey(name: 'linkByEmail', includeIfNull: false)
  final bool linkByEmail;
  @JsonKey(name: 'linkedUsers', includeIfNull: false)
  final int linkedUsers;
  @JsonKey(name: 'managedByConfig', includeIfNull: false)
  final bool managedByConfig;
  @JsonKey(name: 'position', includeIfNull: false)
  final int position;
  @JsonKey(name: 'preset', includeIfNull: false)
  final String preset;
  @JsonKey(name: 'scopes', includeIfNull: false)
  final String scopes;
  @JsonKey(name: 'usernameClaim', includeIfNull: false)
  final String usernameClaim;
  static const fromJsonFactory = _$AuthProviderFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AuthProvider &&
            (identical(other.allowSignup, allowSignup) ||
                const DeepCollectionEquality().equals(other.allowSignup, allowSignup)) &&
            (identical(other.callbackUrl, callbackUrl) ||
                const DeepCollectionEquality().equals(other.callbackUrl, callbackUrl)) &&
            (identical(other.clientId, clientId) || const DeepCollectionEquality().equals(other.clientId, clientId)) &&
            (identical(other.clientSecretSet, clientSecretSet) ||
                const DeepCollectionEquality().equals(other.clientSecretSet, clientSecretSet)) &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.issuer, issuer) || const DeepCollectionEquality().equals(other.issuer, issuer)) &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.label, label) || const DeepCollectionEquality().equals(other.label, label)) &&
            (identical(other.linkByEmail, linkByEmail) ||
                const DeepCollectionEquality().equals(other.linkByEmail, linkByEmail)) &&
            (identical(other.linkedUsers, linkedUsers) ||
                const DeepCollectionEquality().equals(other.linkedUsers, linkedUsers)) &&
            (identical(other.managedByConfig, managedByConfig) ||
                const DeepCollectionEquality().equals(other.managedByConfig, managedByConfig)) &&
            (identical(other.position, position) || const DeepCollectionEquality().equals(other.position, position)) &&
            (identical(other.preset, preset) || const DeepCollectionEquality().equals(other.preset, preset)) &&
            (identical(other.scopes, scopes) || const DeepCollectionEquality().equals(other.scopes, scopes)) &&
            (identical(other.usernameClaim, usernameClaim) ||
                const DeepCollectionEquality().equals(other.usernameClaim, usernameClaim)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(allowSignup) ^
      const DeepCollectionEquality().hash(callbackUrl) ^
      const DeepCollectionEquality().hash(clientId) ^
      const DeepCollectionEquality().hash(clientSecretSet) ^
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(issuer) ^
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(label) ^
      const DeepCollectionEquality().hash(linkByEmail) ^
      const DeepCollectionEquality().hash(linkedUsers) ^
      const DeepCollectionEquality().hash(managedByConfig) ^
      const DeepCollectionEquality().hash(position) ^
      const DeepCollectionEquality().hash(preset) ^
      const DeepCollectionEquality().hash(scopes) ^
      const DeepCollectionEquality().hash(usernameClaim) ^
      runtimeType.hashCode;
}

extension $AuthProviderExtension on AuthProvider {
  AuthProvider copyWith({
    bool? allowSignup,
    String? callbackUrl,
    String? clientId,
    bool? clientSecretSet,
    bool? enabled,
    String? id,
    String? issuer,
    enums.AuthProviderKind? kind,
    String? label,
    bool? linkByEmail,
    int? linkedUsers,
    bool? managedByConfig,
    int? position,
    String? preset,
    String? scopes,
    String? usernameClaim,
  }) {
    return AuthProvider(
      allowSignup: allowSignup ?? this.allowSignup,
      callbackUrl: callbackUrl ?? this.callbackUrl,
      clientId: clientId ?? this.clientId,
      clientSecretSet: clientSecretSet ?? this.clientSecretSet,
      enabled: enabled ?? this.enabled,
      id: id ?? this.id,
      issuer: issuer ?? this.issuer,
      kind: kind ?? this.kind,
      label: label ?? this.label,
      linkByEmail: linkByEmail ?? this.linkByEmail,
      linkedUsers: linkedUsers ?? this.linkedUsers,
      managedByConfig: managedByConfig ?? this.managedByConfig,
      position: position ?? this.position,
      preset: preset ?? this.preset,
      scopes: scopes ?? this.scopes,
      usernameClaim: usernameClaim ?? this.usernameClaim,
    );
  }

  AuthProvider copyWithWrapped({
    Wrapped<bool>? allowSignup,
    Wrapped<String>? callbackUrl,
    Wrapped<String>? clientId,
    Wrapped<bool>? clientSecretSet,
    Wrapped<bool>? enabled,
    Wrapped<String>? id,
    Wrapped<String>? issuer,
    Wrapped<enums.AuthProviderKind>? kind,
    Wrapped<String>? label,
    Wrapped<bool>? linkByEmail,
    Wrapped<int>? linkedUsers,
    Wrapped<bool>? managedByConfig,
    Wrapped<int>? position,
    Wrapped<String>? preset,
    Wrapped<String>? scopes,
    Wrapped<String>? usernameClaim,
  }) {
    return AuthProvider(
      allowSignup: (allowSignup != null ? allowSignup.value : this.allowSignup),
      callbackUrl: (callbackUrl != null ? callbackUrl.value : this.callbackUrl),
      clientId: (clientId != null ? clientId.value : this.clientId),
      clientSecretSet: (clientSecretSet != null ? clientSecretSet.value : this.clientSecretSet),
      enabled: (enabled != null ? enabled.value : this.enabled),
      id: (id != null ? id.value : this.id),
      issuer: (issuer != null ? issuer.value : this.issuer),
      kind: (kind != null ? kind.value : this.kind),
      label: (label != null ? label.value : this.label),
      linkByEmail: (linkByEmail != null ? linkByEmail.value : this.linkByEmail),
      linkedUsers: (linkedUsers != null ? linkedUsers.value : this.linkedUsers),
      managedByConfig: (managedByConfig != null ? managedByConfig.value : this.managedByConfig),
      position: (position != null ? position.value : this.position),
      preset: (preset != null ? preset.value : this.preset),
      scopes: (scopes != null ? scopes.value : this.scopes),
      usernameClaim: (usernameClaim != null ? usernameClaim.value : this.usernameClaim),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class AuthProviderChanges {
  const AuthProviderChanges({
    this.allowSignup,
    this.clientId,
    this.clientSecret,
    this.enabled,
    this.issuer,
    this.label,
    this.linkByEmail,
    this.scopes,
    this.usernameClaim,
  });

  factory AuthProviderChanges.fromJson(Map<String, dynamic> json) => _$AuthProviderChangesFromJson(json);

  static const toJsonFactory = _$AuthProviderChangesToJson;
  Map<String, dynamic> toJson() => _$AuthProviderChangesToJson(this);

  @JsonKey(name: 'allowSignup', includeIfNull: false)
  final bool? allowSignup;
  @JsonKey(name: 'clientId', includeIfNull: false)
  final String? clientId;
  @JsonKey(name: 'clientSecret', includeIfNull: false)
  final String? clientSecret;
  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool? enabled;
  @JsonKey(name: 'issuer', includeIfNull: false)
  final String? issuer;
  @JsonKey(name: 'label', includeIfNull: false)
  final String? label;
  @JsonKey(name: 'linkByEmail', includeIfNull: false)
  final bool? linkByEmail;
  @JsonKey(name: 'scopes', includeIfNull: false)
  final String? scopes;
  @JsonKey(name: 'usernameClaim', includeIfNull: false)
  final String? usernameClaim;
  static const fromJsonFactory = _$AuthProviderChangesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AuthProviderChanges &&
            (identical(other.allowSignup, allowSignup) ||
                const DeepCollectionEquality().equals(other.allowSignup, allowSignup)) &&
            (identical(other.clientId, clientId) || const DeepCollectionEquality().equals(other.clientId, clientId)) &&
            (identical(other.clientSecret, clientSecret) ||
                const DeepCollectionEquality().equals(other.clientSecret, clientSecret)) &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)) &&
            (identical(other.issuer, issuer) || const DeepCollectionEquality().equals(other.issuer, issuer)) &&
            (identical(other.label, label) || const DeepCollectionEquality().equals(other.label, label)) &&
            (identical(other.linkByEmail, linkByEmail) ||
                const DeepCollectionEquality().equals(other.linkByEmail, linkByEmail)) &&
            (identical(other.scopes, scopes) || const DeepCollectionEquality().equals(other.scopes, scopes)) &&
            (identical(other.usernameClaim, usernameClaim) ||
                const DeepCollectionEquality().equals(other.usernameClaim, usernameClaim)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(allowSignup) ^
      const DeepCollectionEquality().hash(clientId) ^
      const DeepCollectionEquality().hash(clientSecret) ^
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(issuer) ^
      const DeepCollectionEquality().hash(label) ^
      const DeepCollectionEquality().hash(linkByEmail) ^
      const DeepCollectionEquality().hash(scopes) ^
      const DeepCollectionEquality().hash(usernameClaim) ^
      runtimeType.hashCode;
}

extension $AuthProviderChangesExtension on AuthProviderChanges {
  AuthProviderChanges copyWith({
    bool? allowSignup,
    String? clientId,
    String? clientSecret,
    bool? enabled,
    String? issuer,
    String? label,
    bool? linkByEmail,
    String? scopes,
    String? usernameClaim,
  }) {
    return AuthProviderChanges(
      allowSignup: allowSignup ?? this.allowSignup,
      clientId: clientId ?? this.clientId,
      clientSecret: clientSecret ?? this.clientSecret,
      enabled: enabled ?? this.enabled,
      issuer: issuer ?? this.issuer,
      label: label ?? this.label,
      linkByEmail: linkByEmail ?? this.linkByEmail,
      scopes: scopes ?? this.scopes,
      usernameClaim: usernameClaim ?? this.usernameClaim,
    );
  }

  AuthProviderChanges copyWithWrapped({
    Wrapped<bool?>? allowSignup,
    Wrapped<String?>? clientId,
    Wrapped<String?>? clientSecret,
    Wrapped<bool?>? enabled,
    Wrapped<String?>? issuer,
    Wrapped<String?>? label,
    Wrapped<bool?>? linkByEmail,
    Wrapped<String?>? scopes,
    Wrapped<String?>? usernameClaim,
  }) {
    return AuthProviderChanges(
      allowSignup: (allowSignup != null ? allowSignup.value : this.allowSignup),
      clientId: (clientId != null ? clientId.value : this.clientId),
      clientSecret: (clientSecret != null ? clientSecret.value : this.clientSecret),
      enabled: (enabled != null ? enabled.value : this.enabled),
      issuer: (issuer != null ? issuer.value : this.issuer),
      label: (label != null ? label.value : this.label),
      linkByEmail: (linkByEmail != null ? linkByEmail.value : this.linkByEmail),
      scopes: (scopes != null ? scopes.value : this.scopes),
      usernameClaim: (usernameClaim != null ? usernameClaim.value : this.usernameClaim),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class AuthProviderOption {
  const AuthProviderOption({required this.icon, required this.id, required this.label});

  factory AuthProviderOption.fromJson(Map<String, dynamic> json) => _$AuthProviderOptionFromJson(json);

  static const toJsonFactory = _$AuthProviderOptionToJson;
  Map<String, dynamic> toJson() => _$AuthProviderOptionToJson(this);

  @JsonKey(name: 'icon', includeIfNull: false)
  final String icon;
  @JsonKey(name: 'id', includeIfNull: false)
  final String id;
  @JsonKey(name: 'label', includeIfNull: false)
  final String label;
  static const fromJsonFactory = _$AuthProviderOptionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AuthProviderOption &&
            (identical(other.icon, icon) || const DeepCollectionEquality().equals(other.icon, icon)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.label, label) || const DeepCollectionEquality().equals(other.label, label)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(icon) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(label) ^
      runtimeType.hashCode;
}

extension $AuthProviderOptionExtension on AuthProviderOption {
  AuthProviderOption copyWith({String? icon, String? id, String? label}) {
    return AuthProviderOption(icon: icon ?? this.icon, id: id ?? this.id, label: label ?? this.label);
  }

  AuthProviderOption copyWithWrapped({Wrapped<String>? icon, Wrapped<String>? id, Wrapped<String>? label}) {
    return AuthProviderOption(
      icon: (icon != null ? icon.value : this.icon),
      id: (id != null ? id.value : this.id),
      label: (label != null ? label.value : this.label),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class AuthProviderPreset {
  const AuthProviderPreset({
    required this.allowSignup,
    this.fields,
    required this.id,
    this.issuerTemplate,
    required this.kind,
    required this.label,
    required this.linkByEmail,
    required this.public,
    required this.scopes,
    required this.setupHint,
    required this.usernameClaim,
  });

  factory AuthProviderPreset.fromJson(Map<String, dynamic> json) => _$AuthProviderPresetFromJson(json);

  static const toJsonFactory = _$AuthProviderPresetToJson;
  Map<String, dynamic> toJson() => _$AuthProviderPresetToJson(this);

  @JsonKey(name: 'allowSignup', includeIfNull: false)
  final bool allowSignup;
  @JsonKey(
    name: 'fields',
    includeIfNull: false,
    toJson: authProviderPresetFieldsListToJson,
    fromJson: authProviderPresetFieldsListFromJson,
  )
  final List<enums.AuthProviderPresetFields>? fields;
  @JsonKey(name: 'id', includeIfNull: false)
  final String id;
  @JsonKey(name: 'issuerTemplate', includeIfNull: false)
  final String? issuerTemplate;
  @JsonKey(
    name: 'kind',
    includeIfNull: false,
    toJson: authProviderPresetKindToJson,
    fromJson: authProviderPresetKindFromJson,
  )
  final enums.AuthProviderPresetKind kind;
  @JsonKey(name: 'label', includeIfNull: false)
  final String label;
  @JsonKey(name: 'linkByEmail', includeIfNull: false)
  final bool linkByEmail;
  @JsonKey(name: 'public', includeIfNull: false)
  final bool public;
  @JsonKey(name: 'scopes', includeIfNull: false)
  final String scopes;
  @JsonKey(name: 'setupHint', includeIfNull: false)
  final String setupHint;
  @JsonKey(name: 'usernameClaim', includeIfNull: false)
  final String usernameClaim;
  static const fromJsonFactory = _$AuthProviderPresetFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AuthProviderPreset &&
            (identical(other.allowSignup, allowSignup) ||
                const DeepCollectionEquality().equals(other.allowSignup, allowSignup)) &&
            (identical(other.fields, fields) || const DeepCollectionEquality().equals(other.fields, fields)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.issuerTemplate, issuerTemplate) ||
                const DeepCollectionEquality().equals(other.issuerTemplate, issuerTemplate)) &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.label, label) || const DeepCollectionEquality().equals(other.label, label)) &&
            (identical(other.linkByEmail, linkByEmail) ||
                const DeepCollectionEquality().equals(other.linkByEmail, linkByEmail)) &&
            (identical(other.public, public) || const DeepCollectionEquality().equals(other.public, public)) &&
            (identical(other.scopes, scopes) || const DeepCollectionEquality().equals(other.scopes, scopes)) &&
            (identical(other.setupHint, setupHint) ||
                const DeepCollectionEquality().equals(other.setupHint, setupHint)) &&
            (identical(other.usernameClaim, usernameClaim) ||
                const DeepCollectionEquality().equals(other.usernameClaim, usernameClaim)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(allowSignup) ^
      const DeepCollectionEquality().hash(fields) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(issuerTemplate) ^
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(label) ^
      const DeepCollectionEquality().hash(linkByEmail) ^
      const DeepCollectionEquality().hash(public) ^
      const DeepCollectionEquality().hash(scopes) ^
      const DeepCollectionEquality().hash(setupHint) ^
      const DeepCollectionEquality().hash(usernameClaim) ^
      runtimeType.hashCode;
}

extension $AuthProviderPresetExtension on AuthProviderPreset {
  AuthProviderPreset copyWith({
    bool? allowSignup,
    List<enums.AuthProviderPresetFields>? fields,
    String? id,
    String? issuerTemplate,
    enums.AuthProviderPresetKind? kind,
    String? label,
    bool? linkByEmail,
    bool? public,
    String? scopes,
    String? setupHint,
    String? usernameClaim,
  }) {
    return AuthProviderPreset(
      allowSignup: allowSignup ?? this.allowSignup,
      fields: fields ?? this.fields,
      id: id ?? this.id,
      issuerTemplate: issuerTemplate ?? this.issuerTemplate,
      kind: kind ?? this.kind,
      label: label ?? this.label,
      linkByEmail: linkByEmail ?? this.linkByEmail,
      public: public ?? this.public,
      scopes: scopes ?? this.scopes,
      setupHint: setupHint ?? this.setupHint,
      usernameClaim: usernameClaim ?? this.usernameClaim,
    );
  }

  AuthProviderPreset copyWithWrapped({
    Wrapped<bool>? allowSignup,
    Wrapped<List<enums.AuthProviderPresetFields>?>? fields,
    Wrapped<String>? id,
    Wrapped<String?>? issuerTemplate,
    Wrapped<enums.AuthProviderPresetKind>? kind,
    Wrapped<String>? label,
    Wrapped<bool>? linkByEmail,
    Wrapped<bool>? public,
    Wrapped<String>? scopes,
    Wrapped<String>? setupHint,
    Wrapped<String>? usernameClaim,
  }) {
    return AuthProviderPreset(
      allowSignup: (allowSignup != null ? allowSignup.value : this.allowSignup),
      fields: (fields != null ? fields.value : this.fields),
      id: (id != null ? id.value : this.id),
      issuerTemplate: (issuerTemplate != null ? issuerTemplate.value : this.issuerTemplate),
      kind: (kind != null ? kind.value : this.kind),
      label: (label != null ? label.value : this.label),
      linkByEmail: (linkByEmail != null ? linkByEmail.value : this.linkByEmail),
      public: (public != null ? public.value : this.public),
      scopes: (scopes != null ? scopes.value : this.scopes),
      setupHint: (setupHint != null ? setupHint.value : this.setupHint),
      usernameClaim: (usernameClaim != null ? usernameClaim.value : this.usernameClaim),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class AuthProviderTest {
  const AuthProviderTest({this.message, required this.ok});

  factory AuthProviderTest.fromJson(Map<String, dynamic> json) => _$AuthProviderTestFromJson(json);

  static const toJsonFactory = _$AuthProviderTestToJson;
  Map<String, dynamic> toJson() => _$AuthProviderTestToJson(this);

  @JsonKey(name: 'message', includeIfNull: false)
  final String? message;
  @JsonKey(name: 'ok', includeIfNull: false)
  final bool ok;
  static const fromJsonFactory = _$AuthProviderTestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AuthProviderTest &&
            (identical(other.message, message) || const DeepCollectionEquality().equals(other.message, message)) &&
            (identical(other.ok, ok) || const DeepCollectionEquality().equals(other.ok, ok)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(message) ^ const DeepCollectionEquality().hash(ok) ^ runtimeType.hashCode;
}

extension $AuthProviderTestExtension on AuthProviderTest {
  AuthProviderTest copyWith({String? message, bool? ok}) {
    return AuthProviderTest(message: message ?? this.message, ok: ok ?? this.ok);
  }

  AuthProviderTest copyWithWrapped({Wrapped<String?>? message, Wrapped<bool>? ok}) {
    return AuthProviderTest(
      message: (message != null ? message.value : this.message),
      ok: (ok != null ? ok.value : this.ok),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Avatar {
  const Avatar({required this.contentType, required this.id});

  factory Avatar.fromJson(Map<String, dynamic> json) => _$AvatarFromJson(json);

  static const toJsonFactory = _$AvatarToJson;
  Map<String, dynamic> toJson() => _$AvatarToJson(this);

  @JsonKey(name: 'contentType', includeIfNull: false)
  final String contentType;
  @JsonKey(name: 'id', includeIfNull: false)
  final String id;
  static const fromJsonFactory = _$AvatarFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Avatar &&
            (identical(other.contentType, contentType) ||
                const DeepCollectionEquality().equals(other.contentType, contentType)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(contentType) ^ const DeepCollectionEquality().hash(id) ^ runtimeType.hashCode;
}

extension $AvatarExtension on Avatar {
  Avatar copyWith({String? contentType, String? id}) {
    return Avatar(contentType: contentType ?? this.contentType, id: id ?? this.id);
  }

  Avatar copyWithWrapped({Wrapped<String>? contentType, Wrapped<String>? id}) {
    return Avatar(
      contentType: (contentType != null ? contentType.value : this.contentType),
      id: (id != null ? id.value : this.id),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BatchRequest {
  const BatchRequest({this.files});

  factory BatchRequest.fromJson(Map<String, dynamic> json) => _$BatchRequestFromJson(json);

  static const toJsonFactory = _$BatchRequestToJson;
  Map<String, dynamic> toJson() => _$BatchRequestToJson(this);

  @JsonKey(name: 'files', includeIfNull: false, defaultValue: <UploadRequest>[])
  final List<UploadRequest>? files;
  static const fromJsonFactory = _$BatchRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BatchRequest &&
            (identical(other.files, files) || const DeepCollectionEquality().equals(other.files, files)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(files) ^ runtimeType.hashCode;
}

extension $BatchRequestExtension on BatchRequest {
  BatchRequest copyWith({List<UploadRequest>? files}) {
    return BatchRequest(files: files ?? this.files);
  }

  BatchRequest copyWithWrapped({Wrapped<List<UploadRequest>?>? files}) {
    return BatchRequest(files: (files != null ? files.value : this.files));
  }
}

@JsonSerializable(explicitToJson: true)
class BatchStatus {
  const BatchStatus({required this.batchId, this.missing, this.results});

  factory BatchStatus.fromJson(Map<String, dynamic> json) => _$BatchStatusFromJson(json);

  static const toJsonFactory = _$BatchStatusToJson;
  Map<String, dynamic> toJson() => _$BatchStatusToJson(this);

  @JsonKey(name: 'batchId', includeIfNull: false)
  final String batchId;
  @JsonKey(name: 'missing', includeIfNull: false, defaultValue: <ChunkRef>[])
  final List<ChunkRef>? missing;
  @JsonKey(name: 'results', includeIfNull: false, defaultValue: <FileResult>[])
  final List<FileResult>? results;
  static const fromJsonFactory = _$BatchStatusFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BatchStatus &&
            (identical(other.batchId, batchId) || const DeepCollectionEquality().equals(other.batchId, batchId)) &&
            (identical(other.missing, missing) || const DeepCollectionEquality().equals(other.missing, missing)) &&
            (identical(other.results, results) || const DeepCollectionEquality().equals(other.results, results)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(batchId) ^
      const DeepCollectionEquality().hash(missing) ^
      const DeepCollectionEquality().hash(results) ^
      runtimeType.hashCode;
}

extension $BatchStatusExtension on BatchStatus {
  BatchStatus copyWith({String? batchId, List<ChunkRef>? missing, List<FileResult>? results}) {
    return BatchStatus(
      batchId: batchId ?? this.batchId,
      missing: missing ?? this.missing,
      results: results ?? this.results,
    );
  }

  BatchStatus copyWithWrapped({
    Wrapped<String>? batchId,
    Wrapped<List<ChunkRef>?>? missing,
    Wrapped<List<FileResult>?>? results,
  }) {
    return BatchStatus(
      batchId: (batchId != null ? batchId.value : this.batchId),
      missing: (missing != null ? missing.value : this.missing),
      results: (results != null ? results.value : this.results),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Branding {
  const Branding({
    required this.accentColor,
    this.authProviders,
    this.backgrounds,
    this.icon,
    required this.message,
    required this.name,
    required this.passwordReset,
  });

  factory Branding.fromJson(Map<String, dynamic> json) => _$BrandingFromJson(json);

  static const toJsonFactory = _$BrandingToJson;
  Map<String, dynamic> toJson() => _$BrandingToJson(this);

  @JsonKey(name: 'accentColor', includeIfNull: false)
  final String accentColor;
  @JsonKey(name: 'authProviders', includeIfNull: false, defaultValue: <AuthProviderOption>[])
  final List<AuthProviderOption>? authProviders;
  @JsonKey(name: 'backgrounds', includeIfNull: false, defaultValue: <ImageInfo>[])
  final List<ImageInfo>? backgrounds;
  @JsonKey(name: 'icon', includeIfNull: false)
  final ImageInfo? icon;
  @JsonKey(name: 'message', includeIfNull: false)
  final String message;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'passwordReset', includeIfNull: false)
  final bool passwordReset;
  static const fromJsonFactory = _$BrandingFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Branding &&
            (identical(other.accentColor, accentColor) ||
                const DeepCollectionEquality().equals(other.accentColor, accentColor)) &&
            (identical(other.authProviders, authProviders) ||
                const DeepCollectionEquality().equals(other.authProviders, authProviders)) &&
            (identical(other.backgrounds, backgrounds) ||
                const DeepCollectionEquality().equals(other.backgrounds, backgrounds)) &&
            (identical(other.icon, icon) || const DeepCollectionEquality().equals(other.icon, icon)) &&
            (identical(other.message, message) || const DeepCollectionEquality().equals(other.message, message)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.passwordReset, passwordReset) ||
                const DeepCollectionEquality().equals(other.passwordReset, passwordReset)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accentColor) ^
      const DeepCollectionEquality().hash(authProviders) ^
      const DeepCollectionEquality().hash(backgrounds) ^
      const DeepCollectionEquality().hash(icon) ^
      const DeepCollectionEquality().hash(message) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(passwordReset) ^
      runtimeType.hashCode;
}

extension $BrandingExtension on Branding {
  Branding copyWith({
    String? accentColor,
    List<AuthProviderOption>? authProviders,
    List<ImageInfo>? backgrounds,
    ImageInfo? icon,
    String? message,
    String? name,
    bool? passwordReset,
  }) {
    return Branding(
      accentColor: accentColor ?? this.accentColor,
      authProviders: authProviders ?? this.authProviders,
      backgrounds: backgrounds ?? this.backgrounds,
      icon: icon ?? this.icon,
      message: message ?? this.message,
      name: name ?? this.name,
      passwordReset: passwordReset ?? this.passwordReset,
    );
  }

  Branding copyWithWrapped({
    Wrapped<String>? accentColor,
    Wrapped<List<AuthProviderOption>?>? authProviders,
    Wrapped<List<ImageInfo>?>? backgrounds,
    Wrapped<ImageInfo?>? icon,
    Wrapped<String>? message,
    Wrapped<String>? name,
    Wrapped<bool>? passwordReset,
  }) {
    return Branding(
      accentColor: (accentColor != null ? accentColor.value : this.accentColor),
      authProviders: (authProviders != null ? authProviders.value : this.authProviders),
      backgrounds: (backgrounds != null ? backgrounds.value : this.backgrounds),
      icon: (icon != null ? icon.value : this.icon),
      message: (message != null ? message.value : this.message),
      name: (name != null ? name.value : this.name),
      passwordReset: (passwordReset != null ? passwordReset.value : this.passwordReset),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BusyPeriod {
  const BusyPeriod({required this.end, required this.start, required this.tentative});

  factory BusyPeriod.fromJson(Map<String, dynamic> json) => _$BusyPeriodFromJson(json);

  static const toJsonFactory = _$BusyPeriodToJson;
  Map<String, dynamic> toJson() => _$BusyPeriodToJson(this);

  @JsonKey(name: 'end', includeIfNull: false)
  final DateTime end;
  @JsonKey(name: 'start', includeIfNull: false)
  final DateTime start;
  @JsonKey(name: 'tentative', includeIfNull: false)
  final bool tentative;
  static const fromJsonFactory = _$BusyPeriodFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BusyPeriod &&
            (identical(other.end, end) || const DeepCollectionEquality().equals(other.end, end)) &&
            (identical(other.start, start) || const DeepCollectionEquality().equals(other.start, start)) &&
            (identical(other.tentative, tentative) ||
                const DeepCollectionEquality().equals(other.tentative, tentative)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(end) ^
      const DeepCollectionEquality().hash(start) ^
      const DeepCollectionEquality().hash(tentative) ^
      runtimeType.hashCode;
}

extension $BusyPeriodExtension on BusyPeriod {
  BusyPeriod copyWith({DateTime? end, DateTime? start, bool? tentative}) {
    return BusyPeriod(end: end ?? this.end, start: start ?? this.start, tentative: tentative ?? this.tentative);
  }

  BusyPeriod copyWithWrapped({Wrapped<DateTime>? end, Wrapped<DateTime>? start, Wrapped<bool>? tentative}) {
    return BusyPeriod(
      end: (end != null ? end.value : this.end),
      start: (start != null ? start.value : this.start),
      tentative: (tentative != null ? tentative.value : this.tentative),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CalDAVInfo {
  const CalDAVInfo({
    required this.hint,
    required this.homeUrl,
    required this.principalUrl,
    required this.serverUrl,
    required this.username,
  });

  factory CalDAVInfo.fromJson(Map<String, dynamic> json) => _$CalDAVInfoFromJson(json);

  static const toJsonFactory = _$CalDAVInfoToJson;
  Map<String, dynamic> toJson() => _$CalDAVInfoToJson(this);

  @JsonKey(name: 'hint', includeIfNull: false)
  final String hint;
  @JsonKey(name: 'homeUrl', includeIfNull: false)
  final String homeUrl;
  @JsonKey(name: 'principalUrl', includeIfNull: false)
  final String principalUrl;
  @JsonKey(name: 'serverUrl', includeIfNull: false)
  final String serverUrl;
  @JsonKey(name: 'username', includeIfNull: false)
  final String username;
  static const fromJsonFactory = _$CalDAVInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CalDAVInfo &&
            (identical(other.hint, hint) || const DeepCollectionEquality().equals(other.hint, hint)) &&
            (identical(other.homeUrl, homeUrl) || const DeepCollectionEquality().equals(other.homeUrl, homeUrl)) &&
            (identical(other.principalUrl, principalUrl) ||
                const DeepCollectionEquality().equals(other.principalUrl, principalUrl)) &&
            (identical(other.serverUrl, serverUrl) ||
                const DeepCollectionEquality().equals(other.serverUrl, serverUrl)) &&
            (identical(other.username, username) || const DeepCollectionEquality().equals(other.username, username)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(hint) ^
      const DeepCollectionEquality().hash(homeUrl) ^
      const DeepCollectionEquality().hash(principalUrl) ^
      const DeepCollectionEquality().hash(serverUrl) ^
      const DeepCollectionEquality().hash(username) ^
      runtimeType.hashCode;
}

extension $CalDAVInfoExtension on CalDAVInfo {
  CalDAVInfo copyWith({String? hint, String? homeUrl, String? principalUrl, String? serverUrl, String? username}) {
    return CalDAVInfo(
      hint: hint ?? this.hint,
      homeUrl: homeUrl ?? this.homeUrl,
      principalUrl: principalUrl ?? this.principalUrl,
      serverUrl: serverUrl ?? this.serverUrl,
      username: username ?? this.username,
    );
  }

  CalDAVInfo copyWithWrapped({
    Wrapped<String>? hint,
    Wrapped<String>? homeUrl,
    Wrapped<String>? principalUrl,
    Wrapped<String>? serverUrl,
    Wrapped<String>? username,
  }) {
    return CalDAVInfo(
      hint: (hint != null ? hint.value : this.hint),
      homeUrl: (homeUrl != null ? homeUrl.value : this.homeUrl),
      principalUrl: (principalUrl != null ? principalUrl.value : this.principalUrl),
      serverUrl: (serverUrl != null ? serverUrl.value : this.serverUrl),
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Calendar {
  const Calendar({
    required this.access,
    this.allDayReminders,
    required this.color,
    required this.createdAt,
    required this.description,
    this.fetchError,
    this.fetchedAt,
    required this.hidden,
    required this.id,
    required this.isDefault,
    required this.kind,
    required this.name,
    required this.notify,
    required this.order,
    this.owner,
    this.refreshSeconds,
    this.sourceUrl,
    required this.timezone,
    required this.updatedAt,
    required this.uri,
  });

  factory Calendar.fromJson(Map<String, dynamic> json) => _$CalendarFromJson(json);

  static const toJsonFactory = _$CalendarToJson;
  Map<String, dynamic> toJson() => _$CalendarToJson(this);

  @JsonKey(name: 'access', includeIfNull: false, toJson: calendarAccessToJson, fromJson: calendarAccessFromJson)
  final enums.CalendarAccess access;
  @JsonKey(name: 'allDayReminders', includeIfNull: false, defaultValue: <int>[])
  final List<int>? allDayReminders;
  @JsonKey(name: 'color', includeIfNull: false)
  final String color;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'description', includeIfNull: false)
  final String description;
  @JsonKey(name: 'fetchError', includeIfNull: false)
  final String? fetchError;
  @JsonKey(name: 'fetchedAt', includeIfNull: false)
  final DateTime? fetchedAt;
  @JsonKey(name: 'hidden', includeIfNull: false)
  final bool hidden;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'isDefault', includeIfNull: false)
  final bool isDefault;
  @JsonKey(name: 'kind', includeIfNull: false, toJson: calendarKindToJson, fromJson: calendarKindFromJson)
  final enums.CalendarKind kind;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'notify', includeIfNull: false)
  final bool notify;
  @JsonKey(name: 'order', includeIfNull: false)
  final int order;
  @JsonKey(name: 'owner', includeIfNull: false)
  final UserSummary? owner;
  @JsonKey(name: 'refreshSeconds', includeIfNull: false)
  final int? refreshSeconds;
  @JsonKey(name: 'sourceUrl', includeIfNull: false)
  final String? sourceUrl;
  @JsonKey(name: 'timezone', includeIfNull: false)
  final String timezone;
  @JsonKey(name: 'updatedAt', includeIfNull: false)
  final DateTime updatedAt;
  @JsonKey(name: 'uri', includeIfNull: false)
  final String uri;
  static const fromJsonFactory = _$CalendarFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Calendar &&
            (identical(other.access, access) || const DeepCollectionEquality().equals(other.access, access)) &&
            (identical(other.allDayReminders, allDayReminders) ||
                const DeepCollectionEquality().equals(other.allDayReminders, allDayReminders)) &&
            (identical(other.color, color) || const DeepCollectionEquality().equals(other.color, color)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(other.description, description)) &&
            (identical(other.fetchError, fetchError) ||
                const DeepCollectionEquality().equals(other.fetchError, fetchError)) &&
            (identical(other.fetchedAt, fetchedAt) ||
                const DeepCollectionEquality().equals(other.fetchedAt, fetchedAt)) &&
            (identical(other.hidden, hidden) || const DeepCollectionEquality().equals(other.hidden, hidden)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.isDefault, isDefault) ||
                const DeepCollectionEquality().equals(other.isDefault, isDefault)) &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.notify, notify) || const DeepCollectionEquality().equals(other.notify, notify)) &&
            (identical(other.order, order) || const DeepCollectionEquality().equals(other.order, order)) &&
            (identical(other.owner, owner) || const DeepCollectionEquality().equals(other.owner, owner)) &&
            (identical(other.refreshSeconds, refreshSeconds) ||
                const DeepCollectionEquality().equals(other.refreshSeconds, refreshSeconds)) &&
            (identical(other.sourceUrl, sourceUrl) ||
                const DeepCollectionEquality().equals(other.sourceUrl, sourceUrl)) &&
            (identical(other.timezone, timezone) || const DeepCollectionEquality().equals(other.timezone, timezone)) &&
            (identical(other.updatedAt, updatedAt) ||
                const DeepCollectionEquality().equals(other.updatedAt, updatedAt)) &&
            (identical(other.uri, uri) || const DeepCollectionEquality().equals(other.uri, uri)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(access) ^
      const DeepCollectionEquality().hash(allDayReminders) ^
      const DeepCollectionEquality().hash(color) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(fetchError) ^
      const DeepCollectionEquality().hash(fetchedAt) ^
      const DeepCollectionEquality().hash(hidden) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(isDefault) ^
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(notify) ^
      const DeepCollectionEquality().hash(order) ^
      const DeepCollectionEquality().hash(owner) ^
      const DeepCollectionEquality().hash(refreshSeconds) ^
      const DeepCollectionEquality().hash(sourceUrl) ^
      const DeepCollectionEquality().hash(timezone) ^
      const DeepCollectionEquality().hash(updatedAt) ^
      const DeepCollectionEquality().hash(uri) ^
      runtimeType.hashCode;
}

extension $CalendarExtension on Calendar {
  Calendar copyWith({
    enums.CalendarAccess? access,
    List<int>? allDayReminders,
    String? color,
    DateTime? createdAt,
    String? description,
    String? fetchError,
    DateTime? fetchedAt,
    bool? hidden,
    int? id,
    bool? isDefault,
    enums.CalendarKind? kind,
    String? name,
    bool? notify,
    int? order,
    UserSummary? owner,
    int? refreshSeconds,
    String? sourceUrl,
    String? timezone,
    DateTime? updatedAt,
    String? uri,
  }) {
    return Calendar(
      access: access ?? this.access,
      allDayReminders: allDayReminders ?? this.allDayReminders,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
      description: description ?? this.description,
      fetchError: fetchError ?? this.fetchError,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      hidden: hidden ?? this.hidden,
      id: id ?? this.id,
      isDefault: isDefault ?? this.isDefault,
      kind: kind ?? this.kind,
      name: name ?? this.name,
      notify: notify ?? this.notify,
      order: order ?? this.order,
      owner: owner ?? this.owner,
      refreshSeconds: refreshSeconds ?? this.refreshSeconds,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      timezone: timezone ?? this.timezone,
      updatedAt: updatedAt ?? this.updatedAt,
      uri: uri ?? this.uri,
    );
  }

  Calendar copyWithWrapped({
    Wrapped<enums.CalendarAccess>? access,
    Wrapped<List<int>?>? allDayReminders,
    Wrapped<String>? color,
    Wrapped<DateTime>? createdAt,
    Wrapped<String>? description,
    Wrapped<String?>? fetchError,
    Wrapped<DateTime?>? fetchedAt,
    Wrapped<bool>? hidden,
    Wrapped<int>? id,
    Wrapped<bool>? isDefault,
    Wrapped<enums.CalendarKind>? kind,
    Wrapped<String>? name,
    Wrapped<bool>? notify,
    Wrapped<int>? order,
    Wrapped<UserSummary?>? owner,
    Wrapped<int?>? refreshSeconds,
    Wrapped<String?>? sourceUrl,
    Wrapped<String>? timezone,
    Wrapped<DateTime>? updatedAt,
    Wrapped<String>? uri,
  }) {
    return Calendar(
      access: (access != null ? access.value : this.access),
      allDayReminders: (allDayReminders != null ? allDayReminders.value : this.allDayReminders),
      color: (color != null ? color.value : this.color),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      description: (description != null ? description.value : this.description),
      fetchError: (fetchError != null ? fetchError.value : this.fetchError),
      fetchedAt: (fetchedAt != null ? fetchedAt.value : this.fetchedAt),
      hidden: (hidden != null ? hidden.value : this.hidden),
      id: (id != null ? id.value : this.id),
      isDefault: (isDefault != null ? isDefault.value : this.isDefault),
      kind: (kind != null ? kind.value : this.kind),
      name: (name != null ? name.value : this.name),
      notify: (notify != null ? notify.value : this.notify),
      order: (order != null ? order.value : this.order),
      owner: (owner != null ? owner.value : this.owner),
      refreshSeconds: (refreshSeconds != null ? refreshSeconds.value : this.refreshSeconds),
      sourceUrl: (sourceUrl != null ? sourceUrl.value : this.sourceUrl),
      timezone: (timezone != null ? timezone.value : this.timezone),
      updatedAt: (updatedAt != null ? updatedAt.value : this.updatedAt),
      uri: (uri != null ? uri.value : this.uri),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CalendarChange {
  const CalendarChange({
    this.allDayReminders,
    this.color,
    this.description,
    this.hidden,
    this.name,
    this.notify,
    this.order,
    this.refreshSeconds,
    this.timezone,
  });

  factory CalendarChange.fromJson(Map<String, dynamic> json) => _$CalendarChangeFromJson(json);

  static const toJsonFactory = _$CalendarChangeToJson;
  Map<String, dynamic> toJson() => _$CalendarChangeToJson(this);

  @JsonKey(name: 'allDayReminders', includeIfNull: false, defaultValue: <int>[])
  final List<int>? allDayReminders;
  @JsonKey(name: 'color', includeIfNull: false)
  final String? color;
  @JsonKey(name: 'description', includeIfNull: false)
  final String? description;
  @JsonKey(name: 'hidden', includeIfNull: false)
  final bool? hidden;
  @JsonKey(name: 'name', includeIfNull: false)
  final String? name;
  @JsonKey(name: 'notify', includeIfNull: false)
  final bool? notify;
  @JsonKey(name: 'order', includeIfNull: false)
  final int? order;
  @JsonKey(name: 'refreshSeconds', includeIfNull: false)
  final int? refreshSeconds;
  @JsonKey(name: 'timezone', includeIfNull: false)
  final String? timezone;
  static const fromJsonFactory = _$CalendarChangeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CalendarChange &&
            (identical(other.allDayReminders, allDayReminders) ||
                const DeepCollectionEquality().equals(other.allDayReminders, allDayReminders)) &&
            (identical(other.color, color) || const DeepCollectionEquality().equals(other.color, color)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(other.description, description)) &&
            (identical(other.hidden, hidden) || const DeepCollectionEquality().equals(other.hidden, hidden)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.notify, notify) || const DeepCollectionEquality().equals(other.notify, notify)) &&
            (identical(other.order, order) || const DeepCollectionEquality().equals(other.order, order)) &&
            (identical(other.refreshSeconds, refreshSeconds) ||
                const DeepCollectionEquality().equals(other.refreshSeconds, refreshSeconds)) &&
            (identical(other.timezone, timezone) || const DeepCollectionEquality().equals(other.timezone, timezone)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(allDayReminders) ^
      const DeepCollectionEquality().hash(color) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(hidden) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(notify) ^
      const DeepCollectionEquality().hash(order) ^
      const DeepCollectionEquality().hash(refreshSeconds) ^
      const DeepCollectionEquality().hash(timezone) ^
      runtimeType.hashCode;
}

extension $CalendarChangeExtension on CalendarChange {
  CalendarChange copyWith({
    List<int>? allDayReminders,
    String? color,
    String? description,
    bool? hidden,
    String? name,
    bool? notify,
    int? order,
    int? refreshSeconds,
    String? timezone,
  }) {
    return CalendarChange(
      allDayReminders: allDayReminders ?? this.allDayReminders,
      color: color ?? this.color,
      description: description ?? this.description,
      hidden: hidden ?? this.hidden,
      name: name ?? this.name,
      notify: notify ?? this.notify,
      order: order ?? this.order,
      refreshSeconds: refreshSeconds ?? this.refreshSeconds,
      timezone: timezone ?? this.timezone,
    );
  }

  CalendarChange copyWithWrapped({
    Wrapped<List<int>?>? allDayReminders,
    Wrapped<String?>? color,
    Wrapped<String?>? description,
    Wrapped<bool?>? hidden,
    Wrapped<String?>? name,
    Wrapped<bool?>? notify,
    Wrapped<int?>? order,
    Wrapped<int?>? refreshSeconds,
    Wrapped<String?>? timezone,
  }) {
    return CalendarChange(
      allDayReminders: (allDayReminders != null ? allDayReminders.value : this.allDayReminders),
      color: (color != null ? color.value : this.color),
      description: (description != null ? description.value : this.description),
      hidden: (hidden != null ? hidden.value : this.hidden),
      name: (name != null ? name.value : this.name),
      notify: (notify != null ? notify.value : this.notify),
      order: (order != null ? order.value : this.order),
      refreshSeconds: (refreshSeconds != null ? refreshSeconds.value : this.refreshSeconds),
      timezone: (timezone != null ? timezone.value : this.timezone),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CalendarReminder {
  const CalendarReminder({
    required this.allDay,
    required this.calendarId,
    required this.end,
    required this.eventId,
    this.location,
    this.recurrenceId,
    required this.start,
    required this.summary,
    required this.triggerAt,
    required this.uid,
  });

  factory CalendarReminder.fromJson(Map<String, dynamic> json) => _$CalendarReminderFromJson(json);

  static const toJsonFactory = _$CalendarReminderToJson;
  Map<String, dynamic> toJson() => _$CalendarReminderToJson(this);

  @JsonKey(name: 'allDay', includeIfNull: false)
  final bool allDay;
  @JsonKey(name: 'calendarId', includeIfNull: false)
  final int calendarId;
  @JsonKey(name: 'end', includeIfNull: false)
  final DateTime end;
  @JsonKey(name: 'eventId', includeIfNull: false)
  final int eventId;
  @JsonKey(name: 'location', includeIfNull: false)
  final String? location;
  @JsonKey(name: 'recurrenceId', includeIfNull: false)
  final String? recurrenceId;
  @JsonKey(name: 'start', includeIfNull: false)
  final DateTime start;
  @JsonKey(name: 'summary', includeIfNull: false)
  final String summary;
  @JsonKey(name: 'triggerAt', includeIfNull: false)
  final DateTime triggerAt;
  @JsonKey(name: 'uid', includeIfNull: false)
  final String uid;
  static const fromJsonFactory = _$CalendarReminderFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CalendarReminder &&
            (identical(other.allDay, allDay) || const DeepCollectionEquality().equals(other.allDay, allDay)) &&
            (identical(other.calendarId, calendarId) ||
                const DeepCollectionEquality().equals(other.calendarId, calendarId)) &&
            (identical(other.end, end) || const DeepCollectionEquality().equals(other.end, end)) &&
            (identical(other.eventId, eventId) || const DeepCollectionEquality().equals(other.eventId, eventId)) &&
            (identical(other.location, location) || const DeepCollectionEquality().equals(other.location, location)) &&
            (identical(other.recurrenceId, recurrenceId) ||
                const DeepCollectionEquality().equals(other.recurrenceId, recurrenceId)) &&
            (identical(other.start, start) || const DeepCollectionEquality().equals(other.start, start)) &&
            (identical(other.summary, summary) || const DeepCollectionEquality().equals(other.summary, summary)) &&
            (identical(other.triggerAt, triggerAt) ||
                const DeepCollectionEquality().equals(other.triggerAt, triggerAt)) &&
            (identical(other.uid, uid) || const DeepCollectionEquality().equals(other.uid, uid)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(allDay) ^
      const DeepCollectionEquality().hash(calendarId) ^
      const DeepCollectionEquality().hash(end) ^
      const DeepCollectionEquality().hash(eventId) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(recurrenceId) ^
      const DeepCollectionEquality().hash(start) ^
      const DeepCollectionEquality().hash(summary) ^
      const DeepCollectionEquality().hash(triggerAt) ^
      const DeepCollectionEquality().hash(uid) ^
      runtimeType.hashCode;
}

extension $CalendarReminderExtension on CalendarReminder {
  CalendarReminder copyWith({
    bool? allDay,
    int? calendarId,
    DateTime? end,
    int? eventId,
    String? location,
    String? recurrenceId,
    DateTime? start,
    String? summary,
    DateTime? triggerAt,
    String? uid,
  }) {
    return CalendarReminder(
      allDay: allDay ?? this.allDay,
      calendarId: calendarId ?? this.calendarId,
      end: end ?? this.end,
      eventId: eventId ?? this.eventId,
      location: location ?? this.location,
      recurrenceId: recurrenceId ?? this.recurrenceId,
      start: start ?? this.start,
      summary: summary ?? this.summary,
      triggerAt: triggerAt ?? this.triggerAt,
      uid: uid ?? this.uid,
    );
  }

  CalendarReminder copyWithWrapped({
    Wrapped<bool>? allDay,
    Wrapped<int>? calendarId,
    Wrapped<DateTime>? end,
    Wrapped<int>? eventId,
    Wrapped<String?>? location,
    Wrapped<String?>? recurrenceId,
    Wrapped<DateTime>? start,
    Wrapped<String>? summary,
    Wrapped<DateTime>? triggerAt,
    Wrapped<String>? uid,
  }) {
    return CalendarReminder(
      allDay: (allDay != null ? allDay.value : this.allDay),
      calendarId: (calendarId != null ? calendarId.value : this.calendarId),
      end: (end != null ? end.value : this.end),
      eventId: (eventId != null ? eventId.value : this.eventId),
      location: (location != null ? location.value : this.location),
      recurrenceId: (recurrenceId != null ? recurrenceId.value : this.recurrenceId),
      start: (start != null ? start.value : this.start),
      summary: (summary != null ? summary.value : this.summary),
      triggerAt: (triggerAt != null ? triggerAt.value : this.triggerAt),
      uid: (uid != null ? uid.value : this.uid),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CalendarShare {
  const CalendarShare({
    required this.access,
    required this.calendarId,
    required this.createdAt,
    this.group,
    required this.id,
    this.user,
  });

  factory CalendarShare.fromJson(Map<String, dynamic> json) => _$CalendarShareFromJson(json);

  static const toJsonFactory = _$CalendarShareToJson;
  Map<String, dynamic> toJson() => _$CalendarShareToJson(this);

  @JsonKey(
    name: 'access',
    includeIfNull: false,
    toJson: calendarShareAccessToJson,
    fromJson: calendarShareAccessFromJson,
  )
  final enums.CalendarShareAccess access;
  @JsonKey(name: 'calendarId', includeIfNull: false)
  final int calendarId;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'group', includeIfNull: false)
  final GroupSummary? group;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'user', includeIfNull: false)
  final UserSummary? user;
  static const fromJsonFactory = _$CalendarShareFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CalendarShare &&
            (identical(other.access, access) || const DeepCollectionEquality().equals(other.access, access)) &&
            (identical(other.calendarId, calendarId) ||
                const DeepCollectionEquality().equals(other.calendarId, calendarId)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.group, group) || const DeepCollectionEquality().equals(other.group, group)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.user, user) || const DeepCollectionEquality().equals(other.user, user)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(access) ^
      const DeepCollectionEquality().hash(calendarId) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(group) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(user) ^
      runtimeType.hashCode;
}

extension $CalendarShareExtension on CalendarShare {
  CalendarShare copyWith({
    enums.CalendarShareAccess? access,
    int? calendarId,
    DateTime? createdAt,
    GroupSummary? group,
    int? id,
    UserSummary? user,
  }) {
    return CalendarShare(
      access: access ?? this.access,
      calendarId: calendarId ?? this.calendarId,
      createdAt: createdAt ?? this.createdAt,
      group: group ?? this.group,
      id: id ?? this.id,
      user: user ?? this.user,
    );
  }

  CalendarShare copyWithWrapped({
    Wrapped<enums.CalendarShareAccess>? access,
    Wrapped<int>? calendarId,
    Wrapped<DateTime>? createdAt,
    Wrapped<GroupSummary?>? group,
    Wrapped<int>? id,
    Wrapped<UserSummary?>? user,
  }) {
    return CalendarShare(
      access: (access != null ? access.value : this.access),
      calendarId: (calendarId != null ? calendarId.value : this.calendarId),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      group: (group != null ? group.value : this.group),
      id: (id != null ? id.value : this.id),
      user: (user != null ? user.value : this.user),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CalendarUpdate {
  const CalendarUpdate({required this.calendarId});

  factory CalendarUpdate.fromJson(Map<String, dynamic> json) => _$CalendarUpdateFromJson(json);

  static const toJsonFactory = _$CalendarUpdateToJson;
  Map<String, dynamic> toJson() => _$CalendarUpdateToJson(this);

  @JsonKey(name: 'calendarId', includeIfNull: false)
  final int calendarId;
  static const fromJsonFactory = _$CalendarUpdateFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CalendarUpdate &&
            (identical(other.calendarId, calendarId) ||
                const DeepCollectionEquality().equals(other.calendarId, calendarId)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(calendarId) ^ runtimeType.hashCode;
}

extension $CalendarUpdateExtension on CalendarUpdate {
  CalendarUpdate copyWith({int? calendarId}) {
    return CalendarUpdate(calendarId: calendarId ?? this.calendarId);
  }

  CalendarUpdate copyWithWrapped({Wrapped<int>? calendarId}) {
    return CalendarUpdate(calendarId: (calendarId != null ? calendarId.value : this.calendarId));
  }
}

@JsonSerializable(explicitToJson: true)
class Change {
  const Change({this.entry, this.fileId, this.fromPath, required this.path, required this.seq, required this.type});

  factory Change.fromJson(Map<String, dynamic> json) => _$ChangeFromJson(json);

  static const toJsonFactory = _$ChangeToJson;
  Map<String, dynamic> toJson() => _$ChangeToJson(this);

  @JsonKey(name: 'entry', includeIfNull: false)
  final Entry? entry;
  @JsonKey(name: 'fileId', includeIfNull: false)
  final int? fileId;
  @JsonKey(name: 'fromPath', includeIfNull: false)
  final String? fromPath;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'seq', includeIfNull: false)
  final int seq;
  @JsonKey(name: 'type', includeIfNull: false, toJson: changeTypeToJson, fromJson: changeTypeFromJson)
  final enums.ChangeType type;
  static const fromJsonFactory = _$ChangeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Change &&
            (identical(other.entry, entry) || const DeepCollectionEquality().equals(other.entry, entry)) &&
            (identical(other.fileId, fileId) || const DeepCollectionEquality().equals(other.fileId, fileId)) &&
            (identical(other.fromPath, fromPath) || const DeepCollectionEquality().equals(other.fromPath, fromPath)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.seq, seq) || const DeepCollectionEquality().equals(other.seq, seq)) &&
            (identical(other.type, type) || const DeepCollectionEquality().equals(other.type, type)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(entry) ^
      const DeepCollectionEquality().hash(fileId) ^
      const DeepCollectionEquality().hash(fromPath) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(seq) ^
      const DeepCollectionEquality().hash(type) ^
      runtimeType.hashCode;
}

extension $ChangeExtension on Change {
  Change copyWith({Entry? entry, int? fileId, String? fromPath, String? path, int? seq, enums.ChangeType? type}) {
    return Change(
      entry: entry ?? this.entry,
      fileId: fileId ?? this.fileId,
      fromPath: fromPath ?? this.fromPath,
      path: path ?? this.path,
      seq: seq ?? this.seq,
      type: type ?? this.type,
    );
  }

  Change copyWithWrapped({
    Wrapped<Entry?>? entry,
    Wrapped<int?>? fileId,
    Wrapped<String?>? fromPath,
    Wrapped<String>? path,
    Wrapped<int>? seq,
    Wrapped<enums.ChangeType>? type,
  }) {
    return Change(
      entry: (entry != null ? entry.value : this.entry),
      fileId: (fileId != null ? fileId.value : this.fileId),
      fromPath: (fromPath != null ? fromPath.value : this.fromPath),
      path: (path != null ? path.value : this.path),
      seq: (seq != null ? seq.value : this.seq),
      type: (type != null ? type.value : this.type),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChangePage {
  const ChangePage({this.changes, required this.cursor, required this.hasMore});

  factory ChangePage.fromJson(Map<String, dynamic> json) => _$ChangePageFromJson(json);

  static const toJsonFactory = _$ChangePageToJson;
  Map<String, dynamic> toJson() => _$ChangePageToJson(this);

  @JsonKey(name: 'changes', includeIfNull: false, defaultValue: <Change>[])
  final List<Change>? changes;
  @JsonKey(name: 'cursor', includeIfNull: false)
  final int cursor;
  @JsonKey(name: 'hasMore', includeIfNull: false)
  final bool hasMore;
  static const fromJsonFactory = _$ChangePageFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChangePage &&
            (identical(other.changes, changes) || const DeepCollectionEquality().equals(other.changes, changes)) &&
            (identical(other.cursor, cursor) || const DeepCollectionEquality().equals(other.cursor, cursor)) &&
            (identical(other.hasMore, hasMore) || const DeepCollectionEquality().equals(other.hasMore, hasMore)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(changes) ^
      const DeepCollectionEquality().hash(cursor) ^
      const DeepCollectionEquality().hash(hasMore) ^
      runtimeType.hashCode;
}

extension $ChangePageExtension on ChangePage {
  ChangePage copyWith({List<Change>? changes, int? cursor, bool? hasMore}) {
    return ChangePage(
      changes: changes ?? this.changes,
      cursor: cursor ?? this.cursor,
      hasMore: hasMore ?? this.hasMore,
    );
  }

  ChangePage copyWithWrapped({Wrapped<List<Change>?>? changes, Wrapped<int>? cursor, Wrapped<bool>? hasMore}) {
    return ChangePage(
      changes: (changes != null ? changes.value : this.changes),
      cursor: (cursor != null ? cursor.value : this.cursor),
      hasMore: (hasMore != null ? hasMore.value : this.hasMore),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Changes {
  const Changes({this.disabled, this.password, this.quotaBytes, this.role});

  factory Changes.fromJson(Map<String, dynamic> json) => _$ChangesFromJson(json);

  static const toJsonFactory = _$ChangesToJson;
  Map<String, dynamic> toJson() => _$ChangesToJson(this);

  @JsonKey(name: 'disabled', includeIfNull: false)
  final bool? disabled;
  @JsonKey(name: 'password', includeIfNull: false)
  final String? password;
  @JsonKey(name: 'quotaBytes', includeIfNull: false)
  final int? quotaBytes;
  @JsonKey(name: 'role', includeIfNull: false, toJson: changesRoleNullableToJson, fromJson: changesRoleNullableFromJson)
  final enums.ChangesRole? role;
  static const fromJsonFactory = _$ChangesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Changes &&
            (identical(other.disabled, disabled) || const DeepCollectionEquality().equals(other.disabled, disabled)) &&
            (identical(other.password, password) || const DeepCollectionEquality().equals(other.password, password)) &&
            (identical(other.quotaBytes, quotaBytes) ||
                const DeepCollectionEquality().equals(other.quotaBytes, quotaBytes)) &&
            (identical(other.role, role) || const DeepCollectionEquality().equals(other.role, role)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(disabled) ^
      const DeepCollectionEquality().hash(password) ^
      const DeepCollectionEquality().hash(quotaBytes) ^
      const DeepCollectionEquality().hash(role) ^
      runtimeType.hashCode;
}

extension $ChangesExtension on Changes {
  Changes copyWith({bool? disabled, String? password, int? quotaBytes, enums.ChangesRole? role}) {
    return Changes(
      disabled: disabled ?? this.disabled,
      password: password ?? this.password,
      quotaBytes: quotaBytes ?? this.quotaBytes,
      role: role ?? this.role,
    );
  }

  Changes copyWithWrapped({
    Wrapped<bool?>? disabled,
    Wrapped<String?>? password,
    Wrapped<int?>? quotaBytes,
    Wrapped<enums.ChangesRole?>? role,
  }) {
    return Changes(
      disabled: (disabled != null ? disabled.value : this.disabled),
      password: (password != null ? password.value : this.password),
      quotaBytes: (quotaBytes != null ? quotaBytes.value : this.quotaBytes),
      role: (role != null ? role.value : this.role),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Chunk {
  const Chunk({required this.hash, required this.offset, required this.size});

  factory Chunk.fromJson(Map<String, dynamic> json) => _$ChunkFromJson(json);

  static const toJsonFactory = _$ChunkToJson;
  Map<String, dynamic> toJson() => _$ChunkToJson(this);

  @JsonKey(name: 'hash', includeIfNull: false)
  final String hash;
  @JsonKey(name: 'offset', includeIfNull: false)
  final int offset;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  static const fromJsonFactory = _$ChunkFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Chunk &&
            (identical(other.hash, hash) || const DeepCollectionEquality().equals(other.hash, hash)) &&
            (identical(other.offset, offset) || const DeepCollectionEquality().equals(other.offset, offset)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(hash) ^
      const DeepCollectionEquality().hash(offset) ^
      const DeepCollectionEquality().hash(size) ^
      runtimeType.hashCode;
}

extension $ChunkExtension on Chunk {
  Chunk copyWith({String? hash, int? offset, int? size}) {
    return Chunk(hash: hash ?? this.hash, offset: offset ?? this.offset, size: size ?? this.size);
  }

  Chunk copyWithWrapped({Wrapped<String>? hash, Wrapped<int>? offset, Wrapped<int>? size}) {
    return Chunk(
      hash: (hash != null ? hash.value : this.hash),
      offset: (offset != null ? offset.value : this.offset),
      size: (size != null ? size.value : this.size),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChunkRef {
  const ChunkRef({required this.hash, required this.size});

  factory ChunkRef.fromJson(Map<String, dynamic> json) => _$ChunkRefFromJson(json);

  static const toJsonFactory = _$ChunkRefToJson;
  Map<String, dynamic> toJson() => _$ChunkRefToJson(this);

  @JsonKey(name: 'hash', includeIfNull: false)
  final String hash;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  static const fromJsonFactory = _$ChunkRefFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChunkRef &&
            (identical(other.hash, hash) || const DeepCollectionEquality().equals(other.hash, hash)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(hash) ^ const DeepCollectionEquality().hash(size) ^ runtimeType.hashCode;
}

extension $ChunkRefExtension on ChunkRef {
  ChunkRef copyWith({String? hash, int? size}) {
    return ChunkRef(hash: hash ?? this.hash, size: size ?? this.size);
  }

  ChunkRef copyWithWrapped({Wrapped<String>? hash, Wrapped<int>? size}) {
    return ChunkRef(hash: (hash != null ? hash.value : this.hash), size: (size != null ? size.value : this.size));
  }
}

@JsonSerializable(explicitToJson: true)
class ClientMessage {
  const ClientMessage({this.scope, this.token, required this.type, this.userId});

  factory ClientMessage.fromJson(Map<String, dynamic> json) => _$ClientMessageFromJson(json);

  static const toJsonFactory = _$ClientMessageToJson;
  Map<String, dynamic> toJson() => _$ClientMessageToJson(this);

  @JsonKey(
    name: 'scope',
    includeIfNull: false,
    toJson: clientMessageScopeNullableToJson,
    fromJson: clientMessageScopeNullableFromJson,
  )
  final enums.ClientMessageScope? scope;
  @JsonKey(name: 'token', includeIfNull: false)
  final String? token;
  @JsonKey(name: 'type', includeIfNull: false, toJson: clientMessageTypeToJson, fromJson: clientMessageTypeFromJson)
  final enums.ClientMessageType type;
  @JsonKey(name: 'userId', includeIfNull: false)
  final int? userId;
  static const fromJsonFactory = _$ClientMessageFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ClientMessage &&
            (identical(other.scope, scope) || const DeepCollectionEquality().equals(other.scope, scope)) &&
            (identical(other.token, token) || const DeepCollectionEquality().equals(other.token, token)) &&
            (identical(other.type, type) || const DeepCollectionEquality().equals(other.type, type)) &&
            (identical(other.userId, userId) || const DeepCollectionEquality().equals(other.userId, userId)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(scope) ^
      const DeepCollectionEquality().hash(token) ^
      const DeepCollectionEquality().hash(type) ^
      const DeepCollectionEquality().hash(userId) ^
      runtimeType.hashCode;
}

extension $ClientMessageExtension on ClientMessage {
  ClientMessage copyWith({enums.ClientMessageScope? scope, String? token, enums.ClientMessageType? type, int? userId}) {
    return ClientMessage(
      scope: scope ?? this.scope,
      token: token ?? this.token,
      type: type ?? this.type,
      userId: userId ?? this.userId,
    );
  }

  ClientMessage copyWithWrapped({
    Wrapped<enums.ClientMessageScope?>? scope,
    Wrapped<String?>? token,
    Wrapped<enums.ClientMessageType>? type,
    Wrapped<int?>? userId,
  }) {
    return ClientMessage(
      scope: (scope != null ? scope.value : this.scope),
      token: (token != null ? token.value : this.token),
      type: (type != null ? type.value : this.type),
      userId: (userId != null ? userId.value : this.userId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ConfirmLinkRequest {
  const ConfirmLinkRequest({required this.code, required this.codeVerifier});

  factory ConfirmLinkRequest.fromJson(Map<String, dynamic> json) => _$ConfirmLinkRequestFromJson(json);

  static const toJsonFactory = _$ConfirmLinkRequestToJson;
  Map<String, dynamic> toJson() => _$ConfirmLinkRequestToJson(this);

  @JsonKey(name: 'code', includeIfNull: false)
  final String code;
  @JsonKey(name: 'codeVerifier', includeIfNull: false)
  final String codeVerifier;
  static const fromJsonFactory = _$ConfirmLinkRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ConfirmLinkRequest &&
            (identical(other.code, code) || const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.codeVerifier, codeVerifier) ||
                const DeepCollectionEquality().equals(other.codeVerifier, codeVerifier)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(codeVerifier) ^
      runtimeType.hashCode;
}

extension $ConfirmLinkRequestExtension on ConfirmLinkRequest {
  ConfirmLinkRequest copyWith({String? code, String? codeVerifier}) {
    return ConfirmLinkRequest(code: code ?? this.code, codeVerifier: codeVerifier ?? this.codeVerifier);
  }

  ConfirmLinkRequest copyWithWrapped({Wrapped<String>? code, Wrapped<String>? codeVerifier}) {
    return ConfirmLinkRequest(
      code: (code != null ? code.value : this.code),
      codeVerifier: (codeVerifier != null ? codeVerifier.value : this.codeVerifier),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Contact {
  const Contact({
    required this.cloudId,
    required this.createdAt,
    required this.email,
    required this.id,
    required this.name,
    required this.server,
  });

  factory Contact.fromJson(Map<String, dynamic> json) => _$ContactFromJson(json);

  static const toJsonFactory = _$ContactToJson;
  Map<String, dynamic> toJson() => _$ContactToJson(this);

  @JsonKey(name: 'cloudId', includeIfNull: false)
  final String cloudId;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'email', includeIfNull: false)
  final String email;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'server', includeIfNull: false)
  final String server;
  static const fromJsonFactory = _$ContactFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Contact &&
            (identical(other.cloudId, cloudId) || const DeepCollectionEquality().equals(other.cloudId, cloudId)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.email, email) || const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.server, server) || const DeepCollectionEquality().equals(other.server, server)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(cloudId) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(server) ^
      runtimeType.hashCode;
}

extension $ContactExtension on Contact {
  Contact copyWith({String? cloudId, DateTime? createdAt, String? email, int? id, String? name, String? server}) {
    return Contact(
      cloudId: cloudId ?? this.cloudId,
      createdAt: createdAt ?? this.createdAt,
      email: email ?? this.email,
      id: id ?? this.id,
      name: name ?? this.name,
      server: server ?? this.server,
    );
  }

  Contact copyWithWrapped({
    Wrapped<String>? cloudId,
    Wrapped<DateTime>? createdAt,
    Wrapped<String>? email,
    Wrapped<int>? id,
    Wrapped<String>? name,
    Wrapped<String>? server,
  }) {
    return Contact(
      cloudId: (cloudId != null ? cloudId.value : this.cloudId),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      email: (email != null ? email.value : this.email),
      id: (id != null ? id.value : this.id),
      name: (name != null ? name.value : this.name),
      server: (server != null ? server.value : this.server),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CopyRequest {
  const CopyRequest({required this.from, required this.to});

  factory CopyRequest.fromJson(Map<String, dynamic> json) => _$CopyRequestFromJson(json);

  static const toJsonFactory = _$CopyRequestToJson;
  Map<String, dynamic> toJson() => _$CopyRequestToJson(this);

  @JsonKey(name: 'from', includeIfNull: false)
  final String from;
  @JsonKey(name: 'to', includeIfNull: false)
  final String to;
  static const fromJsonFactory = _$CopyRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CopyRequest &&
            (identical(other.from, from) || const DeepCollectionEquality().equals(other.from, from)) &&
            (identical(other.to, to) || const DeepCollectionEquality().equals(other.to, to)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(from) ^ const DeepCollectionEquality().hash(to) ^ runtimeType.hashCode;
}

extension $CopyRequestExtension on CopyRequest {
  CopyRequest copyWith({String? from, String? to}) {
    return CopyRequest(from: from ?? this.from, to: to ?? this.to);
  }

  CopyRequest copyWithWrapped({Wrapped<String>? from, Wrapped<String>? to}) {
    return CopyRequest(from: (from != null ? from.value : this.from), to: (to != null ? to.value : this.to));
  }
}

@JsonSerializable(explicitToJson: true)
class CreatableApp {
  const CreatableApp({required this.app, this.extensions});

  factory CreatableApp.fromJson(Map<String, dynamic> json) => _$CreatableAppFromJson(json);

  static const toJsonFactory = _$CreatableAppToJson;
  Map<String, dynamic> toJson() => _$CreatableAppToJson(this);

  @JsonKey(name: 'app', includeIfNull: false)
  final String app;
  @JsonKey(name: 'extensions', includeIfNull: false, defaultValue: <String>[])
  final List<String>? extensions;
  static const fromJsonFactory = _$CreatableAppFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreatableApp &&
            (identical(other.app, app) || const DeepCollectionEquality().equals(other.app, app)) &&
            (identical(other.extensions, extensions) ||
                const DeepCollectionEquality().equals(other.extensions, extensions)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(app) ^ const DeepCollectionEquality().hash(extensions) ^ runtimeType.hashCode;
}

extension $CreatableAppExtension on CreatableApp {
  CreatableApp copyWith({String? app, List<String>? extensions}) {
    return CreatableApp(app: app ?? this.app, extensions: extensions ?? this.extensions);
  }

  CreatableApp copyWithWrapped({Wrapped<String>? app, Wrapped<List<String>?>? extensions}) {
    return CreatableApp(
      app: (app != null ? app.value : this.app),
      extensions: (extensions != null ? extensions.value : this.extensions),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CredentialsRequest {
  const CredentialsRequest({this.deviceName, required this.password, required this.username});

  factory CredentialsRequest.fromJson(Map<String, dynamic> json) => _$CredentialsRequestFromJson(json);

  static const toJsonFactory = _$CredentialsRequestToJson;
  Map<String, dynamic> toJson() => _$CredentialsRequestToJson(this);

  @JsonKey(name: 'deviceName', includeIfNull: false)
  final String? deviceName;
  @JsonKey(name: 'password', includeIfNull: false)
  final String password;
  @JsonKey(name: 'username', includeIfNull: false)
  final String username;
  static const fromJsonFactory = _$CredentialsRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CredentialsRequest &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(other.deviceName, deviceName)) &&
            (identical(other.password, password) || const DeepCollectionEquality().equals(other.password, password)) &&
            (identical(other.username, username) || const DeepCollectionEquality().equals(other.username, username)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(deviceName) ^
      const DeepCollectionEquality().hash(password) ^
      const DeepCollectionEquality().hash(username) ^
      runtimeType.hashCode;
}

extension $CredentialsRequestExtension on CredentialsRequest {
  CredentialsRequest copyWith({String? deviceName, String? password, String? username}) {
    return CredentialsRequest(
      deviceName: deviceName ?? this.deviceName,
      password: password ?? this.password,
      username: username ?? this.username,
    );
  }

  CredentialsRequest copyWithWrapped({
    Wrapped<String?>? deviceName,
    Wrapped<String>? password,
    Wrapped<String>? username,
  }) {
    return CredentialsRequest(
      deviceName: (deviceName != null ? deviceName.value : this.deviceName),
      password: (password != null ? password.value : this.password),
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class DeviceLoginRequest {
  const DeviceLoginRequest({this.challenge, this.deviceName, this.username});

  factory DeviceLoginRequest.fromJson(Map<String, dynamic> json) => _$DeviceLoginRequestFromJson(json);

  static const toJsonFactory = _$DeviceLoginRequestToJson;
  Map<String, dynamic> toJson() => _$DeviceLoginRequestToJson(this);

  @JsonKey(name: 'challenge', includeIfNull: false)
  final String? challenge;
  @JsonKey(name: 'deviceName', includeIfNull: false)
  final String? deviceName;
  @JsonKey(name: 'username', includeIfNull: false)
  final String? username;
  static const fromJsonFactory = _$DeviceLoginRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is DeviceLoginRequest &&
            (identical(other.challenge, challenge) ||
                const DeepCollectionEquality().equals(other.challenge, challenge)) &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(other.deviceName, deviceName)) &&
            (identical(other.username, username) || const DeepCollectionEquality().equals(other.username, username)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(challenge) ^
      const DeepCollectionEquality().hash(deviceName) ^
      const DeepCollectionEquality().hash(username) ^
      runtimeType.hashCode;
}

extension $DeviceLoginRequestExtension on DeviceLoginRequest {
  DeviceLoginRequest copyWith({String? challenge, String? deviceName, String? username}) {
    return DeviceLoginRequest(
      challenge: challenge ?? this.challenge,
      deviceName: deviceName ?? this.deviceName,
      username: username ?? this.username,
    );
  }

  DeviceLoginRequest copyWithWrapped({
    Wrapped<String?>? challenge,
    Wrapped<String?>? deviceName,
    Wrapped<String?>? username,
  }) {
    return DeviceLoginRequest(
      challenge: (challenge != null ? challenge.value : this.challenge),
      deviceName: (deviceName != null ? deviceName.value : this.deviceName),
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class DeviceLoginResult {
  const DeviceLoginResult({required this.status, this.tokens});

  factory DeviceLoginResult.fromJson(Map<String, dynamic> json) => _$DeviceLoginResultFromJson(json);

  static const toJsonFactory = _$DeviceLoginResultToJson;
  Map<String, dynamic> toJson() => _$DeviceLoginResultToJson(this);

  @JsonKey(
    name: 'status',
    includeIfNull: false,
    toJson: deviceLoginResultStatusToJson,
    fromJson: deviceLoginResultStatusFromJson,
  )
  final enums.DeviceLoginResultStatus status;
  @JsonKey(name: 'tokens', includeIfNull: false)
  final TokenPair? tokens;
  static const fromJsonFactory = _$DeviceLoginResultFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is DeviceLoginResult &&
            (identical(other.status, status) || const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.tokens, tokens) || const DeepCollectionEquality().equals(other.tokens, tokens)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(status) ^ const DeepCollectionEquality().hash(tokens) ^ runtimeType.hashCode;
}

extension $DeviceLoginResultExtension on DeviceLoginResult {
  DeviceLoginResult copyWith({enums.DeviceLoginResultStatus? status, TokenPair? tokens}) {
    return DeviceLoginResult(status: status ?? this.status, tokens: tokens ?? this.tokens);
  }

  DeviceLoginResult copyWithWrapped({Wrapped<enums.DeviceLoginResultStatus>? status, Wrapped<TokenPair?>? tokens}) {
    return DeviceLoginResult(
      status: (status != null ? status.value : this.status),
      tokens: (tokens != null ? tokens.value : this.tokens),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class DeviceLoginStart {
  const DeviceLoginStart({
    required this.expiresIn,
    required this.number,
    required this.pollToken,
    required this.requestId,
  });

  factory DeviceLoginStart.fromJson(Map<String, dynamic> json) => _$DeviceLoginStartFromJson(json);

  static const toJsonFactory = _$DeviceLoginStartToJson;
  Map<String, dynamic> toJson() => _$DeviceLoginStartToJson(this);

  @JsonKey(name: 'expiresIn', includeIfNull: false)
  final int expiresIn;
  @JsonKey(name: 'number', includeIfNull: false)
  final int number;
  @JsonKey(name: 'pollToken', includeIfNull: false)
  final String pollToken;
  @JsonKey(name: 'requestId', includeIfNull: false)
  final String requestId;
  static const fromJsonFactory = _$DeviceLoginStartFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is DeviceLoginStart &&
            (identical(other.expiresIn, expiresIn) ||
                const DeepCollectionEquality().equals(other.expiresIn, expiresIn)) &&
            (identical(other.number, number) || const DeepCollectionEquality().equals(other.number, number)) &&
            (identical(other.pollToken, pollToken) ||
                const DeepCollectionEquality().equals(other.pollToken, pollToken)) &&
            (identical(other.requestId, requestId) ||
                const DeepCollectionEquality().equals(other.requestId, requestId)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresIn) ^
      const DeepCollectionEquality().hash(number) ^
      const DeepCollectionEquality().hash(pollToken) ^
      const DeepCollectionEquality().hash(requestId) ^
      runtimeType.hashCode;
}

extension $DeviceLoginStartExtension on DeviceLoginStart {
  DeviceLoginStart copyWith({int? expiresIn, int? number, String? pollToken, String? requestId}) {
    return DeviceLoginStart(
      expiresIn: expiresIn ?? this.expiresIn,
      number: number ?? this.number,
      pollToken: pollToken ?? this.pollToken,
      requestId: requestId ?? this.requestId,
    );
  }

  DeviceLoginStart copyWithWrapped({
    Wrapped<int>? expiresIn,
    Wrapped<int>? number,
    Wrapped<String>? pollToken,
    Wrapped<String>? requestId,
  }) {
    return DeviceLoginStart(
      expiresIn: (expiresIn != null ? expiresIn.value : this.expiresIn),
      number: (number != null ? number.value : this.number),
      pollToken: (pollToken != null ? pollToken.value : this.pollToken),
      requestId: (requestId != null ? requestId.value : this.requestId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class DirectoryResponse {
  const DirectoryResponse({this.groups, this.users});

  factory DirectoryResponse.fromJson(Map<String, dynamic> json) => _$DirectoryResponseFromJson(json);

  static const toJsonFactory = _$DirectoryResponseToJson;
  Map<String, dynamic> toJson() => _$DirectoryResponseToJson(this);

  @JsonKey(name: 'groups', includeIfNull: false, defaultValue: <Group>[])
  final List<Group>? groups;
  @JsonKey(name: 'users', includeIfNull: false, defaultValue: <UserSummary>[])
  final List<UserSummary>? users;
  static const fromJsonFactory = _$DirectoryResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is DirectoryResponse &&
            (identical(other.groups, groups) || const DeepCollectionEquality().equals(other.groups, groups)) &&
            (identical(other.users, users) || const DeepCollectionEquality().equals(other.users, users)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(groups) ^ const DeepCollectionEquality().hash(users) ^ runtimeType.hashCode;
}

extension $DirectoryResponseExtension on DirectoryResponse {
  DirectoryResponse copyWith({List<Group>? groups, List<UserSummary>? users}) {
    return DirectoryResponse(groups: groups ?? this.groups, users: users ?? this.users);
  }

  DirectoryResponse copyWithWrapped({Wrapped<List<Group>?>? groups, Wrapped<List<UserSummary>?>? users}) {
    return DirectoryResponse(
      groups: (groups != null ? groups.value : this.groups),
      users: (users != null ? users.value : this.users),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class DownloadFile {
  const DownloadFile({required this.path, this.rev});

  factory DownloadFile.fromJson(Map<String, dynamic> json) => _$DownloadFileFromJson(json);

  static const toJsonFactory = _$DownloadFileToJson;
  Map<String, dynamic> toJson() => _$DownloadFileToJson(this);

  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'rev', includeIfNull: false)
  final int? rev;
  static const fromJsonFactory = _$DownloadFileFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is DownloadFile &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.rev, rev) || const DeepCollectionEquality().equals(other.rev, rev)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(path) ^ const DeepCollectionEquality().hash(rev) ^ runtimeType.hashCode;
}

extension $DownloadFileExtension on DownloadFile {
  DownloadFile copyWith({String? path, int? rev}) {
    return DownloadFile(path: path ?? this.path, rev: rev ?? this.rev);
  }

  DownloadFile copyWithWrapped({Wrapped<String>? path, Wrapped<int?>? rev}) {
    return DownloadFile(path: (path != null ? path.value : this.path), rev: (rev != null ? rev.value : this.rev));
  }
}

@JsonSerializable(explicitToJson: true)
class DownloadRequest {
  const DownloadRequest({this.files});

  factory DownloadRequest.fromJson(Map<String, dynamic> json) => _$DownloadRequestFromJson(json);

  static const toJsonFactory = _$DownloadRequestToJson;
  Map<String, dynamic> toJson() => _$DownloadRequestToJson(this);

  @JsonKey(name: 'files', includeIfNull: false, defaultValue: <DownloadFile>[])
  final List<DownloadFile>? files;
  static const fromJsonFactory = _$DownloadRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is DownloadRequest &&
            (identical(other.files, files) || const DeepCollectionEquality().equals(other.files, files)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(files) ^ runtimeType.hashCode;
}

extension $DownloadRequestExtension on DownloadRequest {
  DownloadRequest copyWith({List<DownloadFile>? files}) {
    return DownloadRequest(files: files ?? this.files);
  }

  DownloadRequest copyWithWrapped({Wrapped<List<DownloadFile>?>? files}) {
    return DownloadRequest(files: (files != null ? files.value : this.files));
  }
}

@JsonSerializable(explicitToJson: true)
class EditorCapabilities {
  const EditorCapabilities({
    this.creatable,
    this.editableExtensions,
    this.editableMimes,
    required this.enabled,
    this.viewableExtensions,
    this.viewableMimes,
  });

  factory EditorCapabilities.fromJson(Map<String, dynamic> json) => _$EditorCapabilitiesFromJson(json);

  static const toJsonFactory = _$EditorCapabilitiesToJson;
  Map<String, dynamic> toJson() => _$EditorCapabilitiesToJson(this);

  @JsonKey(name: 'creatable', includeIfNull: false, defaultValue: <CreatableApp>[])
  final List<CreatableApp>? creatable;
  @JsonKey(name: 'editableExtensions', includeIfNull: false, defaultValue: <String>[])
  final List<String>? editableExtensions;
  @JsonKey(name: 'editableMimes', includeIfNull: false, defaultValue: <String>[])
  final List<String>? editableMimes;
  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool enabled;
  @JsonKey(name: 'viewableExtensions', includeIfNull: false, defaultValue: <String>[])
  final List<String>? viewableExtensions;
  @JsonKey(name: 'viewableMimes', includeIfNull: false, defaultValue: <String>[])
  final List<String>? viewableMimes;
  static const fromJsonFactory = _$EditorCapabilitiesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EditorCapabilities &&
            (identical(other.creatable, creatable) ||
                const DeepCollectionEquality().equals(other.creatable, creatable)) &&
            (identical(other.editableExtensions, editableExtensions) ||
                const DeepCollectionEquality().equals(other.editableExtensions, editableExtensions)) &&
            (identical(other.editableMimes, editableMimes) ||
                const DeepCollectionEquality().equals(other.editableMimes, editableMimes)) &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)) &&
            (identical(other.viewableExtensions, viewableExtensions) ||
                const DeepCollectionEquality().equals(other.viewableExtensions, viewableExtensions)) &&
            (identical(other.viewableMimes, viewableMimes) ||
                const DeepCollectionEquality().equals(other.viewableMimes, viewableMimes)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(creatable) ^
      const DeepCollectionEquality().hash(editableExtensions) ^
      const DeepCollectionEquality().hash(editableMimes) ^
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(viewableExtensions) ^
      const DeepCollectionEquality().hash(viewableMimes) ^
      runtimeType.hashCode;
}

extension $EditorCapabilitiesExtension on EditorCapabilities {
  EditorCapabilities copyWith({
    List<CreatableApp>? creatable,
    List<String>? editableExtensions,
    List<String>? editableMimes,
    bool? enabled,
    List<String>? viewableExtensions,
    List<String>? viewableMimes,
  }) {
    return EditorCapabilities(
      creatable: creatable ?? this.creatable,
      editableExtensions: editableExtensions ?? this.editableExtensions,
      editableMimes: editableMimes ?? this.editableMimes,
      enabled: enabled ?? this.enabled,
      viewableExtensions: viewableExtensions ?? this.viewableExtensions,
      viewableMimes: viewableMimes ?? this.viewableMimes,
    );
  }

  EditorCapabilities copyWithWrapped({
    Wrapped<List<CreatableApp>?>? creatable,
    Wrapped<List<String>?>? editableExtensions,
    Wrapped<List<String>?>? editableMimes,
    Wrapped<bool>? enabled,
    Wrapped<List<String>?>? viewableExtensions,
    Wrapped<List<String>?>? viewableMimes,
  }) {
    return EditorCapabilities(
      creatable: (creatable != null ? creatable.value : this.creatable),
      editableExtensions: (editableExtensions != null ? editableExtensions.value : this.editableExtensions),
      editableMimes: (editableMimes != null ? editableMimes.value : this.editableMimes),
      enabled: (enabled != null ? enabled.value : this.enabled),
      viewableExtensions: (viewableExtensions != null ? viewableExtensions.value : this.viewableExtensions),
      viewableMimes: (viewableMimes != null ? viewableMimes.value : this.viewableMimes),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class EditorSession {
  const EditorSession({
    required this.accessToken,
    required this.accessTokenTtl,
    required this.editorUrl,
    required this.hostPage,
    required this.readOnly,
  });

  factory EditorSession.fromJson(Map<String, dynamic> json) => _$EditorSessionFromJson(json);

  static const toJsonFactory = _$EditorSessionToJson;
  Map<String, dynamic> toJson() => _$EditorSessionToJson(this);

  @JsonKey(name: 'accessToken', includeIfNull: false)
  final String accessToken;
  @JsonKey(name: 'accessTokenTtl', includeIfNull: false)
  final int accessTokenTtl;
  @JsonKey(name: 'editorUrl', includeIfNull: false)
  final String editorUrl;
  @JsonKey(name: 'hostPage', includeIfNull: false)
  final String hostPage;
  @JsonKey(name: 'readOnly', includeIfNull: false)
  final bool readOnly;
  static const fromJsonFactory = _$EditorSessionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EditorSession &&
            (identical(other.accessToken, accessToken) ||
                const DeepCollectionEquality().equals(other.accessToken, accessToken)) &&
            (identical(other.accessTokenTtl, accessTokenTtl) ||
                const DeepCollectionEquality().equals(other.accessTokenTtl, accessTokenTtl)) &&
            (identical(other.editorUrl, editorUrl) ||
                const DeepCollectionEquality().equals(other.editorUrl, editorUrl)) &&
            (identical(other.hostPage, hostPage) || const DeepCollectionEquality().equals(other.hostPage, hostPage)) &&
            (identical(other.readOnly, readOnly) || const DeepCollectionEquality().equals(other.readOnly, readOnly)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accessToken) ^
      const DeepCollectionEquality().hash(accessTokenTtl) ^
      const DeepCollectionEquality().hash(editorUrl) ^
      const DeepCollectionEquality().hash(hostPage) ^
      const DeepCollectionEquality().hash(readOnly) ^
      runtimeType.hashCode;
}

extension $EditorSessionExtension on EditorSession {
  EditorSession copyWith({
    String? accessToken,
    int? accessTokenTtl,
    String? editorUrl,
    String? hostPage,
    bool? readOnly,
  }) {
    return EditorSession(
      accessToken: accessToken ?? this.accessToken,
      accessTokenTtl: accessTokenTtl ?? this.accessTokenTtl,
      editorUrl: editorUrl ?? this.editorUrl,
      hostPage: hostPage ?? this.hostPage,
      readOnly: readOnly ?? this.readOnly,
    );
  }

  EditorSession copyWithWrapped({
    Wrapped<String>? accessToken,
    Wrapped<int>? accessTokenTtl,
    Wrapped<String>? editorUrl,
    Wrapped<String>? hostPage,
    Wrapped<bool>? readOnly,
  }) {
    return EditorSession(
      accessToken: (accessToken != null ? accessToken.value : this.accessToken),
      accessTokenTtl: (accessTokenTtl != null ? accessTokenTtl.value : this.accessTokenTtl),
      editorUrl: (editorUrl != null ? editorUrl.value : this.editorUrl),
      hostPage: (hostPage != null ? hostPage.value : this.hostPage),
      readOnly: (readOnly != null ? readOnly.value : this.readOnly),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class EmailPreferences {
  const EmailPreferences({
    required this.enabled,
    required this.hasEmail,
    required this.quota,
    required this.security,
    required this.shares,
  });

  factory EmailPreferences.fromJson(Map<String, dynamic> json) => _$EmailPreferencesFromJson(json);

  static const toJsonFactory = _$EmailPreferencesToJson;
  Map<String, dynamic> toJson() => _$EmailPreferencesToJson(this);

  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool enabled;
  @JsonKey(name: 'hasEmail', includeIfNull: false)
  final bool hasEmail;
  @JsonKey(name: 'quota', includeIfNull: false)
  final bool quota;
  @JsonKey(name: 'security', includeIfNull: false)
  final bool security;
  @JsonKey(name: 'shares', includeIfNull: false)
  final bool shares;
  static const fromJsonFactory = _$EmailPreferencesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EmailPreferences &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)) &&
            (identical(other.hasEmail, hasEmail) || const DeepCollectionEquality().equals(other.hasEmail, hasEmail)) &&
            (identical(other.quota, quota) || const DeepCollectionEquality().equals(other.quota, quota)) &&
            (identical(other.security, security) || const DeepCollectionEquality().equals(other.security, security)) &&
            (identical(other.shares, shares) || const DeepCollectionEquality().equals(other.shares, shares)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(hasEmail) ^
      const DeepCollectionEquality().hash(quota) ^
      const DeepCollectionEquality().hash(security) ^
      const DeepCollectionEquality().hash(shares) ^
      runtimeType.hashCode;
}

extension $EmailPreferencesExtension on EmailPreferences {
  EmailPreferences copyWith({bool? enabled, bool? hasEmail, bool? quota, bool? security, bool? shares}) {
    return EmailPreferences(
      enabled: enabled ?? this.enabled,
      hasEmail: hasEmail ?? this.hasEmail,
      quota: quota ?? this.quota,
      security: security ?? this.security,
      shares: shares ?? this.shares,
    );
  }

  EmailPreferences copyWithWrapped({
    Wrapped<bool>? enabled,
    Wrapped<bool>? hasEmail,
    Wrapped<bool>? quota,
    Wrapped<bool>? security,
    Wrapped<bool>? shares,
  }) {
    return EmailPreferences(
      enabled: (enabled != null ? enabled.value : this.enabled),
      hasEmail: (hasEmail != null ? hasEmail.value : this.hasEmail),
      quota: (quota != null ? quota.value : this.quota),
      security: (security != null ? security.value : this.security),
      shares: (shares != null ? shares.value : this.shares),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Entry {
  const Entry({
    required this.hash,
    required this.id,
    required this.isDir,
    required this.meta,
    required this.mime,
    this.mount,
    required this.mtime,
    required this.name,
    this.otherTags,
    required this.path,
    this.previewId,
    required this.previewState,
    required this.rev,
    this.shared,
    required this.size,
    this.tagIds,
  });

  factory Entry.fromJson(Map<String, dynamic> json) => _$EntryFromJson(json);

  static const toJsonFactory = _$EntryToJson;
  Map<String, dynamic> toJson() => _$EntryToJson(this);

  @JsonKey(name: 'hash', includeIfNull: false)
  final String hash;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'isDir', includeIfNull: false)
  final bool isDir;
  @JsonKey(name: 'meta', includeIfNull: false)
  final Map<String, dynamic> meta;
  @JsonKey(name: 'mime', includeIfNull: false)
  final String mime;
  @JsonKey(name: 'mount', includeIfNull: false)
  final Mount? mount;
  @JsonKey(name: 'mtime', includeIfNull: false)
  final DateTime mtime;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'otherTags', includeIfNull: false, defaultValue: <String>[])
  final List<String>? otherTags;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'previewId', includeIfNull: false)
  final String? previewId;
  @JsonKey(
    name: 'previewState',
    includeIfNull: false,
    toJson: entryPreviewStateToJson,
    fromJson: entryPreviewStateFromJson,
  )
  final enums.EntryPreviewState previewState;
  @JsonKey(name: 'rev', includeIfNull: false)
  final int rev;
  @JsonKey(name: 'shared', includeIfNull: false)
  final bool? shared;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  @JsonKey(name: 'tagIds', includeIfNull: false, defaultValue: <int>[])
  final List<int>? tagIds;
  static const fromJsonFactory = _$EntryFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Entry &&
            (identical(other.hash, hash) || const DeepCollectionEquality().equals(other.hash, hash)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.isDir, isDir) || const DeepCollectionEquality().equals(other.isDir, isDir)) &&
            (identical(other.meta, meta) || const DeepCollectionEquality().equals(other.meta, meta)) &&
            (identical(other.mime, mime) || const DeepCollectionEquality().equals(other.mime, mime)) &&
            (identical(other.mount, mount) || const DeepCollectionEquality().equals(other.mount, mount)) &&
            (identical(other.mtime, mtime) || const DeepCollectionEquality().equals(other.mtime, mtime)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.otherTags, otherTags) ||
                const DeepCollectionEquality().equals(other.otherTags, otherTags)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.previewId, previewId) ||
                const DeepCollectionEquality().equals(other.previewId, previewId)) &&
            (identical(other.previewState, previewState) ||
                const DeepCollectionEquality().equals(other.previewState, previewState)) &&
            (identical(other.rev, rev) || const DeepCollectionEquality().equals(other.rev, rev)) &&
            (identical(other.shared, shared) || const DeepCollectionEquality().equals(other.shared, shared)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.tagIds, tagIds) || const DeepCollectionEquality().equals(other.tagIds, tagIds)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(hash) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(isDir) ^
      const DeepCollectionEquality().hash(meta) ^
      const DeepCollectionEquality().hash(mime) ^
      const DeepCollectionEquality().hash(mount) ^
      const DeepCollectionEquality().hash(mtime) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(otherTags) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(previewId) ^
      const DeepCollectionEquality().hash(previewState) ^
      const DeepCollectionEquality().hash(rev) ^
      const DeepCollectionEquality().hash(shared) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(tagIds) ^
      runtimeType.hashCode;
}

extension $EntryExtension on Entry {
  Entry copyWith({
    String? hash,
    int? id,
    bool? isDir,
    Map<String, dynamic>? meta,
    String? mime,
    Mount? mount,
    DateTime? mtime,
    String? name,
    List<String>? otherTags,
    String? path,
    String? previewId,
    enums.EntryPreviewState? previewState,
    int? rev,
    bool? shared,
    int? size,
    List<int>? tagIds,
  }) {
    return Entry(
      hash: hash ?? this.hash,
      id: id ?? this.id,
      isDir: isDir ?? this.isDir,
      meta: meta ?? this.meta,
      mime: mime ?? this.mime,
      mount: mount ?? this.mount,
      mtime: mtime ?? this.mtime,
      name: name ?? this.name,
      otherTags: otherTags ?? this.otherTags,
      path: path ?? this.path,
      previewId: previewId ?? this.previewId,
      previewState: previewState ?? this.previewState,
      rev: rev ?? this.rev,
      shared: shared ?? this.shared,
      size: size ?? this.size,
      tagIds: tagIds ?? this.tagIds,
    );
  }

  Entry copyWithWrapped({
    Wrapped<String>? hash,
    Wrapped<int>? id,
    Wrapped<bool>? isDir,
    Wrapped<Map<String, dynamic>>? meta,
    Wrapped<String>? mime,
    Wrapped<Mount?>? mount,
    Wrapped<DateTime>? mtime,
    Wrapped<String>? name,
    Wrapped<List<String>?>? otherTags,
    Wrapped<String>? path,
    Wrapped<String?>? previewId,
    Wrapped<enums.EntryPreviewState>? previewState,
    Wrapped<int>? rev,
    Wrapped<bool?>? shared,
    Wrapped<int>? size,
    Wrapped<List<int>?>? tagIds,
  }) {
    return Entry(
      hash: (hash != null ? hash.value : this.hash),
      id: (id != null ? id.value : this.id),
      isDir: (isDir != null ? isDir.value : this.isDir),
      meta: (meta != null ? meta.value : this.meta),
      mime: (mime != null ? mime.value : this.mime),
      mount: (mount != null ? mount.value : this.mount),
      mtime: (mtime != null ? mtime.value : this.mtime),
      name: (name != null ? name.value : this.name),
      otherTags: (otherTags != null ? otherTags.value : this.otherTags),
      path: (path != null ? path.value : this.path),
      previewId: (previewId != null ? previewId.value : this.previewId),
      previewState: (previewState != null ? previewState.value : this.previewState),
      rev: (rev != null ? rev.value : this.rev),
      shared: (shared != null ? shared.value : this.shared),
      size: (size != null ? size.value : this.size),
      tagIds: (tagIds != null ? tagIds.value : this.tagIds),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ErrorDetail {
  const ErrorDetail({required this.code, required this.message});

  factory ErrorDetail.fromJson(Map<String, dynamic> json) => _$ErrorDetailFromJson(json);

  static const toJsonFactory = _$ErrorDetailToJson;
  Map<String, dynamic> toJson() => _$ErrorDetailToJson(this);

  @JsonKey(name: 'code', includeIfNull: false)
  final String code;
  @JsonKey(name: 'message', includeIfNull: false)
  final String message;
  static const fromJsonFactory = _$ErrorDetailFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ErrorDetail &&
            (identical(other.code, code) || const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.message, message) || const DeepCollectionEquality().equals(other.message, message)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^ const DeepCollectionEquality().hash(message) ^ runtimeType.hashCode;
}

extension $ErrorDetailExtension on ErrorDetail {
  ErrorDetail copyWith({String? code, String? message}) {
    return ErrorDetail(code: code ?? this.code, message: message ?? this.message);
  }

  ErrorDetail copyWithWrapped({Wrapped<String>? code, Wrapped<String>? message}) {
    return ErrorDetail(
      code: (code != null ? code.value : this.code),
      message: (message != null ? message.value : this.message),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ErrorResponse {
  const ErrorResponse({this.current, required this.error});

  factory ErrorResponse.fromJson(Map<String, dynamic> json) => _$ErrorResponseFromJson(json);

  static const toJsonFactory = _$ErrorResponseToJson;
  Map<String, dynamic> toJson() => _$ErrorResponseToJson(this);

  @JsonKey(name: 'current', includeIfNull: false)
  final dynamic current;
  @JsonKey(name: 'error', includeIfNull: false)
  final ErrorDetail error;
  static const fromJsonFactory = _$ErrorResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ErrorResponse &&
            (identical(other.current, current) || const DeepCollectionEquality().equals(other.current, current)) &&
            (identical(other.error, error) || const DeepCollectionEquality().equals(other.error, error)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(current) ^ const DeepCollectionEquality().hash(error) ^ runtimeType.hashCode;
}

extension $ErrorResponseExtension on ErrorResponse {
  ErrorResponse copyWith({dynamic current, ErrorDetail? error}) {
    return ErrorResponse(current: current ?? this.current, error: error ?? this.error);
  }

  ErrorResponse copyWithWrapped({Wrapped<dynamic>? current, Wrapped<ErrorDetail>? error}) {
    return ErrorResponse(
      current: (current != null ? current.value : this.current),
      error: (error != null ? error.value : this.error),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Event {
  const Event({
    this.alarms,
    required this.allDay,
    this.attendees,
    required this.busyOnly,
    required this.calendarId,
    this.categories,
    this.description,
    required this.end,
    required this.etag,
    this.exceptionDates,
    required this.id,
    this.location,
    this.organizer,
    required this.$override,
    this.recurrenceId,
    required this.recurring,
    this.rrule,
    required this.sequence,
    required this.showAs,
    required this.start,
    required this.status,
    required this.summary,
    this.timezone,
    required this.uid,
    required this.updatedAt,
    this.url,
  });

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);

  static const toJsonFactory = _$EventToJson;
  Map<String, dynamic> toJson() => _$EventToJson(this);

  @JsonKey(name: 'alarms', includeIfNull: false, defaultValue: <Alarm>[])
  final List<Alarm>? alarms;
  @JsonKey(name: 'allDay', includeIfNull: false)
  final bool allDay;
  @JsonKey(name: 'attendees', includeIfNull: false, defaultValue: <Attendee>[])
  final List<Attendee>? attendees;
  @JsonKey(name: 'busyOnly', includeIfNull: false)
  final bool busyOnly;
  @JsonKey(name: 'calendarId', includeIfNull: false)
  final int calendarId;
  @JsonKey(name: 'categories', includeIfNull: false, defaultValue: <String>[])
  final List<String>? categories;
  @JsonKey(name: 'description', includeIfNull: false)
  final String? description;
  @JsonKey(name: 'end', includeIfNull: false)
  final DateTime end;
  @JsonKey(name: 'etag', includeIfNull: false)
  final String etag;
  @JsonKey(name: 'exceptionDates', includeIfNull: false, defaultValue: <String>[])
  final List<String>? exceptionDates;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'location', includeIfNull: false)
  final String? location;
  @JsonKey(name: 'organizer', includeIfNull: false)
  final Person? organizer;
  @JsonKey(name: 'override', includeIfNull: false)
  final bool $override;
  @JsonKey(name: 'recurrenceId', includeIfNull: false)
  final String? recurrenceId;
  @JsonKey(name: 'recurring', includeIfNull: false)
  final bool recurring;
  @JsonKey(name: 'rrule', includeIfNull: false)
  final String? rrule;
  @JsonKey(name: 'sequence', includeIfNull: false)
  final int sequence;
  @JsonKey(name: 'showAs', includeIfNull: false, toJson: eventShowAsToJson, fromJson: eventShowAsFromJson)
  final enums.EventShowAs showAs;
  @JsonKey(name: 'start', includeIfNull: false)
  final DateTime start;
  @JsonKey(name: 'status', includeIfNull: false)
  final String status;
  @JsonKey(name: 'summary', includeIfNull: false)
  final String summary;
  @JsonKey(name: 'timezone', includeIfNull: false)
  final String? timezone;
  @JsonKey(name: 'uid', includeIfNull: false)
  final String uid;
  @JsonKey(name: 'updatedAt', includeIfNull: false)
  final DateTime updatedAt;
  @JsonKey(name: 'url', includeIfNull: false)
  final String? url;
  static const fromJsonFactory = _$EventFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Event &&
            (identical(other.alarms, alarms) || const DeepCollectionEquality().equals(other.alarms, alarms)) &&
            (identical(other.allDay, allDay) || const DeepCollectionEquality().equals(other.allDay, allDay)) &&
            (identical(other.attendees, attendees) ||
                const DeepCollectionEquality().equals(other.attendees, attendees)) &&
            (identical(other.busyOnly, busyOnly) || const DeepCollectionEquality().equals(other.busyOnly, busyOnly)) &&
            (identical(other.calendarId, calendarId) ||
                const DeepCollectionEquality().equals(other.calendarId, calendarId)) &&
            (identical(other.categories, categories) ||
                const DeepCollectionEquality().equals(other.categories, categories)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(other.description, description)) &&
            (identical(other.end, end) || const DeepCollectionEquality().equals(other.end, end)) &&
            (identical(other.etag, etag) || const DeepCollectionEquality().equals(other.etag, etag)) &&
            (identical(other.exceptionDates, exceptionDates) ||
                const DeepCollectionEquality().equals(other.exceptionDates, exceptionDates)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.location, location) || const DeepCollectionEquality().equals(other.location, location)) &&
            (identical(other.organizer, organizer) ||
                const DeepCollectionEquality().equals(other.organizer, organizer)) &&
            (identical(other.$override, $override) ||
                const DeepCollectionEquality().equals(other.$override, $override)) &&
            (identical(other.recurrenceId, recurrenceId) ||
                const DeepCollectionEquality().equals(other.recurrenceId, recurrenceId)) &&
            (identical(other.recurring, recurring) ||
                const DeepCollectionEquality().equals(other.recurring, recurring)) &&
            (identical(other.rrule, rrule) || const DeepCollectionEquality().equals(other.rrule, rrule)) &&
            (identical(other.sequence, sequence) || const DeepCollectionEquality().equals(other.sequence, sequence)) &&
            (identical(other.showAs, showAs) || const DeepCollectionEquality().equals(other.showAs, showAs)) &&
            (identical(other.start, start) || const DeepCollectionEquality().equals(other.start, start)) &&
            (identical(other.status, status) || const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.summary, summary) || const DeepCollectionEquality().equals(other.summary, summary)) &&
            (identical(other.timezone, timezone) || const DeepCollectionEquality().equals(other.timezone, timezone)) &&
            (identical(other.uid, uid) || const DeepCollectionEquality().equals(other.uid, uid)) &&
            (identical(other.updatedAt, updatedAt) ||
                const DeepCollectionEquality().equals(other.updatedAt, updatedAt)) &&
            (identical(other.url, url) || const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(alarms) ^
      const DeepCollectionEquality().hash(allDay) ^
      const DeepCollectionEquality().hash(attendees) ^
      const DeepCollectionEquality().hash(busyOnly) ^
      const DeepCollectionEquality().hash(calendarId) ^
      const DeepCollectionEquality().hash(categories) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(end) ^
      const DeepCollectionEquality().hash(etag) ^
      const DeepCollectionEquality().hash(exceptionDates) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(organizer) ^
      const DeepCollectionEquality().hash($override) ^
      const DeepCollectionEquality().hash(recurrenceId) ^
      const DeepCollectionEquality().hash(recurring) ^
      const DeepCollectionEquality().hash(rrule) ^
      const DeepCollectionEquality().hash(sequence) ^
      const DeepCollectionEquality().hash(showAs) ^
      const DeepCollectionEquality().hash(start) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(summary) ^
      const DeepCollectionEquality().hash(timezone) ^
      const DeepCollectionEquality().hash(uid) ^
      const DeepCollectionEquality().hash(updatedAt) ^
      const DeepCollectionEquality().hash(url) ^
      runtimeType.hashCode;
}

extension $EventExtension on Event {
  Event copyWith({
    List<Alarm>? alarms,
    bool? allDay,
    List<Attendee>? attendees,
    bool? busyOnly,
    int? calendarId,
    List<String>? categories,
    String? description,
    DateTime? end,
    String? etag,
    List<String>? exceptionDates,
    int? id,
    String? location,
    Person? organizer,
    bool? $override,
    String? recurrenceId,
    bool? recurring,
    String? rrule,
    int? sequence,
    enums.EventShowAs? showAs,
    DateTime? start,
    String? status,
    String? summary,
    String? timezone,
    String? uid,
    DateTime? updatedAt,
    String? url,
  }) {
    return Event(
      alarms: alarms ?? this.alarms,
      allDay: allDay ?? this.allDay,
      attendees: attendees ?? this.attendees,
      busyOnly: busyOnly ?? this.busyOnly,
      calendarId: calendarId ?? this.calendarId,
      categories: categories ?? this.categories,
      description: description ?? this.description,
      end: end ?? this.end,
      etag: etag ?? this.etag,
      exceptionDates: exceptionDates ?? this.exceptionDates,
      id: id ?? this.id,
      location: location ?? this.location,
      organizer: organizer ?? this.organizer,
      $override: $override ?? this.$override,
      recurrenceId: recurrenceId ?? this.recurrenceId,
      recurring: recurring ?? this.recurring,
      rrule: rrule ?? this.rrule,
      sequence: sequence ?? this.sequence,
      showAs: showAs ?? this.showAs,
      start: start ?? this.start,
      status: status ?? this.status,
      summary: summary ?? this.summary,
      timezone: timezone ?? this.timezone,
      uid: uid ?? this.uid,
      updatedAt: updatedAt ?? this.updatedAt,
      url: url ?? this.url,
    );
  }

  Event copyWithWrapped({
    Wrapped<List<Alarm>?>? alarms,
    Wrapped<bool>? allDay,
    Wrapped<List<Attendee>?>? attendees,
    Wrapped<bool>? busyOnly,
    Wrapped<int>? calendarId,
    Wrapped<List<String>?>? categories,
    Wrapped<String?>? description,
    Wrapped<DateTime>? end,
    Wrapped<String>? etag,
    Wrapped<List<String>?>? exceptionDates,
    Wrapped<int>? id,
    Wrapped<String?>? location,
    Wrapped<Person?>? organizer,
    Wrapped<bool>? $override,
    Wrapped<String?>? recurrenceId,
    Wrapped<bool>? recurring,
    Wrapped<String?>? rrule,
    Wrapped<int>? sequence,
    Wrapped<enums.EventShowAs>? showAs,
    Wrapped<DateTime>? start,
    Wrapped<String>? status,
    Wrapped<String>? summary,
    Wrapped<String?>? timezone,
    Wrapped<String>? uid,
    Wrapped<DateTime>? updatedAt,
    Wrapped<String?>? url,
  }) {
    return Event(
      alarms: (alarms != null ? alarms.value : this.alarms),
      allDay: (allDay != null ? allDay.value : this.allDay),
      attendees: (attendees != null ? attendees.value : this.attendees),
      busyOnly: (busyOnly != null ? busyOnly.value : this.busyOnly),
      calendarId: (calendarId != null ? calendarId.value : this.calendarId),
      categories: (categories != null ? categories.value : this.categories),
      description: (description != null ? description.value : this.description),
      end: (end != null ? end.value : this.end),
      etag: (etag != null ? etag.value : this.etag),
      exceptionDates: (exceptionDates != null ? exceptionDates.value : this.exceptionDates),
      id: (id != null ? id.value : this.id),
      location: (location != null ? location.value : this.location),
      organizer: (organizer != null ? organizer.value : this.organizer),
      $override: ($override != null ? $override.value : this.$override),
      recurrenceId: (recurrenceId != null ? recurrenceId.value : this.recurrenceId),
      recurring: (recurring != null ? recurring.value : this.recurring),
      rrule: (rrule != null ? rrule.value : this.rrule),
      sequence: (sequence != null ? sequence.value : this.sequence),
      showAs: (showAs != null ? showAs.value : this.showAs),
      start: (start != null ? start.value : this.start),
      status: (status != null ? status.value : this.status),
      summary: (summary != null ? summary.value : this.summary),
      timezone: (timezone != null ? timezone.value : this.timezone),
      uid: (uid != null ? uid.value : this.uid),
      updatedAt: (updatedAt != null ? updatedAt.value : this.updatedAt),
      url: (url != null ? url.value : this.url),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class EventDetails {
  const EventDetails({
    this.alarms,
    required this.allDay,
    this.attendees,
    required this.busyOnly,
    required this.calendarId,
    this.categories,
    this.description,
    required this.end,
    required this.etag,
    this.exceptionDates,
    required this.id,
    this.location,
    this.organizer,
    required this.$override,
    this.overrides,
    this.recurrenceId,
    required this.recurring,
    this.rrule,
    required this.sequence,
    required this.showAs,
    required this.start,
    required this.status,
    required this.summary,
    this.timezone,
    required this.uid,
    required this.updatedAt,
    this.url,
  });

  factory EventDetails.fromJson(Map<String, dynamic> json) => _$EventDetailsFromJson(json);

  static const toJsonFactory = _$EventDetailsToJson;
  Map<String, dynamic> toJson() => _$EventDetailsToJson(this);

  @JsonKey(name: 'alarms', includeIfNull: false, defaultValue: <Alarm>[])
  final List<Alarm>? alarms;
  @JsonKey(name: 'allDay', includeIfNull: false)
  final bool allDay;
  @JsonKey(name: 'attendees', includeIfNull: false, defaultValue: <Attendee>[])
  final List<Attendee>? attendees;
  @JsonKey(name: 'busyOnly', includeIfNull: false)
  final bool busyOnly;
  @JsonKey(name: 'calendarId', includeIfNull: false)
  final int calendarId;
  @JsonKey(name: 'categories', includeIfNull: false, defaultValue: <String>[])
  final List<String>? categories;
  @JsonKey(name: 'description', includeIfNull: false)
  final String? description;
  @JsonKey(name: 'end', includeIfNull: false)
  final DateTime end;
  @JsonKey(name: 'etag', includeIfNull: false)
  final String etag;
  @JsonKey(name: 'exceptionDates', includeIfNull: false, defaultValue: <String>[])
  final List<String>? exceptionDates;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'location', includeIfNull: false)
  final String? location;
  @JsonKey(name: 'organizer', includeIfNull: false)
  final Person? organizer;
  @JsonKey(name: 'override', includeIfNull: false)
  final bool $override;
  @JsonKey(name: 'overrides', includeIfNull: false, defaultValue: <Event>[])
  final List<Event>? overrides;
  @JsonKey(name: 'recurrenceId', includeIfNull: false)
  final String? recurrenceId;
  @JsonKey(name: 'recurring', includeIfNull: false)
  final bool recurring;
  @JsonKey(name: 'rrule', includeIfNull: false)
  final String? rrule;
  @JsonKey(name: 'sequence', includeIfNull: false)
  final int sequence;
  @JsonKey(name: 'showAs', includeIfNull: false, toJson: eventDetailsShowAsToJson, fromJson: eventDetailsShowAsFromJson)
  final enums.EventDetailsShowAs showAs;
  @JsonKey(name: 'start', includeIfNull: false)
  final DateTime start;
  @JsonKey(name: 'status', includeIfNull: false)
  final String status;
  @JsonKey(name: 'summary', includeIfNull: false)
  final String summary;
  @JsonKey(name: 'timezone', includeIfNull: false)
  final String? timezone;
  @JsonKey(name: 'uid', includeIfNull: false)
  final String uid;
  @JsonKey(name: 'updatedAt', includeIfNull: false)
  final DateTime updatedAt;
  @JsonKey(name: 'url', includeIfNull: false)
  final String? url;
  static const fromJsonFactory = _$EventDetailsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EventDetails &&
            (identical(other.alarms, alarms) || const DeepCollectionEquality().equals(other.alarms, alarms)) &&
            (identical(other.allDay, allDay) || const DeepCollectionEquality().equals(other.allDay, allDay)) &&
            (identical(other.attendees, attendees) ||
                const DeepCollectionEquality().equals(other.attendees, attendees)) &&
            (identical(other.busyOnly, busyOnly) || const DeepCollectionEquality().equals(other.busyOnly, busyOnly)) &&
            (identical(other.calendarId, calendarId) ||
                const DeepCollectionEquality().equals(other.calendarId, calendarId)) &&
            (identical(other.categories, categories) ||
                const DeepCollectionEquality().equals(other.categories, categories)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(other.description, description)) &&
            (identical(other.end, end) || const DeepCollectionEquality().equals(other.end, end)) &&
            (identical(other.etag, etag) || const DeepCollectionEquality().equals(other.etag, etag)) &&
            (identical(other.exceptionDates, exceptionDates) ||
                const DeepCollectionEquality().equals(other.exceptionDates, exceptionDates)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.location, location) || const DeepCollectionEquality().equals(other.location, location)) &&
            (identical(other.organizer, organizer) ||
                const DeepCollectionEquality().equals(other.organizer, organizer)) &&
            (identical(other.$override, $override) ||
                const DeepCollectionEquality().equals(other.$override, $override)) &&
            (identical(other.overrides, overrides) ||
                const DeepCollectionEquality().equals(other.overrides, overrides)) &&
            (identical(other.recurrenceId, recurrenceId) ||
                const DeepCollectionEquality().equals(other.recurrenceId, recurrenceId)) &&
            (identical(other.recurring, recurring) ||
                const DeepCollectionEquality().equals(other.recurring, recurring)) &&
            (identical(other.rrule, rrule) || const DeepCollectionEquality().equals(other.rrule, rrule)) &&
            (identical(other.sequence, sequence) || const DeepCollectionEquality().equals(other.sequence, sequence)) &&
            (identical(other.showAs, showAs) || const DeepCollectionEquality().equals(other.showAs, showAs)) &&
            (identical(other.start, start) || const DeepCollectionEquality().equals(other.start, start)) &&
            (identical(other.status, status) || const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.summary, summary) || const DeepCollectionEquality().equals(other.summary, summary)) &&
            (identical(other.timezone, timezone) || const DeepCollectionEquality().equals(other.timezone, timezone)) &&
            (identical(other.uid, uid) || const DeepCollectionEquality().equals(other.uid, uid)) &&
            (identical(other.updatedAt, updatedAt) ||
                const DeepCollectionEquality().equals(other.updatedAt, updatedAt)) &&
            (identical(other.url, url) || const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(alarms) ^
      const DeepCollectionEquality().hash(allDay) ^
      const DeepCollectionEquality().hash(attendees) ^
      const DeepCollectionEquality().hash(busyOnly) ^
      const DeepCollectionEquality().hash(calendarId) ^
      const DeepCollectionEquality().hash(categories) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(end) ^
      const DeepCollectionEquality().hash(etag) ^
      const DeepCollectionEquality().hash(exceptionDates) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(organizer) ^
      const DeepCollectionEquality().hash($override) ^
      const DeepCollectionEquality().hash(overrides) ^
      const DeepCollectionEquality().hash(recurrenceId) ^
      const DeepCollectionEquality().hash(recurring) ^
      const DeepCollectionEquality().hash(rrule) ^
      const DeepCollectionEquality().hash(sequence) ^
      const DeepCollectionEquality().hash(showAs) ^
      const DeepCollectionEquality().hash(start) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(summary) ^
      const DeepCollectionEquality().hash(timezone) ^
      const DeepCollectionEquality().hash(uid) ^
      const DeepCollectionEquality().hash(updatedAt) ^
      const DeepCollectionEquality().hash(url) ^
      runtimeType.hashCode;
}

extension $EventDetailsExtension on EventDetails {
  EventDetails copyWith({
    List<Alarm>? alarms,
    bool? allDay,
    List<Attendee>? attendees,
    bool? busyOnly,
    int? calendarId,
    List<String>? categories,
    String? description,
    DateTime? end,
    String? etag,
    List<String>? exceptionDates,
    int? id,
    String? location,
    Person? organizer,
    bool? $override,
    List<Event>? overrides,
    String? recurrenceId,
    bool? recurring,
    String? rrule,
    int? sequence,
    enums.EventDetailsShowAs? showAs,
    DateTime? start,
    String? status,
    String? summary,
    String? timezone,
    String? uid,
    DateTime? updatedAt,
    String? url,
  }) {
    return EventDetails(
      alarms: alarms ?? this.alarms,
      allDay: allDay ?? this.allDay,
      attendees: attendees ?? this.attendees,
      busyOnly: busyOnly ?? this.busyOnly,
      calendarId: calendarId ?? this.calendarId,
      categories: categories ?? this.categories,
      description: description ?? this.description,
      end: end ?? this.end,
      etag: etag ?? this.etag,
      exceptionDates: exceptionDates ?? this.exceptionDates,
      id: id ?? this.id,
      location: location ?? this.location,
      organizer: organizer ?? this.organizer,
      $override: $override ?? this.$override,
      overrides: overrides ?? this.overrides,
      recurrenceId: recurrenceId ?? this.recurrenceId,
      recurring: recurring ?? this.recurring,
      rrule: rrule ?? this.rrule,
      sequence: sequence ?? this.sequence,
      showAs: showAs ?? this.showAs,
      start: start ?? this.start,
      status: status ?? this.status,
      summary: summary ?? this.summary,
      timezone: timezone ?? this.timezone,
      uid: uid ?? this.uid,
      updatedAt: updatedAt ?? this.updatedAt,
      url: url ?? this.url,
    );
  }

  EventDetails copyWithWrapped({
    Wrapped<List<Alarm>?>? alarms,
    Wrapped<bool>? allDay,
    Wrapped<List<Attendee>?>? attendees,
    Wrapped<bool>? busyOnly,
    Wrapped<int>? calendarId,
    Wrapped<List<String>?>? categories,
    Wrapped<String?>? description,
    Wrapped<DateTime>? end,
    Wrapped<String>? etag,
    Wrapped<List<String>?>? exceptionDates,
    Wrapped<int>? id,
    Wrapped<String?>? location,
    Wrapped<Person?>? organizer,
    Wrapped<bool>? $override,
    Wrapped<List<Event>?>? overrides,
    Wrapped<String?>? recurrenceId,
    Wrapped<bool>? recurring,
    Wrapped<String?>? rrule,
    Wrapped<int>? sequence,
    Wrapped<enums.EventDetailsShowAs>? showAs,
    Wrapped<DateTime>? start,
    Wrapped<String>? status,
    Wrapped<String>? summary,
    Wrapped<String?>? timezone,
    Wrapped<String>? uid,
    Wrapped<DateTime>? updatedAt,
    Wrapped<String?>? url,
  }) {
    return EventDetails(
      alarms: (alarms != null ? alarms.value : this.alarms),
      allDay: (allDay != null ? allDay.value : this.allDay),
      attendees: (attendees != null ? attendees.value : this.attendees),
      busyOnly: (busyOnly != null ? busyOnly.value : this.busyOnly),
      calendarId: (calendarId != null ? calendarId.value : this.calendarId),
      categories: (categories != null ? categories.value : this.categories),
      description: (description != null ? description.value : this.description),
      end: (end != null ? end.value : this.end),
      etag: (etag != null ? etag.value : this.etag),
      exceptionDates: (exceptionDates != null ? exceptionDates.value : this.exceptionDates),
      id: (id != null ? id.value : this.id),
      location: (location != null ? location.value : this.location),
      organizer: (organizer != null ? organizer.value : this.organizer),
      $override: ($override != null ? $override.value : this.$override),
      overrides: (overrides != null ? overrides.value : this.overrides),
      recurrenceId: (recurrenceId != null ? recurrenceId.value : this.recurrenceId),
      recurring: (recurring != null ? recurring.value : this.recurring),
      rrule: (rrule != null ? rrule.value : this.rrule),
      sequence: (sequence != null ? sequence.value : this.sequence),
      showAs: (showAs != null ? showAs.value : this.showAs),
      start: (start != null ? start.value : this.start),
      status: (status != null ? status.value : this.status),
      summary: (summary != null ? summary.value : this.summary),
      timezone: (timezone != null ? timezone.value : this.timezone),
      uid: (uid != null ? uid.value : this.uid),
      updatedAt: (updatedAt != null ? updatedAt.value : this.updatedAt),
      url: (url != null ? url.value : this.url),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class EventInput {
  const EventInput({
    this.alarms,
    this.allDay,
    this.attendees,
    this.categories,
    this.description,
    this.end,
    this.location,
    this.rrule,
    this.showAs,
    required this.start,
    this.status,
    required this.summary,
    this.timezone,
    this.uid,
    this.url,
  });

  factory EventInput.fromJson(Map<String, dynamic> json) => _$EventInputFromJson(json);

  static const toJsonFactory = _$EventInputToJson;
  Map<String, dynamic> toJson() => _$EventInputToJson(this);

  @JsonKey(name: 'alarms', includeIfNull: false, defaultValue: <Alarm>[])
  final List<Alarm>? alarms;
  @JsonKey(name: 'allDay', includeIfNull: false)
  final bool? allDay;
  @JsonKey(name: 'attendees', includeIfNull: false, defaultValue: <AttendeeInput>[])
  final List<AttendeeInput>? attendees;
  @JsonKey(name: 'categories', includeIfNull: false, defaultValue: <String>[])
  final List<String>? categories;
  @JsonKey(name: 'description', includeIfNull: false)
  final String? description;
  @JsonKey(name: 'end', includeIfNull: false)
  final DateTime? end;
  @JsonKey(name: 'location', includeIfNull: false)
  final String? location;
  @JsonKey(name: 'rrule', includeIfNull: false)
  final String? rrule;
  @JsonKey(
    name: 'showAs',
    includeIfNull: false,
    toJson: eventInputShowAsNullableToJson,
    fromJson: eventInputShowAsNullableFromJson,
  )
  final enums.EventInputShowAs? showAs;
  @JsonKey(name: 'start', includeIfNull: false)
  final DateTime start;
  @JsonKey(name: 'status', includeIfNull: false)
  final String? status;
  @JsonKey(name: 'summary', includeIfNull: false)
  final String summary;
  @JsonKey(name: 'timezone', includeIfNull: false)
  final String? timezone;
  @JsonKey(name: 'uid', includeIfNull: false)
  final String? uid;
  @JsonKey(name: 'url', includeIfNull: false)
  final String? url;
  static const fromJsonFactory = _$EventInputFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EventInput &&
            (identical(other.alarms, alarms) || const DeepCollectionEquality().equals(other.alarms, alarms)) &&
            (identical(other.allDay, allDay) || const DeepCollectionEquality().equals(other.allDay, allDay)) &&
            (identical(other.attendees, attendees) ||
                const DeepCollectionEquality().equals(other.attendees, attendees)) &&
            (identical(other.categories, categories) ||
                const DeepCollectionEquality().equals(other.categories, categories)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(other.description, description)) &&
            (identical(other.end, end) || const DeepCollectionEquality().equals(other.end, end)) &&
            (identical(other.location, location) || const DeepCollectionEquality().equals(other.location, location)) &&
            (identical(other.rrule, rrule) || const DeepCollectionEquality().equals(other.rrule, rrule)) &&
            (identical(other.showAs, showAs) || const DeepCollectionEquality().equals(other.showAs, showAs)) &&
            (identical(other.start, start) || const DeepCollectionEquality().equals(other.start, start)) &&
            (identical(other.status, status) || const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.summary, summary) || const DeepCollectionEquality().equals(other.summary, summary)) &&
            (identical(other.timezone, timezone) || const DeepCollectionEquality().equals(other.timezone, timezone)) &&
            (identical(other.uid, uid) || const DeepCollectionEquality().equals(other.uid, uid)) &&
            (identical(other.url, url) || const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(alarms) ^
      const DeepCollectionEquality().hash(allDay) ^
      const DeepCollectionEquality().hash(attendees) ^
      const DeepCollectionEquality().hash(categories) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(end) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(rrule) ^
      const DeepCollectionEquality().hash(showAs) ^
      const DeepCollectionEquality().hash(start) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(summary) ^
      const DeepCollectionEquality().hash(timezone) ^
      const DeepCollectionEquality().hash(uid) ^
      const DeepCollectionEquality().hash(url) ^
      runtimeType.hashCode;
}

extension $EventInputExtension on EventInput {
  EventInput copyWith({
    List<Alarm>? alarms,
    bool? allDay,
    List<AttendeeInput>? attendees,
    List<String>? categories,
    String? description,
    DateTime? end,
    String? location,
    String? rrule,
    enums.EventInputShowAs? showAs,
    DateTime? start,
    String? status,
    String? summary,
    String? timezone,
    String? uid,
    String? url,
  }) {
    return EventInput(
      alarms: alarms ?? this.alarms,
      allDay: allDay ?? this.allDay,
      attendees: attendees ?? this.attendees,
      categories: categories ?? this.categories,
      description: description ?? this.description,
      end: end ?? this.end,
      location: location ?? this.location,
      rrule: rrule ?? this.rrule,
      showAs: showAs ?? this.showAs,
      start: start ?? this.start,
      status: status ?? this.status,
      summary: summary ?? this.summary,
      timezone: timezone ?? this.timezone,
      uid: uid ?? this.uid,
      url: url ?? this.url,
    );
  }

  EventInput copyWithWrapped({
    Wrapped<List<Alarm>?>? alarms,
    Wrapped<bool?>? allDay,
    Wrapped<List<AttendeeInput>?>? attendees,
    Wrapped<List<String>?>? categories,
    Wrapped<String?>? description,
    Wrapped<DateTime?>? end,
    Wrapped<String?>? location,
    Wrapped<String?>? rrule,
    Wrapped<enums.EventInputShowAs?>? showAs,
    Wrapped<DateTime>? start,
    Wrapped<String?>? status,
    Wrapped<String>? summary,
    Wrapped<String?>? timezone,
    Wrapped<String?>? uid,
    Wrapped<String?>? url,
  }) {
    return EventInput(
      alarms: (alarms != null ? alarms.value : this.alarms),
      allDay: (allDay != null ? allDay.value : this.allDay),
      attendees: (attendees != null ? attendees.value : this.attendees),
      categories: (categories != null ? categories.value : this.categories),
      description: (description != null ? description.value : this.description),
      end: (end != null ? end.value : this.end),
      location: (location != null ? location.value : this.location),
      rrule: (rrule != null ? rrule.value : this.rrule),
      showAs: (showAs != null ? showAs.value : this.showAs),
      start: (start != null ? start.value : this.start),
      status: (status != null ? status.value : this.status),
      summary: (summary != null ? summary.value : this.summary),
      timezone: (timezone != null ? timezone.value : this.timezone),
      uid: (uid != null ? uid.value : this.uid),
      url: (url != null ? url.value : this.url),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class EventMatch {
  const EventMatch({required this.event, this.summaryMatches, required this.upcoming});

  factory EventMatch.fromJson(Map<String, dynamic> json) => _$EventMatchFromJson(json);

  static const toJsonFactory = _$EventMatchToJson;
  Map<String, dynamic> toJson() => _$EventMatchToJson(this);

  @JsonKey(name: 'event', includeIfNull: false)
  final Event event;
  @JsonKey(name: 'summaryMatches', includeIfNull: false, defaultValue: <TextSpan>[])
  final List<TextSpan>? summaryMatches;
  @JsonKey(name: 'upcoming', includeIfNull: false)
  final bool upcoming;
  static const fromJsonFactory = _$EventMatchFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EventMatch &&
            (identical(other.event, event) || const DeepCollectionEquality().equals(other.event, event)) &&
            (identical(other.summaryMatches, summaryMatches) ||
                const DeepCollectionEquality().equals(other.summaryMatches, summaryMatches)) &&
            (identical(other.upcoming, upcoming) || const DeepCollectionEquality().equals(other.upcoming, upcoming)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(event) ^
      const DeepCollectionEquality().hash(summaryMatches) ^
      const DeepCollectionEquality().hash(upcoming) ^
      runtimeType.hashCode;
}

extension $EventMatchExtension on EventMatch {
  EventMatch copyWith({Event? event, List<TextSpan>? summaryMatches, bool? upcoming}) {
    return EventMatch(
      event: event ?? this.event,
      summaryMatches: summaryMatches ?? this.summaryMatches,
      upcoming: upcoming ?? this.upcoming,
    );
  }

  EventMatch copyWithWrapped({
    Wrapped<Event>? event,
    Wrapped<List<TextSpan>?>? summaryMatches,
    Wrapped<bool>? upcoming,
  }) {
    return EventMatch(
      event: (event != null ? event.value : this.event),
      summaryMatches: (summaryMatches != null ? summaryMatches.value : this.summaryMatches),
      upcoming: (upcoming != null ? upcoming.value : this.upcoming),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class EventMessage {
  const EventMessage({
    this.calendar,
    this.code,
    this.dirs,
    this.entry,
    this.loginRequest,
    this.message,
    this.notification,
    this.reminder,
    this.status,
    this.transfer,
    this.transfers,
    required this.type,
    this.user,
    required this.userId,
  });

  factory EventMessage.fromJson(Map<String, dynamic> json) => _$EventMessageFromJson(json);

  static const toJsonFactory = _$EventMessageToJson;
  Map<String, dynamic> toJson() => _$EventMessageToJson(this);

  @JsonKey(name: 'calendar', includeIfNull: false)
  final CalendarUpdate? calendar;
  @JsonKey(name: 'code', includeIfNull: false)
  final String? code;
  @JsonKey(name: 'dirs', includeIfNull: false, defaultValue: <String>[])
  final List<String>? dirs;
  @JsonKey(name: 'entry', includeIfNull: false)
  final LogEntry? entry;
  @JsonKey(name: 'loginRequest', includeIfNull: false)
  final LoginRequest? loginRequest;
  @JsonKey(name: 'message', includeIfNull: false)
  final String? message;
  @JsonKey(name: 'notification', includeIfNull: false)
  final Notification? notification;
  @JsonKey(name: 'reminder', includeIfNull: false)
  final CalendarReminder? reminder;
  @JsonKey(
    name: 'status',
    includeIfNull: false,
    toJson: eventMessageStatusNullableToJson,
    fromJson: eventMessageStatusNullableFromJson,
  )
  final enums.EventMessageStatus? status;
  @JsonKey(name: 'transfer', includeIfNull: false)
  final LiveTransfer? transfer;
  @JsonKey(name: 'transfers', includeIfNull: false, defaultValue: <LiveTransfer>[])
  final List<LiveTransfer>? transfers;
  @JsonKey(name: 'type', includeIfNull: false, toJson: eventMessageTypeToJson, fromJson: eventMessageTypeFromJson)
  final enums.EventMessageType type;
  @JsonKey(name: 'user', includeIfNull: false)
  final User? user;
  @JsonKey(name: 'userId', includeIfNull: false)
  final int userId;
  static const fromJsonFactory = _$EventMessageFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EventMessage &&
            (identical(other.calendar, calendar) || const DeepCollectionEquality().equals(other.calendar, calendar)) &&
            (identical(other.code, code) || const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.dirs, dirs) || const DeepCollectionEquality().equals(other.dirs, dirs)) &&
            (identical(other.entry, entry) || const DeepCollectionEquality().equals(other.entry, entry)) &&
            (identical(other.loginRequest, loginRequest) ||
                const DeepCollectionEquality().equals(other.loginRequest, loginRequest)) &&
            (identical(other.message, message) || const DeepCollectionEquality().equals(other.message, message)) &&
            (identical(other.notification, notification) ||
                const DeepCollectionEquality().equals(other.notification, notification)) &&
            (identical(other.reminder, reminder) || const DeepCollectionEquality().equals(other.reminder, reminder)) &&
            (identical(other.status, status) || const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.transfer, transfer) || const DeepCollectionEquality().equals(other.transfer, transfer)) &&
            (identical(other.transfers, transfers) ||
                const DeepCollectionEquality().equals(other.transfers, transfers)) &&
            (identical(other.type, type) || const DeepCollectionEquality().equals(other.type, type)) &&
            (identical(other.user, user) || const DeepCollectionEquality().equals(other.user, user)) &&
            (identical(other.userId, userId) || const DeepCollectionEquality().equals(other.userId, userId)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(calendar) ^
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(dirs) ^
      const DeepCollectionEquality().hash(entry) ^
      const DeepCollectionEquality().hash(loginRequest) ^
      const DeepCollectionEquality().hash(message) ^
      const DeepCollectionEquality().hash(notification) ^
      const DeepCollectionEquality().hash(reminder) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(transfer) ^
      const DeepCollectionEquality().hash(transfers) ^
      const DeepCollectionEquality().hash(type) ^
      const DeepCollectionEquality().hash(user) ^
      const DeepCollectionEquality().hash(userId) ^
      runtimeType.hashCode;
}

extension $EventMessageExtension on EventMessage {
  EventMessage copyWith({
    CalendarUpdate? calendar,
    String? code,
    List<String>? dirs,
    LogEntry? entry,
    LoginRequest? loginRequest,
    String? message,
    Notification? notification,
    CalendarReminder? reminder,
    enums.EventMessageStatus? status,
    LiveTransfer? transfer,
    List<LiveTransfer>? transfers,
    enums.EventMessageType? type,
    User? user,
    int? userId,
  }) {
    return EventMessage(
      calendar: calendar ?? this.calendar,
      code: code ?? this.code,
      dirs: dirs ?? this.dirs,
      entry: entry ?? this.entry,
      loginRequest: loginRequest ?? this.loginRequest,
      message: message ?? this.message,
      notification: notification ?? this.notification,
      reminder: reminder ?? this.reminder,
      status: status ?? this.status,
      transfer: transfer ?? this.transfer,
      transfers: transfers ?? this.transfers,
      type: type ?? this.type,
      user: user ?? this.user,
      userId: userId ?? this.userId,
    );
  }

  EventMessage copyWithWrapped({
    Wrapped<CalendarUpdate?>? calendar,
    Wrapped<String?>? code,
    Wrapped<List<String>?>? dirs,
    Wrapped<LogEntry?>? entry,
    Wrapped<LoginRequest?>? loginRequest,
    Wrapped<String?>? message,
    Wrapped<Notification?>? notification,
    Wrapped<CalendarReminder?>? reminder,
    Wrapped<enums.EventMessageStatus?>? status,
    Wrapped<LiveTransfer?>? transfer,
    Wrapped<List<LiveTransfer>?>? transfers,
    Wrapped<enums.EventMessageType>? type,
    Wrapped<User?>? user,
    Wrapped<int>? userId,
  }) {
    return EventMessage(
      calendar: (calendar != null ? calendar.value : this.calendar),
      code: (code != null ? code.value : this.code),
      dirs: (dirs != null ? dirs.value : this.dirs),
      entry: (entry != null ? entry.value : this.entry),
      loginRequest: (loginRequest != null ? loginRequest.value : this.loginRequest),
      message: (message != null ? message.value : this.message),
      notification: (notification != null ? notification.value : this.notification),
      reminder: (reminder != null ? reminder.value : this.reminder),
      status: (status != null ? status.value : this.status),
      transfer: (transfer != null ? transfer.value : this.transfer),
      transfers: (transfers != null ? transfers.value : this.transfers),
      type: (type != null ? type.value : this.type),
      user: (user != null ? user.value : this.user),
      userId: (userId != null ? userId.value : this.userId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class EventResults {
  const EventResults({required this.query, this.results, required this.total});

  factory EventResults.fromJson(Map<String, dynamic> json) => _$EventResultsFromJson(json);

  static const toJsonFactory = _$EventResultsToJson;
  Map<String, dynamic> toJson() => _$EventResultsToJson(this);

  @JsonKey(name: 'query', includeIfNull: false)
  final String query;
  @JsonKey(name: 'results', includeIfNull: false, defaultValue: <EventMatch>[])
  final List<EventMatch>? results;
  @JsonKey(name: 'total', includeIfNull: false)
  final int total;
  static const fromJsonFactory = _$EventResultsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EventResults &&
            (identical(other.query, query) || const DeepCollectionEquality().equals(other.query, query)) &&
            (identical(other.results, results) || const DeepCollectionEquality().equals(other.results, results)) &&
            (identical(other.total, total) || const DeepCollectionEquality().equals(other.total, total)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(query) ^
      const DeepCollectionEquality().hash(results) ^
      const DeepCollectionEquality().hash(total) ^
      runtimeType.hashCode;
}

extension $EventResultsExtension on EventResults {
  EventResults copyWith({String? query, List<EventMatch>? results, int? total}) {
    return EventResults(query: query ?? this.query, results: results ?? this.results, total: total ?? this.total);
  }

  EventResults copyWithWrapped({Wrapped<String>? query, Wrapped<List<EventMatch>?>? results, Wrapped<int>? total}) {
    return EventResults(
      query: (query != null ? query.value : this.query),
      results: (results != null ? results.value : this.results),
      total: (total != null ? total.value : this.total),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ExtractionStatus {
  const ExtractionStatus({required this.ocr, this.ocrProblem, required this.pending});

  factory ExtractionStatus.fromJson(Map<String, dynamic> json) => _$ExtractionStatusFromJson(json);

  static const toJsonFactory = _$ExtractionStatusToJson;
  Map<String, dynamic> toJson() => _$ExtractionStatusToJson(this);

  @JsonKey(name: 'ocr', includeIfNull: false, toJson: extractionStatusOcrToJson, fromJson: extractionStatusOcrFromJson)
  final enums.ExtractionStatusOcr ocr;
  @JsonKey(name: 'ocrProblem', includeIfNull: false)
  final String? ocrProblem;
  @JsonKey(name: 'pending', includeIfNull: false)
  final int pending;
  static const fromJsonFactory = _$ExtractionStatusFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ExtractionStatus &&
            (identical(other.ocr, ocr) || const DeepCollectionEquality().equals(other.ocr, ocr)) &&
            (identical(other.ocrProblem, ocrProblem) ||
                const DeepCollectionEquality().equals(other.ocrProblem, ocrProblem)) &&
            (identical(other.pending, pending) || const DeepCollectionEquality().equals(other.pending, pending)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(ocr) ^
      const DeepCollectionEquality().hash(ocrProblem) ^
      const DeepCollectionEquality().hash(pending) ^
      runtimeType.hashCode;
}

extension $ExtractionStatusExtension on ExtractionStatus {
  ExtractionStatus copyWith({enums.ExtractionStatusOcr? ocr, String? ocrProblem, int? pending}) {
    return ExtractionStatus(
      ocr: ocr ?? this.ocr,
      ocrProblem: ocrProblem ?? this.ocrProblem,
      pending: pending ?? this.pending,
    );
  }

  ExtractionStatus copyWithWrapped({
    Wrapped<enums.ExtractionStatusOcr>? ocr,
    Wrapped<String?>? ocrProblem,
    Wrapped<int>? pending,
  }) {
    return ExtractionStatus(
      ocr: (ocr != null ? ocr.value : this.ocr),
      ocrProblem: (ocrProblem != null ? ocrProblem.value : this.ocrProblem),
      pending: (pending != null ? pending.value : this.pending),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class FacetCount {
  const FacetCount({required this.count, required this.value});

  factory FacetCount.fromJson(Map<String, dynamic> json) => _$FacetCountFromJson(json);

  static const toJsonFactory = _$FacetCountToJson;
  Map<String, dynamic> toJson() => _$FacetCountToJson(this);

  @JsonKey(name: 'count', includeIfNull: false)
  final int count;
  @JsonKey(name: 'value', includeIfNull: false)
  final String value;
  static const fromJsonFactory = _$FacetCountFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is FacetCount &&
            (identical(other.count, count) || const DeepCollectionEquality().equals(other.count, count)) &&
            (identical(other.value, value) || const DeepCollectionEquality().equals(other.value, value)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(count) ^ const DeepCollectionEquality().hash(value) ^ runtimeType.hashCode;
}

extension $FacetCountExtension on FacetCount {
  FacetCount copyWith({int? count, String? value}) {
    return FacetCount(count: count ?? this.count, value: value ?? this.value);
  }

  FacetCount copyWithWrapped({Wrapped<int>? count, Wrapped<String>? value}) {
    return FacetCount(
      count: (count != null ? count.value : this.count),
      value: (value != null ? value.value : this.value),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Facets {
  const Facets({this.exts, this.types});

  factory Facets.fromJson(Map<String, dynamic> json) => _$FacetsFromJson(json);

  static const toJsonFactory = _$FacetsToJson;
  Map<String, dynamic> toJson() => _$FacetsToJson(this);

  @JsonKey(name: 'exts', includeIfNull: false, defaultValue: <FacetCount>[])
  final List<FacetCount>? exts;
  @JsonKey(name: 'types', includeIfNull: false, defaultValue: <FacetCount>[])
  final List<FacetCount>? types;
  static const fromJsonFactory = _$FacetsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Facets &&
            (identical(other.exts, exts) || const DeepCollectionEquality().equals(other.exts, exts)) &&
            (identical(other.types, types) || const DeepCollectionEquality().equals(other.types, types)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(exts) ^ const DeepCollectionEquality().hash(types) ^ runtimeType.hashCode;
}

extension $FacetsExtension on Facets {
  Facets copyWith({List<FacetCount>? exts, List<FacetCount>? types}) {
    return Facets(exts: exts ?? this.exts, types: types ?? this.types);
  }

  Facets copyWithWrapped({Wrapped<List<FacetCount>?>? exts, Wrapped<List<FacetCount>?>? types}) {
    return Facets(exts: (exts != null ? exts.value : this.exts), types: (types != null ? types.value : this.types));
  }
}

@JsonSerializable(explicitToJson: true)
class FederationStatus {
  const FederationStatus({required this.cloudId, required this.configured, required this.enabled});

  factory FederationStatus.fromJson(Map<String, dynamic> json) => _$FederationStatusFromJson(json);

  static const toJsonFactory = _$FederationStatusToJson;
  Map<String, dynamic> toJson() => _$FederationStatusToJson(this);

  @JsonKey(name: 'cloudId', includeIfNull: false)
  final String cloudId;
  @JsonKey(name: 'configured', includeIfNull: false)
  final bool configured;
  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool enabled;
  static const fromJsonFactory = _$FederationStatusFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is FederationStatus &&
            (identical(other.cloudId, cloudId) || const DeepCollectionEquality().equals(other.cloudId, cloudId)) &&
            (identical(other.configured, configured) ||
                const DeepCollectionEquality().equals(other.configured, configured)) &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(cloudId) ^
      const DeepCollectionEquality().hash(configured) ^
      const DeepCollectionEquality().hash(enabled) ^
      runtimeType.hashCode;
}

extension $FederationStatusExtension on FederationStatus {
  FederationStatus copyWith({String? cloudId, bool? configured, bool? enabled}) {
    return FederationStatus(
      cloudId: cloudId ?? this.cloudId,
      configured: configured ?? this.configured,
      enabled: enabled ?? this.enabled,
    );
  }

  FederationStatus copyWithWrapped({Wrapped<String>? cloudId, Wrapped<bool>? configured, Wrapped<bool>? enabled}) {
    return FederationStatus(
      cloudId: (cloudId != null ? cloudId.value : this.cloudId),
      configured: (configured != null ? configured.value : this.configured),
      enabled: (enabled != null ? enabled.value : this.enabled),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Feed {
  const Feed({
    required this.calendarId,
    required this.createdAt,
    required this.id,
    this.lastUsedAt,
    required this.mode,
    required this.name,
    this.url,
    this.webcalUrl,
  });

  factory Feed.fromJson(Map<String, dynamic> json) => _$FeedFromJson(json);

  static const toJsonFactory = _$FeedToJson;
  Map<String, dynamic> toJson() => _$FeedToJson(this);

  @JsonKey(name: 'calendarId', includeIfNull: false)
  final int calendarId;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'lastUsedAt', includeIfNull: false)
  final DateTime? lastUsedAt;
  @JsonKey(name: 'mode', includeIfNull: false, toJson: feedModeToJson, fromJson: feedModeFromJson)
  final enums.FeedMode mode;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'url', includeIfNull: false)
  final String? url;
  @JsonKey(name: 'webcalUrl', includeIfNull: false)
  final String? webcalUrl;
  static const fromJsonFactory = _$FeedFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Feed &&
            (identical(other.calendarId, calendarId) ||
                const DeepCollectionEquality().equals(other.calendarId, calendarId)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.lastUsedAt, lastUsedAt) ||
                const DeepCollectionEquality().equals(other.lastUsedAt, lastUsedAt)) &&
            (identical(other.mode, mode) || const DeepCollectionEquality().equals(other.mode, mode)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.url, url) || const DeepCollectionEquality().equals(other.url, url)) &&
            (identical(other.webcalUrl, webcalUrl) ||
                const DeepCollectionEquality().equals(other.webcalUrl, webcalUrl)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(calendarId) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(lastUsedAt) ^
      const DeepCollectionEquality().hash(mode) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(url) ^
      const DeepCollectionEquality().hash(webcalUrl) ^
      runtimeType.hashCode;
}

extension $FeedExtension on Feed {
  Feed copyWith({
    int? calendarId,
    DateTime? createdAt,
    int? id,
    DateTime? lastUsedAt,
    enums.FeedMode? mode,
    String? name,
    String? url,
    String? webcalUrl,
  }) {
    return Feed(
      calendarId: calendarId ?? this.calendarId,
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      mode: mode ?? this.mode,
      name: name ?? this.name,
      url: url ?? this.url,
      webcalUrl: webcalUrl ?? this.webcalUrl,
    );
  }

  Feed copyWithWrapped({
    Wrapped<int>? calendarId,
    Wrapped<DateTime>? createdAt,
    Wrapped<int>? id,
    Wrapped<DateTime?>? lastUsedAt,
    Wrapped<enums.FeedMode>? mode,
    Wrapped<String>? name,
    Wrapped<String?>? url,
    Wrapped<String?>? webcalUrl,
  }) {
    return Feed(
      calendarId: (calendarId != null ? calendarId.value : this.calendarId),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      id: (id != null ? id.value : this.id),
      lastUsedAt: (lastUsedAt != null ? lastUsedAt.value : this.lastUsedAt),
      mode: (mode != null ? mode.value : this.mode),
      name: (name != null ? name.value : this.name),
      url: (url != null ? url.value : this.url),
      webcalUrl: (webcalUrl != null ? webcalUrl.value : this.webcalUrl),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class FileError {
  const FileError({required this.code, this.current, required this.message});

  factory FileError.fromJson(Map<String, dynamic> json) => _$FileErrorFromJson(json);

  static const toJsonFactory = _$FileErrorToJson;
  Map<String, dynamic> toJson() => _$FileErrorToJson(this);

  @JsonKey(name: 'code', includeIfNull: false)
  final String code;
  @JsonKey(name: 'current', includeIfNull: false)
  final Entry? current;
  @JsonKey(name: 'message', includeIfNull: false)
  final String message;
  static const fromJsonFactory = _$FileErrorFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is FileError &&
            (identical(other.code, code) || const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.current, current) || const DeepCollectionEquality().equals(other.current, current)) &&
            (identical(other.message, message) || const DeepCollectionEquality().equals(other.message, message)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(current) ^
      const DeepCollectionEquality().hash(message) ^
      runtimeType.hashCode;
}

extension $FileErrorExtension on FileError {
  FileError copyWith({String? code, Entry? current, String? message}) {
    return FileError(code: code ?? this.code, current: current ?? this.current, message: message ?? this.message);
  }

  FileError copyWithWrapped({Wrapped<String>? code, Wrapped<Entry?>? current, Wrapped<String>? message}) {
    return FileError(
      code: (code != null ? code.value : this.code),
      current: (current != null ? current.value : this.current),
      message: (message != null ? message.value : this.message),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class FileResult {
  const FileResult({this.entry, this.error, required this.path});

  factory FileResult.fromJson(Map<String, dynamic> json) => _$FileResultFromJson(json);

  static const toJsonFactory = _$FileResultToJson;
  Map<String, dynamic> toJson() => _$FileResultToJson(this);

  @JsonKey(name: 'entry', includeIfNull: false)
  final Entry? entry;
  @JsonKey(name: 'error', includeIfNull: false)
  final FileError? error;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  static const fromJsonFactory = _$FileResultFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is FileResult &&
            (identical(other.entry, entry) || const DeepCollectionEquality().equals(other.entry, entry)) &&
            (identical(other.error, error) || const DeepCollectionEquality().equals(other.error, error)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(entry) ^
      const DeepCollectionEquality().hash(error) ^
      const DeepCollectionEquality().hash(path) ^
      runtimeType.hashCode;
}

extension $FileResultExtension on FileResult {
  FileResult copyWith({Entry? entry, FileError? error, String? path}) {
    return FileResult(entry: entry ?? this.entry, error: error ?? this.error, path: path ?? this.path);
  }

  FileResult copyWithWrapped({Wrapped<Entry?>? entry, Wrapped<FileError?>? error, Wrapped<String>? path}) {
    return FileResult(
      entry: (entry != null ? entry.value : this.entry),
      error: (error != null ? error.value : this.error),
      path: (path != null ? path.value : this.path),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class FileSummary {
  const FileSummary({required this.id, required this.isDir, required this.name, required this.path});

  factory FileSummary.fromJson(Map<String, dynamic> json) => _$FileSummaryFromJson(json);

  static const toJsonFactory = _$FileSummaryToJson;
  Map<String, dynamic> toJson() => _$FileSummaryToJson(this);

  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'isDir', includeIfNull: false)
  final bool isDir;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  static const fromJsonFactory = _$FileSummaryFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is FileSummary &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.isDir, isDir) || const DeepCollectionEquality().equals(other.isDir, isDir)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(isDir) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(path) ^
      runtimeType.hashCode;
}

extension $FileSummaryExtension on FileSummary {
  FileSummary copyWith({int? id, bool? isDir, String? name, String? path}) {
    return FileSummary(id: id ?? this.id, isDir: isDir ?? this.isDir, name: name ?? this.name, path: path ?? this.path);
  }

  FileSummary copyWithWrapped({Wrapped<int>? id, Wrapped<bool>? isDir, Wrapped<String>? name, Wrapped<String>? path}) {
    return FileSummary(
      id: (id != null ? id.value : this.id),
      isDir: (isDir != null ? isDir.value : this.isDir),
      name: (name != null ? name.value : this.name),
      path: (path != null ? path.value : this.path),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Group {
  const Group({
    required this.createdAt,
    this.createdBy,
    required this.id,
    required this.memberCount,
    this.myRole,
    required this.name,
  });

  factory Group.fromJson(Map<String, dynamic> json) => _$GroupFromJson(json);

  static const toJsonFactory = _$GroupToJson;
  Map<String, dynamic> toJson() => _$GroupToJson(this);

  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'createdBy', includeIfNull: false)
  final UserSummary? createdBy;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'memberCount', includeIfNull: false)
  final int memberCount;
  @JsonKey(
    name: 'myRole',
    includeIfNull: false,
    toJson: groupMyRoleNullableToJson,
    fromJson: groupMyRoleNullableFromJson,
  )
  final enums.GroupMyRole? myRole;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  static const fromJsonFactory = _$GroupFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Group &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(other.createdBy, createdBy)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.memberCount, memberCount) ||
                const DeepCollectionEquality().equals(other.memberCount, memberCount)) &&
            (identical(other.myRole, myRole) || const DeepCollectionEquality().equals(other.myRole, myRole)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(memberCount) ^
      const DeepCollectionEquality().hash(myRole) ^
      const DeepCollectionEquality().hash(name) ^
      runtimeType.hashCode;
}

extension $GroupExtension on Group {
  Group copyWith({
    DateTime? createdAt,
    UserSummary? createdBy,
    int? id,
    int? memberCount,
    enums.GroupMyRole? myRole,
    String? name,
  }) {
    return Group(
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      id: id ?? this.id,
      memberCount: memberCount ?? this.memberCount,
      myRole: myRole ?? this.myRole,
      name: name ?? this.name,
    );
  }

  Group copyWithWrapped({
    Wrapped<DateTime>? createdAt,
    Wrapped<UserSummary?>? createdBy,
    Wrapped<int>? id,
    Wrapped<int>? memberCount,
    Wrapped<enums.GroupMyRole?>? myRole,
    Wrapped<String>? name,
  }) {
    return Group(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      id: (id != null ? id.value : this.id),
      memberCount: (memberCount != null ? memberCount.value : this.memberCount),
      myRole: (myRole != null ? myRole.value : this.myRole),
      name: (name != null ? name.value : this.name),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GroupDetails {
  const GroupDetails({required this.canManage, required this.group, this.members});

  factory GroupDetails.fromJson(Map<String, dynamic> json) => _$GroupDetailsFromJson(json);

  static const toJsonFactory = _$GroupDetailsToJson;
  Map<String, dynamic> toJson() => _$GroupDetailsToJson(this);

  @JsonKey(name: 'canManage', includeIfNull: false)
  final bool canManage;
  @JsonKey(name: 'group', includeIfNull: false)
  final Group group;
  @JsonKey(name: 'members', includeIfNull: false, defaultValue: <Member>[])
  final List<Member>? members;
  static const fromJsonFactory = _$GroupDetailsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GroupDetails &&
            (identical(other.canManage, canManage) ||
                const DeepCollectionEquality().equals(other.canManage, canManage)) &&
            (identical(other.group, group) || const DeepCollectionEquality().equals(other.group, group)) &&
            (identical(other.members, members) || const DeepCollectionEquality().equals(other.members, members)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(canManage) ^
      const DeepCollectionEquality().hash(group) ^
      const DeepCollectionEquality().hash(members) ^
      runtimeType.hashCode;
}

extension $GroupDetailsExtension on GroupDetails {
  GroupDetails copyWith({bool? canManage, Group? group, List<Member>? members}) {
    return GroupDetails(
      canManage: canManage ?? this.canManage,
      group: group ?? this.group,
      members: members ?? this.members,
    );
  }

  GroupDetails copyWithWrapped({Wrapped<bool>? canManage, Wrapped<Group>? group, Wrapped<List<Member>?>? members}) {
    return GroupDetails(
      canManage: (canManage != null ? canManage.value : this.canManage),
      group: (group != null ? group.value : this.group),
      members: (members != null ? members.value : this.members),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GroupNameRequest {
  const GroupNameRequest({required this.name});

  factory GroupNameRequest.fromJson(Map<String, dynamic> json) => _$GroupNameRequestFromJson(json);

  static const toJsonFactory = _$GroupNameRequestToJson;
  Map<String, dynamic> toJson() => _$GroupNameRequestToJson(this);

  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  static const fromJsonFactory = _$GroupNameRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GroupNameRequest &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(name) ^ runtimeType.hashCode;
}

extension $GroupNameRequestExtension on GroupNameRequest {
  GroupNameRequest copyWith({String? name}) {
    return GroupNameRequest(name: name ?? this.name);
  }

  GroupNameRequest copyWithWrapped({Wrapped<String>? name}) {
    return GroupNameRequest(name: (name != null ? name.value : this.name));
  }
}

@JsonSerializable(explicitToJson: true)
class GroupRef {
  const GroupRef({required this.id, required this.name});

  factory GroupRef.fromJson(Map<String, dynamic> json) => _$GroupRefFromJson(json);

  static const toJsonFactory = _$GroupRefToJson;
  Map<String, dynamic> toJson() => _$GroupRefToJson(this);

  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  static const fromJsonFactory = _$GroupRefFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GroupRef &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^ const DeepCollectionEquality().hash(name) ^ runtimeType.hashCode;
}

extension $GroupRefExtension on GroupRef {
  GroupRef copyWith({int? id, String? name}) {
    return GroupRef(id: id ?? this.id, name: name ?? this.name);
  }

  GroupRef copyWithWrapped({Wrapped<int>? id, Wrapped<String>? name}) {
    return GroupRef(id: (id != null ? id.value : this.id), name: (name != null ? name.value : this.name));
  }
}

@JsonSerializable(explicitToJson: true)
class GroupSummary {
  const GroupSummary({required this.id, required this.name});

  factory GroupSummary.fromJson(Map<String, dynamic> json) => _$GroupSummaryFromJson(json);

  static const toJsonFactory = _$GroupSummaryToJson;
  Map<String, dynamic> toJson() => _$GroupSummaryToJson(this);

  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  static const fromJsonFactory = _$GroupSummaryFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GroupSummary &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^ const DeepCollectionEquality().hash(name) ^ runtimeType.hashCode;
}

extension $GroupSummaryExtension on GroupSummary {
  GroupSummary copyWith({int? id, String? name}) {
    return GroupSummary(id: id ?? this.id, name: name ?? this.name);
  }

  GroupSummary copyWithWrapped({Wrapped<int>? id, Wrapped<String>? name}) {
    return GroupSummary(id: (id != null ? id.value : this.id), name: (name != null ? name.value : this.name));
  }
}

@JsonSerializable(explicitToJson: true)
class HealthStatus {
  const HealthStatus({required this.status, this.storage});

  factory HealthStatus.fromJson(Map<String, dynamic> json) => _$HealthStatusFromJson(json);

  static const toJsonFactory = _$HealthStatusToJson;
  Map<String, dynamic> toJson() => _$HealthStatusToJson(this);

  @JsonKey(name: 'status', includeIfNull: false)
  final String status;
  @JsonKey(
    name: 'storage',
    includeIfNull: false,
    toJson: healthStatusStorageNullableToJson,
    fromJson: healthStatusStorageNullableFromJson,
  )
  final enums.HealthStatusStorage? storage;
  static const fromJsonFactory = _$HealthStatusFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HealthStatus &&
            (identical(other.status, status) || const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.storage, storage) || const DeepCollectionEquality().equals(other.storage, storage)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(status) ^ const DeepCollectionEquality().hash(storage) ^ runtimeType.hashCode;
}

extension $HealthStatusExtension on HealthStatus {
  HealthStatus copyWith({String? status, enums.HealthStatusStorage? storage}) {
    return HealthStatus(status: status ?? this.status, storage: storage ?? this.storage);
  }

  HealthStatus copyWithWrapped({Wrapped<String>? status, Wrapped<enums.HealthStatusStorage?>? storage}) {
    return HealthStatus(
      status: (status != null ? status.value : this.status),
      storage: (storage != null ? storage.value : this.storage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ImageInfo {
  const ImageInfo({required this.contentType, required this.id});

  factory ImageInfo.fromJson(Map<String, dynamic> json) => _$ImageInfoFromJson(json);

  static const toJsonFactory = _$ImageInfoToJson;
  Map<String, dynamic> toJson() => _$ImageInfoToJson(this);

  @JsonKey(name: 'contentType', includeIfNull: false)
  final String contentType;
  @JsonKey(name: 'id', includeIfNull: false)
  final String id;
  static const fromJsonFactory = _$ImageInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ImageInfo &&
            (identical(other.contentType, contentType) ||
                const DeepCollectionEquality().equals(other.contentType, contentType)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(contentType) ^ const DeepCollectionEquality().hash(id) ^ runtimeType.hashCode;
}

extension $ImageInfoExtension on ImageInfo {
  ImageInfo copyWith({String? contentType, String? id}) {
    return ImageInfo(contentType: contentType ?? this.contentType, id: id ?? this.id);
  }

  ImageInfo copyWithWrapped({Wrapped<String>? contentType, Wrapped<String>? id}) {
    return ImageInfo(
      contentType: (contentType != null ? contentType.value : this.contentType),
      id: (id != null ? id.value : this.id),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ImportResult {
  const ImportResult({required this.created, this.errors, required this.skipped, required this.updated});

  factory ImportResult.fromJson(Map<String, dynamic> json) => _$ImportResultFromJson(json);

  static const toJsonFactory = _$ImportResultToJson;
  Map<String, dynamic> toJson() => _$ImportResultToJson(this);

  @JsonKey(name: 'created', includeIfNull: false)
  final int created;
  @JsonKey(name: 'errors', includeIfNull: false, defaultValue: <String>[])
  final List<String>? errors;
  @JsonKey(name: 'skipped', includeIfNull: false)
  final int skipped;
  @JsonKey(name: 'updated', includeIfNull: false)
  final int updated;
  static const fromJsonFactory = _$ImportResultFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ImportResult &&
            (identical(other.created, created) || const DeepCollectionEquality().equals(other.created, created)) &&
            (identical(other.errors, errors) || const DeepCollectionEquality().equals(other.errors, errors)) &&
            (identical(other.skipped, skipped) || const DeepCollectionEquality().equals(other.skipped, skipped)) &&
            (identical(other.updated, updated) || const DeepCollectionEquality().equals(other.updated, updated)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(created) ^
      const DeepCollectionEquality().hash(errors) ^
      const DeepCollectionEquality().hash(skipped) ^
      const DeepCollectionEquality().hash(updated) ^
      runtimeType.hashCode;
}

extension $ImportResultExtension on ImportResult {
  ImportResult copyWith({int? created, List<String>? errors, int? skipped, int? updated}) {
    return ImportResult(
      created: created ?? this.created,
      errors: errors ?? this.errors,
      skipped: skipped ?? this.skipped,
      updated: updated ?? this.updated,
    );
  }

  ImportResult copyWithWrapped({
    Wrapped<int>? created,
    Wrapped<List<String>?>? errors,
    Wrapped<int>? skipped,
    Wrapped<int>? updated,
  }) {
    return ImportResult(
      created: (created != null ? created.value : this.created),
      errors: (errors != null ? errors.value : this.errors),
      skipped: (skipped != null ? skipped.value : this.skipped),
      updated: (updated != null ? updated.value : this.updated),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class InboxItem {
  const InboxItem({
    required this.createdAt,
    required this.id,
    required this.method,
    required this.sender,
    required this.summary,
    required this.uid,
    required this.uri,
  });

  factory InboxItem.fromJson(Map<String, dynamic> json) => _$InboxItemFromJson(json);

  static const toJsonFactory = _$InboxItemToJson;
  Map<String, dynamic> toJson() => _$InboxItemToJson(this);

  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'method', includeIfNull: false)
  final String method;
  @JsonKey(name: 'sender', includeIfNull: false)
  final String sender;
  @JsonKey(name: 'summary', includeIfNull: false)
  final String summary;
  @JsonKey(name: 'uid', includeIfNull: false)
  final String uid;
  @JsonKey(name: 'uri', includeIfNull: false)
  final String uri;
  static const fromJsonFactory = _$InboxItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is InboxItem &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.method, method) || const DeepCollectionEquality().equals(other.method, method)) &&
            (identical(other.sender, sender) || const DeepCollectionEquality().equals(other.sender, sender)) &&
            (identical(other.summary, summary) || const DeepCollectionEquality().equals(other.summary, summary)) &&
            (identical(other.uid, uid) || const DeepCollectionEquality().equals(other.uid, uid)) &&
            (identical(other.uri, uri) || const DeepCollectionEquality().equals(other.uri, uri)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(method) ^
      const DeepCollectionEquality().hash(sender) ^
      const DeepCollectionEquality().hash(summary) ^
      const DeepCollectionEquality().hash(uid) ^
      const DeepCollectionEquality().hash(uri) ^
      runtimeType.hashCode;
}

extension $InboxItemExtension on InboxItem {
  InboxItem copyWith({
    DateTime? createdAt,
    int? id,
    String? method,
    String? sender,
    String? summary,
    String? uid,
    String? uri,
  }) {
    return InboxItem(
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      method: method ?? this.method,
      sender: sender ?? this.sender,
      summary: summary ?? this.summary,
      uid: uid ?? this.uid,
      uri: uri ?? this.uri,
    );
  }

  InboxItem copyWithWrapped({
    Wrapped<DateTime>? createdAt,
    Wrapped<int>? id,
    Wrapped<String>? method,
    Wrapped<String>? sender,
    Wrapped<String>? summary,
    Wrapped<String>? uid,
    Wrapped<String>? uri,
  }) {
    return InboxItem(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      id: (id != null ? id.value : this.id),
      method: (method != null ? method.value : this.method),
      sender: (sender != null ? sender.value : this.sender),
      summary: (summary != null ? summary.value : this.summary),
      uid: (uid != null ? uid.value : this.uid),
      uri: (uri != null ? uri.value : this.uri),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Incoming {
  const Incoming({required this.kind, required this.source, required this.title});

  factory Incoming.fromJson(Map<String, dynamic> json) => _$IncomingFromJson(json);

  static const toJsonFactory = _$IncomingToJson;
  Map<String, dynamic> toJson() => _$IncomingToJson(this);

  @JsonKey(name: 'kind', includeIfNull: false)
  final String kind;
  @JsonKey(name: 'source', includeIfNull: false)
  final Entry source;
  @JsonKey(name: 'title', includeIfNull: false)
  final String title;
  static const fromJsonFactory = _$IncomingFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Incoming &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.source, source) || const DeepCollectionEquality().equals(other.source, source)) &&
            (identical(other.title, title) || const DeepCollectionEquality().equals(other.title, title)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(source) ^
      const DeepCollectionEquality().hash(title) ^
      runtimeType.hashCode;
}

extension $IncomingExtension on Incoming {
  Incoming copyWith({String? kind, Entry? source, String? title}) {
    return Incoming(kind: kind ?? this.kind, source: source ?? this.source, title: title ?? this.title);
  }

  Incoming copyWithWrapped({Wrapped<String>? kind, Wrapped<Entry>? source, Wrapped<String>? title}) {
    return Incoming(
      kind: (kind != null ? kind.value : this.kind),
      source: (source != null ? source.value : this.source),
      title: (title != null ? title.value : this.title),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class IncomingFederatedShare {
  const IncomingFederatedShare({
    required this.createdAt,
    required this.id,
    required this.isDir,
    required this.mountPath,
    this.mtime,
    required this.name,
    required this.owner,
    required this.ownerName,
    required this.permissions,
    required this.provider,
    required this.server,
    required this.sharedBy,
    required this.size,
    required this.state,
  });

  factory IncomingFederatedShare.fromJson(Map<String, dynamic> json) => _$IncomingFederatedShareFromJson(json);

  static const toJsonFactory = _$IncomingFederatedShareToJson;
  Map<String, dynamic> toJson() => _$IncomingFederatedShareToJson(this);

  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'isDir', includeIfNull: false)
  final bool isDir;
  @JsonKey(name: 'mountPath', includeIfNull: false)
  final String mountPath;
  @JsonKey(name: 'mtime', includeIfNull: false)
  final DateTime? mtime;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'owner', includeIfNull: false)
  final String owner;
  @JsonKey(name: 'ownerName', includeIfNull: false)
  final String ownerName;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final SharePermissions permissions;
  @JsonKey(name: 'provider', includeIfNull: false)
  final String provider;
  @JsonKey(name: 'server', includeIfNull: false)
  final String server;
  @JsonKey(name: 'sharedBy', includeIfNull: false)
  final String sharedBy;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  @JsonKey(
    name: 'state',
    includeIfNull: false,
    toJson: incomingFederatedShareStateToJson,
    fromJson: incomingFederatedShareStateFromJson,
  )
  final enums.IncomingFederatedShareState state;
  static const fromJsonFactory = _$IncomingFederatedShareFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is IncomingFederatedShare &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.isDir, isDir) || const DeepCollectionEquality().equals(other.isDir, isDir)) &&
            (identical(other.mountPath, mountPath) ||
                const DeepCollectionEquality().equals(other.mountPath, mountPath)) &&
            (identical(other.mtime, mtime) || const DeepCollectionEquality().equals(other.mtime, mtime)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.owner, owner) || const DeepCollectionEquality().equals(other.owner, owner)) &&
            (identical(other.ownerName, ownerName) ||
                const DeepCollectionEquality().equals(other.ownerName, ownerName)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.provider, provider) || const DeepCollectionEquality().equals(other.provider, provider)) &&
            (identical(other.server, server) || const DeepCollectionEquality().equals(other.server, server)) &&
            (identical(other.sharedBy, sharedBy) || const DeepCollectionEquality().equals(other.sharedBy, sharedBy)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.state, state) || const DeepCollectionEquality().equals(other.state, state)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(isDir) ^
      const DeepCollectionEquality().hash(mountPath) ^
      const DeepCollectionEquality().hash(mtime) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(owner) ^
      const DeepCollectionEquality().hash(ownerName) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(provider) ^
      const DeepCollectionEquality().hash(server) ^
      const DeepCollectionEquality().hash(sharedBy) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(state) ^
      runtimeType.hashCode;
}

extension $IncomingFederatedShareExtension on IncomingFederatedShare {
  IncomingFederatedShare copyWith({
    DateTime? createdAt,
    int? id,
    bool? isDir,
    String? mountPath,
    DateTime? mtime,
    String? name,
    String? owner,
    String? ownerName,
    SharePermissions? permissions,
    String? provider,
    String? server,
    String? sharedBy,
    int? size,
    enums.IncomingFederatedShareState? state,
  }) {
    return IncomingFederatedShare(
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      isDir: isDir ?? this.isDir,
      mountPath: mountPath ?? this.mountPath,
      mtime: mtime ?? this.mtime,
      name: name ?? this.name,
      owner: owner ?? this.owner,
      ownerName: ownerName ?? this.ownerName,
      permissions: permissions ?? this.permissions,
      provider: provider ?? this.provider,
      server: server ?? this.server,
      sharedBy: sharedBy ?? this.sharedBy,
      size: size ?? this.size,
      state: state ?? this.state,
    );
  }

  IncomingFederatedShare copyWithWrapped({
    Wrapped<DateTime>? createdAt,
    Wrapped<int>? id,
    Wrapped<bool>? isDir,
    Wrapped<String>? mountPath,
    Wrapped<DateTime?>? mtime,
    Wrapped<String>? name,
    Wrapped<String>? owner,
    Wrapped<String>? ownerName,
    Wrapped<SharePermissions>? permissions,
    Wrapped<String>? provider,
    Wrapped<String>? server,
    Wrapped<String>? sharedBy,
    Wrapped<int>? size,
    Wrapped<enums.IncomingFederatedShareState>? state,
  }) {
    return IncomingFederatedShare(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      id: (id != null ? id.value : this.id),
      isDir: (isDir != null ? isDir.value : this.isDir),
      mountPath: (mountPath != null ? mountPath.value : this.mountPath),
      mtime: (mtime != null ? mtime.value : this.mtime),
      name: (name != null ? name.value : this.name),
      owner: (owner != null ? owner.value : this.owner),
      ownerName: (ownerName != null ? ownerName.value : this.ownerName),
      permissions: (permissions != null ? permissions.value : this.permissions),
      provider: (provider != null ? provider.value : this.provider),
      server: (server != null ? server.value : this.server),
      sharedBy: (sharedBy != null ? sharedBy.value : this.sharedBy),
      size: (size != null ? size.value : this.size),
      state: (state != null ? state.value : this.state),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class IncomingShare {
  const IncomingShare({
    required this.createdAt,
    required this.direct,
    required this.entry,
    this.expiresAt,
    this.groups,
    required this.id,
    required this.mountPath,
    required this.note,
    required this.owner,
    required this.permissions,
    required this.state,
  });

  factory IncomingShare.fromJson(Map<String, dynamic> json) => _$IncomingShareFromJson(json);

  static const toJsonFactory = _$IncomingShareToJson;
  Map<String, dynamic> toJson() => _$IncomingShareToJson(this);

  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'direct', includeIfNull: false)
  final bool direct;
  @JsonKey(name: 'entry', includeIfNull: false)
  final Entry entry;
  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'groups', includeIfNull: false, defaultValue: <GroupRef>[])
  final List<GroupRef>? groups;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'mountPath', includeIfNull: false)
  final String mountPath;
  @JsonKey(name: 'note', includeIfNull: false)
  final String note;
  @JsonKey(name: 'owner', includeIfNull: false)
  final UserSummary owner;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final SharePermissions permissions;
  @JsonKey(name: 'state', includeIfNull: false, toJson: incomingShareStateToJson, fromJson: incomingShareStateFromJson)
  final enums.IncomingShareState state;
  static const fromJsonFactory = _$IncomingShareFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is IncomingShare &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.direct, direct) || const DeepCollectionEquality().equals(other.direct, direct)) &&
            (identical(other.entry, entry) || const DeepCollectionEquality().equals(other.entry, entry)) &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.groups, groups) || const DeepCollectionEquality().equals(other.groups, groups)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.mountPath, mountPath) ||
                const DeepCollectionEquality().equals(other.mountPath, mountPath)) &&
            (identical(other.note, note) || const DeepCollectionEquality().equals(other.note, note)) &&
            (identical(other.owner, owner) || const DeepCollectionEquality().equals(other.owner, owner)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.state, state) || const DeepCollectionEquality().equals(other.state, state)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(direct) ^
      const DeepCollectionEquality().hash(entry) ^
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(groups) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(mountPath) ^
      const DeepCollectionEquality().hash(note) ^
      const DeepCollectionEquality().hash(owner) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(state) ^
      runtimeType.hashCode;
}

extension $IncomingShareExtension on IncomingShare {
  IncomingShare copyWith({
    DateTime? createdAt,
    bool? direct,
    Entry? entry,
    DateTime? expiresAt,
    List<GroupRef>? groups,
    int? id,
    String? mountPath,
    String? note,
    UserSummary? owner,
    SharePermissions? permissions,
    enums.IncomingShareState? state,
  }) {
    return IncomingShare(
      createdAt: createdAt ?? this.createdAt,
      direct: direct ?? this.direct,
      entry: entry ?? this.entry,
      expiresAt: expiresAt ?? this.expiresAt,
      groups: groups ?? this.groups,
      id: id ?? this.id,
      mountPath: mountPath ?? this.mountPath,
      note: note ?? this.note,
      owner: owner ?? this.owner,
      permissions: permissions ?? this.permissions,
      state: state ?? this.state,
    );
  }

  IncomingShare copyWithWrapped({
    Wrapped<DateTime>? createdAt,
    Wrapped<bool>? direct,
    Wrapped<Entry>? entry,
    Wrapped<DateTime?>? expiresAt,
    Wrapped<List<GroupRef>?>? groups,
    Wrapped<int>? id,
    Wrapped<String>? mountPath,
    Wrapped<String>? note,
    Wrapped<UserSummary>? owner,
    Wrapped<SharePermissions>? permissions,
    Wrapped<enums.IncomingShareState>? state,
  }) {
    return IncomingShare(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      direct: (direct != null ? direct.value : this.direct),
      entry: (entry != null ? entry.value : this.entry),
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      groups: (groups != null ? groups.value : this.groups),
      id: (id != null ? id.value : this.id),
      mountPath: (mountPath != null ? mountPath.value : this.mountPath),
      note: (note != null ? note.value : this.note),
      owner: (owner != null ? owner.value : this.owner),
      permissions: (permissions != null ? permissions.value : this.permissions),
      state: (state != null ? state.value : this.state),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Invite {
  const Invite({
    required this.createdAt,
    required this.expiresAt,
    required this.id,
    required this.provider,
    this.token,
  });

  factory Invite.fromJson(Map<String, dynamic> json) => _$InviteFromJson(json);

  static const toJsonFactory = _$InviteToJson;
  Map<String, dynamic> toJson() => _$InviteToJson(this);

  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime expiresAt;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'provider', includeIfNull: false)
  final String provider;
  @JsonKey(name: 'token', includeIfNull: false)
  final String? token;
  static const fromJsonFactory = _$InviteFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Invite &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.provider, provider) || const DeepCollectionEquality().equals(other.provider, provider)) &&
            (identical(other.token, token) || const DeepCollectionEquality().equals(other.token, token)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(provider) ^
      const DeepCollectionEquality().hash(token) ^
      runtimeType.hashCode;
}

extension $InviteExtension on Invite {
  Invite copyWith({DateTime? createdAt, DateTime? expiresAt, int? id, String? provider, String? token}) {
    return Invite(
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      id: id ?? this.id,
      provider: provider ?? this.provider,
      token: token ?? this.token,
    );
  }

  Invite copyWithWrapped({
    Wrapped<DateTime>? createdAt,
    Wrapped<DateTime>? expiresAt,
    Wrapped<int>? id,
    Wrapped<String>? provider,
    Wrapped<String?>? token,
  }) {
    return Invite(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      id: (id != null ? id.value : this.id),
      provider: (provider != null ? provider.value : this.provider),
      token: (token != null ? token.value : this.token),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkChanges {
  const LinkChanges({this.expiresAt, this.password, this.permissions, this.removeExpiry, this.removePassword});

  factory LinkChanges.fromJson(Map<String, dynamic> json) => _$LinkChangesFromJson(json);

  static const toJsonFactory = _$LinkChangesToJson;
  Map<String, dynamic> toJson() => _$LinkChangesToJson(this);

  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'password', includeIfNull: false)
  final String? password;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final LinkPermissionChanges? permissions;
  @JsonKey(name: 'removeExpiry', includeIfNull: false)
  final bool? removeExpiry;
  @JsonKey(name: 'removePassword', includeIfNull: false)
  final bool? removePassword;
  static const fromJsonFactory = _$LinkChangesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkChanges &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.password, password) || const DeepCollectionEquality().equals(other.password, password)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.removeExpiry, removeExpiry) ||
                const DeepCollectionEquality().equals(other.removeExpiry, removeExpiry)) &&
            (identical(other.removePassword, removePassword) ||
                const DeepCollectionEquality().equals(other.removePassword, removePassword)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(password) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(removeExpiry) ^
      const DeepCollectionEquality().hash(removePassword) ^
      runtimeType.hashCode;
}

extension $LinkChangesExtension on LinkChanges {
  LinkChanges copyWith({
    DateTime? expiresAt,
    String? password,
    LinkPermissionChanges? permissions,
    bool? removeExpiry,
    bool? removePassword,
  }) {
    return LinkChanges(
      expiresAt: expiresAt ?? this.expiresAt,
      password: password ?? this.password,
      permissions: permissions ?? this.permissions,
      removeExpiry: removeExpiry ?? this.removeExpiry,
      removePassword: removePassword ?? this.removePassword,
    );
  }

  LinkChanges copyWithWrapped({
    Wrapped<DateTime?>? expiresAt,
    Wrapped<String?>? password,
    Wrapped<LinkPermissionChanges?>? permissions,
    Wrapped<bool?>? removeExpiry,
    Wrapped<bool?>? removePassword,
  }) {
    return LinkChanges(
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      password: (password != null ? password.value : this.password),
      permissions: (permissions != null ? permissions.value : this.permissions),
      removeExpiry: (removeExpiry != null ? removeExpiry.value : this.removeExpiry),
      removePassword: (removePassword != null ? removePassword.value : this.removePassword),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkIdentityRequest {
  const LinkIdentityRequest({required this.codeChallenge, required this.redirectUri});

  factory LinkIdentityRequest.fromJson(Map<String, dynamic> json) => _$LinkIdentityRequestFromJson(json);

  static const toJsonFactory = _$LinkIdentityRequestToJson;
  Map<String, dynamic> toJson() => _$LinkIdentityRequestToJson(this);

  @JsonKey(name: 'codeChallenge', includeIfNull: false)
  final String codeChallenge;
  @JsonKey(name: 'redirectUri', includeIfNull: false)
  final String redirectUri;
  static const fromJsonFactory = _$LinkIdentityRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkIdentityRequest &&
            (identical(other.codeChallenge, codeChallenge) ||
                const DeepCollectionEquality().equals(other.codeChallenge, codeChallenge)) &&
            (identical(other.redirectUri, redirectUri) ||
                const DeepCollectionEquality().equals(other.redirectUri, redirectUri)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(codeChallenge) ^
      const DeepCollectionEquality().hash(redirectUri) ^
      runtimeType.hashCode;
}

extension $LinkIdentityRequestExtension on LinkIdentityRequest {
  LinkIdentityRequest copyWith({String? codeChallenge, String? redirectUri}) {
    return LinkIdentityRequest(
      codeChallenge: codeChallenge ?? this.codeChallenge,
      redirectUri: redirectUri ?? this.redirectUri,
    );
  }

  LinkIdentityRequest copyWithWrapped({Wrapped<String>? codeChallenge, Wrapped<String>? redirectUri}) {
    return LinkIdentityRequest(
      codeChallenge: (codeChallenge != null ? codeChallenge.value : this.codeChallenge),
      redirectUri: (redirectUri != null ? redirectUri.value : this.redirectUri),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkIdentityStart {
  const LinkIdentityStart({required this.url});

  factory LinkIdentityStart.fromJson(Map<String, dynamic> json) => _$LinkIdentityStartFromJson(json);

  static const toJsonFactory = _$LinkIdentityStartToJson;
  Map<String, dynamic> toJson() => _$LinkIdentityStartToJson(this);

  @JsonKey(name: 'url', includeIfNull: false)
  final String url;
  static const fromJsonFactory = _$LinkIdentityStartFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkIdentityStart &&
            (identical(other.url, url) || const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(url) ^ runtimeType.hashCode;
}

extension $LinkIdentityStartExtension on LinkIdentityStart {
  LinkIdentityStart copyWith({String? url}) {
    return LinkIdentityStart(url: url ?? this.url);
  }

  LinkIdentityStart copyWithWrapped({Wrapped<String>? url}) {
    return LinkIdentityStart(url: (url != null ? url.value : this.url));
  }
}

@JsonSerializable(explicitToJson: true)
class LinkInfo {
  const LinkInfo({
    this.expiresAt,
    this.isDir,
    this.name,
    required this.needsPassword,
    this.owner,
    required this.permissions,
  });

  factory LinkInfo.fromJson(Map<String, dynamic> json) => _$LinkInfoFromJson(json);

  static const toJsonFactory = _$LinkInfoToJson;
  Map<String, dynamic> toJson() => _$LinkInfoToJson(this);

  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'isDir', includeIfNull: false)
  final bool? isDir;
  @JsonKey(name: 'name', includeIfNull: false)
  final String? name;
  @JsonKey(name: 'needsPassword', includeIfNull: false)
  final bool needsPassword;
  @JsonKey(name: 'owner', includeIfNull: false)
  final UserSummary? owner;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final LinkPermissions permissions;
  static const fromJsonFactory = _$LinkInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkInfo &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.isDir, isDir) || const DeepCollectionEquality().equals(other.isDir, isDir)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.needsPassword, needsPassword) ||
                const DeepCollectionEquality().equals(other.needsPassword, needsPassword)) &&
            (identical(other.owner, owner) || const DeepCollectionEquality().equals(other.owner, owner)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(isDir) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(needsPassword) ^
      const DeepCollectionEquality().hash(owner) ^
      const DeepCollectionEquality().hash(permissions) ^
      runtimeType.hashCode;
}

extension $LinkInfoExtension on LinkInfo {
  LinkInfo copyWith({
    DateTime? expiresAt,
    bool? isDir,
    String? name,
    bool? needsPassword,
    UserSummary? owner,
    LinkPermissions? permissions,
  }) {
    return LinkInfo(
      expiresAt: expiresAt ?? this.expiresAt,
      isDir: isDir ?? this.isDir,
      name: name ?? this.name,
      needsPassword: needsPassword ?? this.needsPassword,
      owner: owner ?? this.owner,
      permissions: permissions ?? this.permissions,
    );
  }

  LinkInfo copyWithWrapped({
    Wrapped<DateTime?>? expiresAt,
    Wrapped<bool?>? isDir,
    Wrapped<String?>? name,
    Wrapped<bool>? needsPassword,
    Wrapped<UserSummary?>? owner,
    Wrapped<LinkPermissions>? permissions,
  }) {
    return LinkInfo(
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      isDir: (isDir != null ? isDir.value : this.isDir),
      name: (name != null ? name.value : this.name),
      needsPassword: (needsPassword != null ? needsPassword.value : this.needsPassword),
      owner: (owner != null ? owner.value : this.owner),
      permissions: (permissions != null ? permissions.value : this.permissions),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkMatch {
  const LinkMatch({this.ownPath, this.path, this.shareId});

  factory LinkMatch.fromJson(Map<String, dynamic> json) => _$LinkMatchFromJson(json);

  static const toJsonFactory = _$LinkMatchToJson;
  Map<String, dynamic> toJson() => _$LinkMatchToJson(this);

  @JsonKey(name: 'ownPath', includeIfNull: false)
  final String? ownPath;
  @JsonKey(name: 'path', includeIfNull: false)
  final String? path;
  @JsonKey(name: 'shareId', includeIfNull: false)
  final int? shareId;
  static const fromJsonFactory = _$LinkMatchFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkMatch &&
            (identical(other.ownPath, ownPath) || const DeepCollectionEquality().equals(other.ownPath, ownPath)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.shareId, shareId) || const DeepCollectionEquality().equals(other.shareId, shareId)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(ownPath) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(shareId) ^
      runtimeType.hashCode;
}

extension $LinkMatchExtension on LinkMatch {
  LinkMatch copyWith({String? ownPath, String? path, int? shareId}) {
    return LinkMatch(ownPath: ownPath ?? this.ownPath, path: path ?? this.path, shareId: shareId ?? this.shareId);
  }

  LinkMatch copyWithWrapped({Wrapped<String?>? ownPath, Wrapped<String?>? path, Wrapped<int?>? shareId}) {
    return LinkMatch(
      ownPath: (ownPath != null ? ownPath.value : this.ownPath),
      path: (path != null ? path.value : this.path),
      shareId: (shareId != null ? shareId.value : this.shareId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkOfficeSessionInputBody {
  const LinkOfficeSessionInputBody({required this.origin, required this.path});

  factory LinkOfficeSessionInputBody.fromJson(Map<String, dynamic> json) => _$LinkOfficeSessionInputBodyFromJson(json);

  static const toJsonFactory = _$LinkOfficeSessionInputBodyToJson;
  Map<String, dynamic> toJson() => _$LinkOfficeSessionInputBodyToJson(this);

  @JsonKey(name: 'origin', includeIfNull: false)
  final String origin;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  static const fromJsonFactory = _$LinkOfficeSessionInputBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkOfficeSessionInputBody &&
            (identical(other.origin, origin) || const DeepCollectionEquality().equals(other.origin, origin)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(origin) ^ const DeepCollectionEquality().hash(path) ^ runtimeType.hashCode;
}

extension $LinkOfficeSessionInputBodyExtension on LinkOfficeSessionInputBody {
  LinkOfficeSessionInputBody copyWith({String? origin, String? path}) {
    return LinkOfficeSessionInputBody(origin: origin ?? this.origin, path: path ?? this.path);
  }

  LinkOfficeSessionInputBody copyWithWrapped({Wrapped<String>? origin, Wrapped<String>? path}) {
    return LinkOfficeSessionInputBody(
      origin: (origin != null ? origin.value : this.origin),
      path: (path != null ? path.value : this.path),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkPermissionChanges {
  const LinkPermissionChanges({this.download, this.upload, this.view});

  factory LinkPermissionChanges.fromJson(Map<String, dynamic> json) => _$LinkPermissionChangesFromJson(json);

  static const toJsonFactory = _$LinkPermissionChangesToJson;
  Map<String, dynamic> toJson() => _$LinkPermissionChangesToJson(this);

  @JsonKey(name: 'download', includeIfNull: false)
  final bool? download;
  @JsonKey(name: 'upload', includeIfNull: false)
  final bool? upload;
  @JsonKey(name: 'view', includeIfNull: false)
  final bool? view;
  static const fromJsonFactory = _$LinkPermissionChangesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkPermissionChanges &&
            (identical(other.download, download) || const DeepCollectionEquality().equals(other.download, download)) &&
            (identical(other.upload, upload) || const DeepCollectionEquality().equals(other.upload, upload)) &&
            (identical(other.view, view) || const DeepCollectionEquality().equals(other.view, view)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(download) ^
      const DeepCollectionEquality().hash(upload) ^
      const DeepCollectionEquality().hash(view) ^
      runtimeType.hashCode;
}

extension $LinkPermissionChangesExtension on LinkPermissionChanges {
  LinkPermissionChanges copyWith({bool? download, bool? upload, bool? view}) {
    return LinkPermissionChanges(
      download: download ?? this.download,
      upload: upload ?? this.upload,
      view: view ?? this.view,
    );
  }

  LinkPermissionChanges copyWithWrapped({Wrapped<bool?>? download, Wrapped<bool?>? upload, Wrapped<bool?>? view}) {
    return LinkPermissionChanges(
      download: (download != null ? download.value : this.download),
      upload: (upload != null ? upload.value : this.upload),
      view: (view != null ? view.value : this.view),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkPermissions {
  const LinkPermissions({required this.download, required this.upload, required this.view});

  factory LinkPermissions.fromJson(Map<String, dynamic> json) => _$LinkPermissionsFromJson(json);

  static const toJsonFactory = _$LinkPermissionsToJson;
  Map<String, dynamic> toJson() => _$LinkPermissionsToJson(this);

  @JsonKey(name: 'download', includeIfNull: false)
  final bool download;
  @JsonKey(name: 'upload', includeIfNull: false)
  final bool upload;
  @JsonKey(name: 'view', includeIfNull: false)
  final bool view;
  static const fromJsonFactory = _$LinkPermissionsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkPermissions &&
            (identical(other.download, download) || const DeepCollectionEquality().equals(other.download, download)) &&
            (identical(other.upload, upload) || const DeepCollectionEquality().equals(other.upload, upload)) &&
            (identical(other.view, view) || const DeepCollectionEquality().equals(other.view, view)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(download) ^
      const DeepCollectionEquality().hash(upload) ^
      const DeepCollectionEquality().hash(view) ^
      runtimeType.hashCode;
}

extension $LinkPermissionsExtension on LinkPermissions {
  LinkPermissions copyWith({bool? download, bool? upload, bool? view}) {
    return LinkPermissions(download: download ?? this.download, upload: upload ?? this.upload, view: view ?? this.view);
  }

  LinkPermissions copyWithWrapped({Wrapped<bool>? download, Wrapped<bool>? upload, Wrapped<bool>? view}) {
    return LinkPermissions(
      download: (download != null ? download.value : this.download),
      upload: (upload != null ? upload.value : this.upload),
      view: (view != null ? view.value : this.view),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkPreview {
  const LinkPreview({
    this.description,
    required this.hasIcon,
    required this.hasImage,
    required this.siteName,
    this.title,
    required this.url,
  });

  factory LinkPreview.fromJson(Map<String, dynamic> json) => _$LinkPreviewFromJson(json);

  static const toJsonFactory = _$LinkPreviewToJson;
  Map<String, dynamic> toJson() => _$LinkPreviewToJson(this);

  @JsonKey(name: 'description', includeIfNull: false)
  final String? description;
  @JsonKey(name: 'hasIcon', includeIfNull: false)
  final bool hasIcon;
  @JsonKey(name: 'hasImage', includeIfNull: false)
  final bool hasImage;
  @JsonKey(name: 'siteName', includeIfNull: false)
  final String siteName;
  @JsonKey(name: 'title', includeIfNull: false)
  final String? title;
  @JsonKey(name: 'url', includeIfNull: false)
  final String url;
  static const fromJsonFactory = _$LinkPreviewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkPreview &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(other.description, description)) &&
            (identical(other.hasIcon, hasIcon) || const DeepCollectionEquality().equals(other.hasIcon, hasIcon)) &&
            (identical(other.hasImage, hasImage) || const DeepCollectionEquality().equals(other.hasImage, hasImage)) &&
            (identical(other.siteName, siteName) || const DeepCollectionEquality().equals(other.siteName, siteName)) &&
            (identical(other.title, title) || const DeepCollectionEquality().equals(other.title, title)) &&
            (identical(other.url, url) || const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(hasIcon) ^
      const DeepCollectionEquality().hash(hasImage) ^
      const DeepCollectionEquality().hash(siteName) ^
      const DeepCollectionEquality().hash(title) ^
      const DeepCollectionEquality().hash(url) ^
      runtimeType.hashCode;
}

extension $LinkPreviewExtension on LinkPreview {
  LinkPreview copyWith({
    String? description,
    bool? hasIcon,
    bool? hasImage,
    String? siteName,
    String? title,
    String? url,
  }) {
    return LinkPreview(
      description: description ?? this.description,
      hasIcon: hasIcon ?? this.hasIcon,
      hasImage: hasImage ?? this.hasImage,
      siteName: siteName ?? this.siteName,
      title: title ?? this.title,
      url: url ?? this.url,
    );
  }

  LinkPreview copyWithWrapped({
    Wrapped<String?>? description,
    Wrapped<bool>? hasIcon,
    Wrapped<bool>? hasImage,
    Wrapped<String>? siteName,
    Wrapped<String?>? title,
    Wrapped<String>? url,
  }) {
    return LinkPreview(
      description: (description != null ? description.value : this.description),
      hasIcon: (hasIcon != null ? hasIcon.value : this.hasIcon),
      hasImage: (hasImage != null ? hasImage.value : this.hasImage),
      siteName: (siteName != null ? siteName.value : this.siteName),
      title: (title != null ? title.value : this.title),
      url: (url != null ? url.value : this.url),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkUnlock {
  const LinkUnlock({required this.expiresAt, required this.info, required this.root, required this.token});

  factory LinkUnlock.fromJson(Map<String, dynamic> json) => _$LinkUnlockFromJson(json);

  static const toJsonFactory = _$LinkUnlockToJson;
  Map<String, dynamic> toJson() => _$LinkUnlockToJson(this);

  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime expiresAt;
  @JsonKey(name: 'info', includeIfNull: false)
  final LinkInfo info;
  @JsonKey(name: 'root', includeIfNull: false)
  final Entry root;
  @JsonKey(name: 'token', includeIfNull: false)
  final String token;
  static const fromJsonFactory = _$LinkUnlockFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkUnlock &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.info, info) || const DeepCollectionEquality().equals(other.info, info)) &&
            (identical(other.root, root) || const DeepCollectionEquality().equals(other.root, root)) &&
            (identical(other.token, token) || const DeepCollectionEquality().equals(other.token, token)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(info) ^
      const DeepCollectionEquality().hash(root) ^
      const DeepCollectionEquality().hash(token) ^
      runtimeType.hashCode;
}

extension $LinkUnlockExtension on LinkUnlock {
  LinkUnlock copyWith({DateTime? expiresAt, LinkInfo? info, Entry? root, String? token}) {
    return LinkUnlock(
      expiresAt: expiresAt ?? this.expiresAt,
      info: info ?? this.info,
      root: root ?? this.root,
      token: token ?? this.token,
    );
  }

  LinkUnlock copyWithWrapped({
    Wrapped<DateTime>? expiresAt,
    Wrapped<LinkInfo>? info,
    Wrapped<Entry>? root,
    Wrapped<String>? token,
  }) {
    return LinkUnlock(
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      info: (info != null ? info.value : this.info),
      root: (root != null ? root.value : this.root),
      token: (token != null ? token.value : this.token),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkedIdentity {
  const LinkedIdentity({
    required this.createdAt,
    required this.email,
    required this.id,
    required this.preset,
    required this.providerId,
    required this.providerLabel,
  });

  factory LinkedIdentity.fromJson(Map<String, dynamic> json) => _$LinkedIdentityFromJson(json);

  static const toJsonFactory = _$LinkedIdentityToJson;
  Map<String, dynamic> toJson() => _$LinkedIdentityToJson(this);

  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'email', includeIfNull: false)
  final String email;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'preset', includeIfNull: false)
  final String preset;
  @JsonKey(name: 'providerId', includeIfNull: false)
  final String providerId;
  @JsonKey(name: 'providerLabel', includeIfNull: false)
  final String providerLabel;
  static const fromJsonFactory = _$LinkedIdentityFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkedIdentity &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.email, email) || const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.preset, preset) || const DeepCollectionEquality().equals(other.preset, preset)) &&
            (identical(other.providerId, providerId) ||
                const DeepCollectionEquality().equals(other.providerId, providerId)) &&
            (identical(other.providerLabel, providerLabel) ||
                const DeepCollectionEquality().equals(other.providerLabel, providerLabel)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(preset) ^
      const DeepCollectionEquality().hash(providerId) ^
      const DeepCollectionEquality().hash(providerLabel) ^
      runtimeType.hashCode;
}

extension $LinkedIdentityExtension on LinkedIdentity {
  LinkedIdentity copyWith({
    DateTime? createdAt,
    String? email,
    int? id,
    String? preset,
    String? providerId,
    String? providerLabel,
  }) {
    return LinkedIdentity(
      createdAt: createdAt ?? this.createdAt,
      email: email ?? this.email,
      id: id ?? this.id,
      preset: preset ?? this.preset,
      providerId: providerId ?? this.providerId,
      providerLabel: providerLabel ?? this.providerLabel,
    );
  }

  LinkedIdentity copyWithWrapped({
    Wrapped<DateTime>? createdAt,
    Wrapped<String>? email,
    Wrapped<int>? id,
    Wrapped<String>? preset,
    Wrapped<String>? providerId,
    Wrapped<String>? providerLabel,
  }) {
    return LinkedIdentity(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      email: (email != null ? email.value : this.email),
      id: (id != null ? id.value : this.id),
      preset: (preset != null ? preset.value : this.preset),
      providerId: (providerId != null ? providerId.value : this.providerId),
      providerLabel: (providerLabel != null ? providerLabel.value : this.providerLabel),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LinkedProvider {
  const LinkedProvider({required this.providerId});

  factory LinkedProvider.fromJson(Map<String, dynamic> json) => _$LinkedProviderFromJson(json);

  static const toJsonFactory = _$LinkedProviderToJson;
  Map<String, dynamic> toJson() => _$LinkedProviderToJson(this);

  @JsonKey(name: 'providerId', includeIfNull: false)
  final String providerId;
  static const fromJsonFactory = _$LinkedProviderFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinkedProvider &&
            (identical(other.providerId, providerId) ||
                const DeepCollectionEquality().equals(other.providerId, providerId)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(providerId) ^ runtimeType.hashCode;
}

extension $LinkedProviderExtension on LinkedProvider {
  LinkedProvider copyWith({String? providerId}) {
    return LinkedProvider(providerId: providerId ?? this.providerId);
  }

  LinkedProvider copyWithWrapped({Wrapped<String>? providerId}) {
    return LinkedProvider(providerId: (providerId != null ? providerId.value : this.providerId));
  }
}

@JsonSerializable(explicitToJson: true)
class LinksResponse {
  const LinksResponse({this.incoming, this.outgoing});

  factory LinksResponse.fromJson(Map<String, dynamic> json) => _$LinksResponseFromJson(json);

  static const toJsonFactory = _$LinksResponseToJson;
  Map<String, dynamic> toJson() => _$LinksResponseToJson(this);

  @JsonKey(name: 'incoming', includeIfNull: false, defaultValue: <Incoming>[])
  final List<Incoming>? incoming;
  @JsonKey(name: 'outgoing', includeIfNull: false, defaultValue: <Outgoing>[])
  final List<Outgoing>? outgoing;
  static const fromJsonFactory = _$LinksResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LinksResponse &&
            (identical(other.incoming, incoming) || const DeepCollectionEquality().equals(other.incoming, incoming)) &&
            (identical(other.outgoing, outgoing) || const DeepCollectionEquality().equals(other.outgoing, outgoing)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(incoming) ^
      const DeepCollectionEquality().hash(outgoing) ^
      runtimeType.hashCode;
}

extension $LinksResponseExtension on LinksResponse {
  LinksResponse copyWith({List<Incoming>? incoming, List<Outgoing>? outgoing}) {
    return LinksResponse(incoming: incoming ?? this.incoming, outgoing: outgoing ?? this.outgoing);
  }

  LinksResponse copyWithWrapped({Wrapped<List<Incoming>?>? incoming, Wrapped<List<Outgoing>?>? outgoing}) {
    return LinksResponse(
      incoming: (incoming != null ? incoming.value : this.incoming),
      outgoing: (outgoing != null ? outgoing.value : this.outgoing),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ListResponse {
  const ListResponse({this.entries, required this.indexing, this.mount, required this.path});

  factory ListResponse.fromJson(Map<String, dynamic> json) => _$ListResponseFromJson(json);

  static const toJsonFactory = _$ListResponseToJson;
  Map<String, dynamic> toJson() => _$ListResponseToJson(this);

  @JsonKey(name: 'entries', includeIfNull: false, defaultValue: <Entry>[])
  final List<Entry>? entries;
  @JsonKey(name: 'indexing', includeIfNull: false)
  final bool indexing;
  @JsonKey(name: 'mount', includeIfNull: false)
  final Mount? mount;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  static const fromJsonFactory = _$ListResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ListResponse &&
            (identical(other.entries, entries) || const DeepCollectionEquality().equals(other.entries, entries)) &&
            (identical(other.indexing, indexing) || const DeepCollectionEquality().equals(other.indexing, indexing)) &&
            (identical(other.mount, mount) || const DeepCollectionEquality().equals(other.mount, mount)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(entries) ^
      const DeepCollectionEquality().hash(indexing) ^
      const DeepCollectionEquality().hash(mount) ^
      const DeepCollectionEquality().hash(path) ^
      runtimeType.hashCode;
}

extension $ListResponseExtension on ListResponse {
  ListResponse copyWith({List<Entry>? entries, bool? indexing, Mount? mount, String? path}) {
    return ListResponse(
      entries: entries ?? this.entries,
      indexing: indexing ?? this.indexing,
      mount: mount ?? this.mount,
      path: path ?? this.path,
    );
  }

  ListResponse copyWithWrapped({
    Wrapped<List<Entry>?>? entries,
    Wrapped<bool>? indexing,
    Wrapped<Mount?>? mount,
    Wrapped<String>? path,
  }) {
    return ListResponse(
      entries: (entries != null ? entries.value : this.entries),
      indexing: (indexing != null ? indexing.value : this.indexing),
      mount: (mount != null ? mount.value : this.mount),
      path: (path != null ? path.value : this.path),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LiveTransfer {
  const LiveTransfer({
    required this.bytes,
    this.clientId,
    required this.device,
    required this.direction,
    required this.id,
    required this.path,
    required this.rate,
    required this.startedAt,
    this.total,
    required this.userId,
    required this.username,
    this.via,
  });

  factory LiveTransfer.fromJson(Map<String, dynamic> json) => _$LiveTransferFromJson(json);

  static const toJsonFactory = _$LiveTransferToJson;
  Map<String, dynamic> toJson() => _$LiveTransferToJson(this);

  @JsonKey(name: 'bytes', includeIfNull: false)
  final int bytes;
  @JsonKey(name: 'clientId', includeIfNull: false)
  final String? clientId;
  @JsonKey(name: 'device', includeIfNull: false)
  final String device;
  @JsonKey(
    name: 'direction',
    includeIfNull: false,
    toJson: liveTransferDirectionToJson,
    fromJson: liveTransferDirectionFromJson,
  )
  final enums.LiveTransferDirection direction;
  @JsonKey(name: 'id', includeIfNull: false)
  final String id;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'rate', includeIfNull: false)
  final int rate;
  @JsonKey(name: 'startedAt', includeIfNull: false)
  final DateTime startedAt;
  @JsonKey(name: 'total', includeIfNull: false)
  final int? total;
  @JsonKey(name: 'userId', includeIfNull: false)
  final int userId;
  @JsonKey(name: 'username', includeIfNull: false)
  final String username;
  @JsonKey(name: 'via', includeIfNull: false)
  final String? via;
  static const fromJsonFactory = _$LiveTransferFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LiveTransfer &&
            (identical(other.bytes, bytes) || const DeepCollectionEquality().equals(other.bytes, bytes)) &&
            (identical(other.clientId, clientId) || const DeepCollectionEquality().equals(other.clientId, clientId)) &&
            (identical(other.device, device) || const DeepCollectionEquality().equals(other.device, device)) &&
            (identical(other.direction, direction) ||
                const DeepCollectionEquality().equals(other.direction, direction)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.rate, rate) || const DeepCollectionEquality().equals(other.rate, rate)) &&
            (identical(other.startedAt, startedAt) ||
                const DeepCollectionEquality().equals(other.startedAt, startedAt)) &&
            (identical(other.total, total) || const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.userId, userId) || const DeepCollectionEquality().equals(other.userId, userId)) &&
            (identical(other.username, username) || const DeepCollectionEquality().equals(other.username, username)) &&
            (identical(other.via, via) || const DeepCollectionEquality().equals(other.via, via)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(bytes) ^
      const DeepCollectionEquality().hash(clientId) ^
      const DeepCollectionEquality().hash(device) ^
      const DeepCollectionEquality().hash(direction) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(rate) ^
      const DeepCollectionEquality().hash(startedAt) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(userId) ^
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(via) ^
      runtimeType.hashCode;
}

extension $LiveTransferExtension on LiveTransfer {
  LiveTransfer copyWith({
    int? bytes,
    String? clientId,
    String? device,
    enums.LiveTransferDirection? direction,
    String? id,
    String? path,
    int? rate,
    DateTime? startedAt,
    int? total,
    int? userId,
    String? username,
    String? via,
  }) {
    return LiveTransfer(
      bytes: bytes ?? this.bytes,
      clientId: clientId ?? this.clientId,
      device: device ?? this.device,
      direction: direction ?? this.direction,
      id: id ?? this.id,
      path: path ?? this.path,
      rate: rate ?? this.rate,
      startedAt: startedAt ?? this.startedAt,
      total: total ?? this.total,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      via: via ?? this.via,
    );
  }

  LiveTransfer copyWithWrapped({
    Wrapped<int>? bytes,
    Wrapped<String?>? clientId,
    Wrapped<String>? device,
    Wrapped<enums.LiveTransferDirection>? direction,
    Wrapped<String>? id,
    Wrapped<String>? path,
    Wrapped<int>? rate,
    Wrapped<DateTime>? startedAt,
    Wrapped<int?>? total,
    Wrapped<int>? userId,
    Wrapped<String>? username,
    Wrapped<String?>? via,
  }) {
    return LiveTransfer(
      bytes: (bytes != null ? bytes.value : this.bytes),
      clientId: (clientId != null ? clientId.value : this.clientId),
      device: (device != null ? device.value : this.device),
      direction: (direction != null ? direction.value : this.direction),
      id: (id != null ? id.value : this.id),
      path: (path != null ? path.value : this.path),
      rate: (rate != null ? rate.value : this.rate),
      startedAt: (startedAt != null ? startedAt.value : this.startedAt),
      total: (total != null ? total.value : this.total),
      userId: (userId != null ? userId.value : this.userId),
      username: (username != null ? username.value : this.username),
      via: (via != null ? via.value : this.via),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LiveTransfers {
  const LiveTransfers({this.transfers});

  factory LiveTransfers.fromJson(Map<String, dynamic> json) => _$LiveTransfersFromJson(json);

  static const toJsonFactory = _$LiveTransfersToJson;
  Map<String, dynamic> toJson() => _$LiveTransfersToJson(this);

  @JsonKey(name: 'transfers', includeIfNull: false, defaultValue: <LiveTransfer>[])
  final List<LiveTransfer>? transfers;
  static const fromJsonFactory = _$LiveTransfersFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LiveTransfers &&
            (identical(other.transfers, transfers) ||
                const DeepCollectionEquality().equals(other.transfers, transfers)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(transfers) ^ runtimeType.hashCode;
}

extension $LiveTransfersExtension on LiveTransfers {
  LiveTransfers copyWith({List<LiveTransfer>? transfers}) {
    return LiveTransfers(transfers: transfers ?? this.transfers);
  }

  LiveTransfers copyWithWrapped({Wrapped<List<LiveTransfer>?>? transfers}) {
    return LiveTransfers(transfers: (transfers != null ? transfers.value : this.transfers));
  }
}

@JsonSerializable(explicitToJson: true)
class LogComponents {
  const LogComponents({this.components});

  factory LogComponents.fromJson(Map<String, dynamic> json) => _$LogComponentsFromJson(json);

  static const toJsonFactory = _$LogComponentsToJson;
  Map<String, dynamic> toJson() => _$LogComponentsToJson(this);

  @JsonKey(name: 'components', includeIfNull: false, defaultValue: <String>[])
  final List<String>? components;
  static const fromJsonFactory = _$LogComponentsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LogComponents &&
            (identical(other.components, components) ||
                const DeepCollectionEquality().equals(other.components, components)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(components) ^ runtimeType.hashCode;
}

extension $LogComponentsExtension on LogComponents {
  LogComponents copyWith({List<String>? components}) {
    return LogComponents(components: components ?? this.components);
  }

  LogComponents copyWithWrapped({Wrapped<List<String>?>? components}) {
    return LogComponents(components: (components != null ? components.value : this.components));
  }
}

@JsonSerializable(explicitToJson: true)
class LogEntry {
  const LogEntry({
    this.bytes,
    this.count,
    required this.createdAt,
    required this.detail,
    required this.device,
    this.durationMs,
    this.fromPath,
    required this.id,
    required this.isDir,
    required this.kind,
    required this.path,
    this.size,
    required this.status,
    required this.userId,
    required this.username,
    this.via,
  });

  factory LogEntry.fromJson(Map<String, dynamic> json) => _$LogEntryFromJson(json);

  static const toJsonFactory = _$LogEntryToJson;
  Map<String, dynamic> toJson() => _$LogEntryToJson(this);

  @JsonKey(name: 'bytes', includeIfNull: false)
  final int? bytes;
  @JsonKey(name: 'count', includeIfNull: false)
  final int? count;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'detail', includeIfNull: false)
  final String detail;
  @JsonKey(name: 'device', includeIfNull: false)
  final String device;
  @JsonKey(name: 'durationMs', includeIfNull: false)
  final int? durationMs;
  @JsonKey(name: 'fromPath', includeIfNull: false)
  final String? fromPath;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'isDir', includeIfNull: false)
  final bool isDir;
  @JsonKey(name: 'kind', includeIfNull: false, toJson: logEntryKindToJson, fromJson: logEntryKindFromJson)
  final enums.LogEntryKind kind;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'size', includeIfNull: false)
  final int? size;
  @JsonKey(name: 'status', includeIfNull: false, toJson: logEntryStatusToJson, fromJson: logEntryStatusFromJson)
  final enums.LogEntryStatus status;
  @JsonKey(name: 'userId', includeIfNull: false)
  final int userId;
  @JsonKey(name: 'username', includeIfNull: false)
  final String username;
  @JsonKey(name: 'via', includeIfNull: false)
  final String? via;
  static const fromJsonFactory = _$LogEntryFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LogEntry &&
            (identical(other.bytes, bytes) || const DeepCollectionEquality().equals(other.bytes, bytes)) &&
            (identical(other.count, count) || const DeepCollectionEquality().equals(other.count, count)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.detail, detail) || const DeepCollectionEquality().equals(other.detail, detail)) &&
            (identical(other.device, device) || const DeepCollectionEquality().equals(other.device, device)) &&
            (identical(other.durationMs, durationMs) ||
                const DeepCollectionEquality().equals(other.durationMs, durationMs)) &&
            (identical(other.fromPath, fromPath) || const DeepCollectionEquality().equals(other.fromPath, fromPath)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.isDir, isDir) || const DeepCollectionEquality().equals(other.isDir, isDir)) &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.status, status) || const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.userId, userId) || const DeepCollectionEquality().equals(other.userId, userId)) &&
            (identical(other.username, username) || const DeepCollectionEquality().equals(other.username, username)) &&
            (identical(other.via, via) || const DeepCollectionEquality().equals(other.via, via)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(bytes) ^
      const DeepCollectionEquality().hash(count) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(detail) ^
      const DeepCollectionEquality().hash(device) ^
      const DeepCollectionEquality().hash(durationMs) ^
      const DeepCollectionEquality().hash(fromPath) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(isDir) ^
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(userId) ^
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(via) ^
      runtimeType.hashCode;
}

extension $LogEntryExtension on LogEntry {
  LogEntry copyWith({
    int? bytes,
    int? count,
    DateTime? createdAt,
    String? detail,
    String? device,
    int? durationMs,
    String? fromPath,
    int? id,
    bool? isDir,
    enums.LogEntryKind? kind,
    String? path,
    int? size,
    enums.LogEntryStatus? status,
    int? userId,
    String? username,
    String? via,
  }) {
    return LogEntry(
      bytes: bytes ?? this.bytes,
      count: count ?? this.count,
      createdAt: createdAt ?? this.createdAt,
      detail: detail ?? this.detail,
      device: device ?? this.device,
      durationMs: durationMs ?? this.durationMs,
      fromPath: fromPath ?? this.fromPath,
      id: id ?? this.id,
      isDir: isDir ?? this.isDir,
      kind: kind ?? this.kind,
      path: path ?? this.path,
      size: size ?? this.size,
      status: status ?? this.status,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      via: via ?? this.via,
    );
  }

  LogEntry copyWithWrapped({
    Wrapped<int?>? bytes,
    Wrapped<int?>? count,
    Wrapped<DateTime>? createdAt,
    Wrapped<String>? detail,
    Wrapped<String>? device,
    Wrapped<int?>? durationMs,
    Wrapped<String?>? fromPath,
    Wrapped<int>? id,
    Wrapped<bool>? isDir,
    Wrapped<enums.LogEntryKind>? kind,
    Wrapped<String>? path,
    Wrapped<int?>? size,
    Wrapped<enums.LogEntryStatus>? status,
    Wrapped<int>? userId,
    Wrapped<String>? username,
    Wrapped<String?>? via,
  }) {
    return LogEntry(
      bytes: (bytes != null ? bytes.value : this.bytes),
      count: (count != null ? count.value : this.count),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      detail: (detail != null ? detail.value : this.detail),
      device: (device != null ? device.value : this.device),
      durationMs: (durationMs != null ? durationMs.value : this.durationMs),
      fromPath: (fromPath != null ? fromPath.value : this.fromPath),
      id: (id != null ? id.value : this.id),
      isDir: (isDir != null ? isDir.value : this.isDir),
      kind: (kind != null ? kind.value : this.kind),
      path: (path != null ? path.value : this.path),
      size: (size != null ? size.value : this.size),
      status: (status != null ? status.value : this.status),
      userId: (userId != null ? userId.value : this.userId),
      username: (username != null ? username.value : this.username),
      via: (via != null ? via.value : this.via),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LogFiles {
  const LogFiles({this.files});

  factory LogFiles.fromJson(Map<String, dynamic> json) => _$LogFilesFromJson(json);

  static const toJsonFactory = _$LogFilesToJson;
  Map<String, dynamic> toJson() => _$LogFilesToJson(this);

  @JsonKey(name: 'files', includeIfNull: false, defaultValue: <ServerLogFile>[])
  final List<ServerLogFile>? files;
  static const fromJsonFactory = _$LogFilesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LogFiles &&
            (identical(other.files, files) || const DeepCollectionEquality().equals(other.files, files)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(files) ^ runtimeType.hashCode;
}

extension $LogFilesExtension on LogFiles {
  LogFiles copyWith({List<ServerLogFile>? files}) {
    return LogFiles(files: files ?? this.files);
  }

  LogFiles copyWithWrapped({Wrapped<List<ServerLogFile>?>? files}) {
    return LogFiles(files: (files != null ? files.value : this.files));
  }
}

@JsonSerializable(explicitToJson: true)
class LogPage {
  const LogPage({this.entries, required this.nextCursor});

  factory LogPage.fromJson(Map<String, dynamic> json) => _$LogPageFromJson(json);

  static const toJsonFactory = _$LogPageToJson;
  Map<String, dynamic> toJson() => _$LogPageToJson(this);

  @JsonKey(name: 'entries', includeIfNull: false, defaultValue: <LogEntry>[])
  final List<LogEntry>? entries;
  @JsonKey(name: 'nextCursor', includeIfNull: false)
  final int nextCursor;
  static const fromJsonFactory = _$LogPageFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LogPage &&
            (identical(other.entries, entries) || const DeepCollectionEquality().equals(other.entries, entries)) &&
            (identical(other.nextCursor, nextCursor) ||
                const DeepCollectionEquality().equals(other.nextCursor, nextCursor)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(entries) ^
      const DeepCollectionEquality().hash(nextCursor) ^
      runtimeType.hashCode;
}

extension $LogPageExtension on LogPage {
  LogPage copyWith({List<LogEntry>? entries, int? nextCursor}) {
    return LogPage(entries: entries ?? this.entries, nextCursor: nextCursor ?? this.nextCursor);
  }

  LogPage copyWithWrapped({Wrapped<List<LogEntry>?>? entries, Wrapped<int>? nextCursor}) {
    return LogPage(
      entries: (entries != null ? entries.value : this.entries),
      nextCursor: (nextCursor != null ? nextCursor.value : this.nextCursor),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LoginRequest {
  const LoginRequest({
    required this.address,
    required this.createdAt,
    required this.device,
    required this.expiresAt,
    required this.id,
    this.resolution,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);

  static const toJsonFactory = _$LoginRequestToJson;
  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);

  @JsonKey(name: 'address', includeIfNull: false)
  final String address;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'device', includeIfNull: false)
  final String device;
  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime expiresAt;
  @JsonKey(name: 'id', includeIfNull: false)
  final String id;
  @JsonKey(
    name: 'resolution',
    includeIfNull: false,
    toJson: loginRequestResolutionNullableToJson,
    fromJson: loginRequestResolutionNullableFromJson,
  )
  final enums.LoginRequestResolution? resolution;
  static const fromJsonFactory = _$LoginRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LoginRequest &&
            (identical(other.address, address) || const DeepCollectionEquality().equals(other.address, address)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.device, device) || const DeepCollectionEquality().equals(other.device, device)) &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.resolution, resolution) ||
                const DeepCollectionEquality().equals(other.resolution, resolution)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(device) ^
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(resolution) ^
      runtimeType.hashCode;
}

extension $LoginRequestExtension on LoginRequest {
  LoginRequest copyWith({
    String? address,
    DateTime? createdAt,
    String? device,
    DateTime? expiresAt,
    String? id,
    enums.LoginRequestResolution? resolution,
  }) {
    return LoginRequest(
      address: address ?? this.address,
      createdAt: createdAt ?? this.createdAt,
      device: device ?? this.device,
      expiresAt: expiresAt ?? this.expiresAt,
      id: id ?? this.id,
      resolution: resolution ?? this.resolution,
    );
  }

  LoginRequest copyWithWrapped({
    Wrapped<String>? address,
    Wrapped<DateTime>? createdAt,
    Wrapped<String>? device,
    Wrapped<DateTime>? expiresAt,
    Wrapped<String>? id,
    Wrapped<enums.LoginRequestResolution?>? resolution,
  }) {
    return LoginRequest(
      address: (address != null ? address.value : this.address),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      device: (device != null ? device.value : this.device),
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      id: (id != null ? id.value : this.id),
      resolution: (resolution != null ? resolution.value : this.resolution),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Manifest {
  const Manifest({this.chunks, required this.hash, required this.path, required this.rev, required this.size});

  factory Manifest.fromJson(Map<String, dynamic> json) => _$ManifestFromJson(json);

  static const toJsonFactory = _$ManifestToJson;
  Map<String, dynamic> toJson() => _$ManifestToJson(this);

  @JsonKey(name: 'chunks', includeIfNull: false, defaultValue: <Chunk>[])
  final List<Chunk>? chunks;
  @JsonKey(name: 'hash', includeIfNull: false)
  final String hash;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'rev', includeIfNull: false)
  final int rev;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  static const fromJsonFactory = _$ManifestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Manifest &&
            (identical(other.chunks, chunks) || const DeepCollectionEquality().equals(other.chunks, chunks)) &&
            (identical(other.hash, hash) || const DeepCollectionEquality().equals(other.hash, hash)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.rev, rev) || const DeepCollectionEquality().equals(other.rev, rev)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(chunks) ^
      const DeepCollectionEquality().hash(hash) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(rev) ^
      const DeepCollectionEquality().hash(size) ^
      runtimeType.hashCode;
}

extension $ManifestExtension on Manifest {
  Manifest copyWith({List<Chunk>? chunks, String? hash, String? path, int? rev, int? size}) {
    return Manifest(
      chunks: chunks ?? this.chunks,
      hash: hash ?? this.hash,
      path: path ?? this.path,
      rev: rev ?? this.rev,
      size: size ?? this.size,
    );
  }

  Manifest copyWithWrapped({
    Wrapped<List<Chunk>?>? chunks,
    Wrapped<String>? hash,
    Wrapped<String>? path,
    Wrapped<int>? rev,
    Wrapped<int>? size,
  }) {
    return Manifest(
      chunks: (chunks != null ? chunks.value : this.chunks),
      hash: (hash != null ? hash.value : this.hash),
      path: (path != null ? path.value : this.path),
      rev: (rev != null ? rev.value : this.rev),
      size: (size != null ? size.value : this.size),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class MarkNotificationsReadInputBody {
  const MarkNotificationsReadInputBody({required this.upTo});

  factory MarkNotificationsReadInputBody.fromJson(Map<String, dynamic> json) =>
      _$MarkNotificationsReadInputBodyFromJson(json);

  static const toJsonFactory = _$MarkNotificationsReadInputBodyToJson;
  Map<String, dynamic> toJson() => _$MarkNotificationsReadInputBodyToJson(this);

  @JsonKey(name: 'upTo', includeIfNull: false)
  final int upTo;
  static const fromJsonFactory = _$MarkNotificationsReadInputBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is MarkNotificationsReadInputBody &&
            (identical(other.upTo, upTo) || const DeepCollectionEquality().equals(other.upTo, upTo)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(upTo) ^ runtimeType.hashCode;
}

extension $MarkNotificationsReadInputBodyExtension on MarkNotificationsReadInputBody {
  MarkNotificationsReadInputBody copyWith({int? upTo}) {
    return MarkNotificationsReadInputBody(upTo: upTo ?? this.upTo);
  }

  MarkNotificationsReadInputBody copyWithWrapped({Wrapped<int>? upTo}) {
    return MarkNotificationsReadInputBody(upTo: (upTo != null ? upTo.value : this.upTo));
  }
}

@JsonSerializable(explicitToJson: true)
class Match {
  const Match({required this.entry, this.nameMatches, required this.score, this.snippet, this.snippetMatches});

  factory Match.fromJson(Map<String, dynamic> json) => _$MatchFromJson(json);

  static const toJsonFactory = _$MatchToJson;
  Map<String, dynamic> toJson() => _$MatchToJson(this);

  @JsonKey(name: 'entry', includeIfNull: false)
  final Entry entry;
  @JsonKey(name: 'nameMatches', includeIfNull: false, defaultValue: <TextSpan>[])
  final List<TextSpan>? nameMatches;
  @JsonKey(name: 'score', includeIfNull: false)
  final double score;
  @JsonKey(name: 'snippet', includeIfNull: false)
  final String? snippet;
  @JsonKey(name: 'snippetMatches', includeIfNull: false, defaultValue: <TextSpan>[])
  final List<TextSpan>? snippetMatches;
  static const fromJsonFactory = _$MatchFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Match &&
            (identical(other.entry, entry) || const DeepCollectionEquality().equals(other.entry, entry)) &&
            (identical(other.nameMatches, nameMatches) ||
                const DeepCollectionEquality().equals(other.nameMatches, nameMatches)) &&
            (identical(other.score, score) || const DeepCollectionEquality().equals(other.score, score)) &&
            (identical(other.snippet, snippet) || const DeepCollectionEquality().equals(other.snippet, snippet)) &&
            (identical(other.snippetMatches, snippetMatches) ||
                const DeepCollectionEquality().equals(other.snippetMatches, snippetMatches)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(entry) ^
      const DeepCollectionEquality().hash(nameMatches) ^
      const DeepCollectionEquality().hash(score) ^
      const DeepCollectionEquality().hash(snippet) ^
      const DeepCollectionEquality().hash(snippetMatches) ^
      runtimeType.hashCode;
}

extension $MatchExtension on Match {
  Match copyWith({
    Entry? entry,
    List<TextSpan>? nameMatches,
    double? score,
    String? snippet,
    List<TextSpan>? snippetMatches,
  }) {
    return Match(
      entry: entry ?? this.entry,
      nameMatches: nameMatches ?? this.nameMatches,
      score: score ?? this.score,
      snippet: snippet ?? this.snippet,
      snippetMatches: snippetMatches ?? this.snippetMatches,
    );
  }

  Match copyWithWrapped({
    Wrapped<Entry>? entry,
    Wrapped<List<TextSpan>?>? nameMatches,
    Wrapped<double>? score,
    Wrapped<String?>? snippet,
    Wrapped<List<TextSpan>?>? snippetMatches,
  }) {
    return Match(
      entry: (entry != null ? entry.value : this.entry),
      nameMatches: (nameMatches != null ? nameMatches.value : this.nameMatches),
      score: (score != null ? score.value : this.score),
      snippet: (snippet != null ? snippet.value : this.snippet),
      snippetMatches: (snippetMatches != null ? snippetMatches.value : this.snippetMatches),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Member {
  const Member({required this.role, required this.user});

  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);

  static const toJsonFactory = _$MemberToJson;
  Map<String, dynamic> toJson() => _$MemberToJson(this);

  @JsonKey(name: 'role', includeIfNull: false, toJson: memberRoleToJson, fromJson: memberRoleFromJson)
  final enums.MemberRole role;
  @JsonKey(name: 'user', includeIfNull: false)
  final UserSummary user;
  static const fromJsonFactory = _$MemberFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Member &&
            (identical(other.role, role) || const DeepCollectionEquality().equals(other.role, role)) &&
            (identical(other.user, user) || const DeepCollectionEquality().equals(other.user, user)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(role) ^ const DeepCollectionEquality().hash(user) ^ runtimeType.hashCode;
}

extension $MemberExtension on Member {
  Member copyWith({enums.MemberRole? role, UserSummary? user}) {
    return Member(role: role ?? this.role, user: user ?? this.user);
  }

  Member copyWithWrapped({Wrapped<enums.MemberRole>? role, Wrapped<UserSummary>? user}) {
    return Member(role: (role != null ? role.value : this.role), user: (user != null ? user.value : this.user));
  }
}

@JsonSerializable(explicitToJson: true)
class Mount {
  const Mount({
    required this.canLeave,
    this.expiresAt,
    this.groups,
    required this.isDir,
    required this.kind,
    this.note,
    required this.owner,
    required this.ownerName,
    required this.path,
    required this.permissions,
    this.provider,
    this.server,
    required this.shareId,
    required this.sharedAt,
  });

  factory Mount.fromJson(Map<String, dynamic> json) => _$MountFromJson(json);

  static const toJsonFactory = _$MountToJson;
  Map<String, dynamic> toJson() => _$MountToJson(this);

  @JsonKey(name: 'canLeave', includeIfNull: false)
  final bool canLeave;
  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'groups', includeIfNull: false, defaultValue: <String>[])
  final List<String>? groups;
  @JsonKey(name: 'isDir', includeIfNull: false)
  final bool isDir;
  @JsonKey(name: 'kind', includeIfNull: false, toJson: mountKindToJson, fromJson: mountKindFromJson)
  final enums.MountKind kind;
  @JsonKey(name: 'note', includeIfNull: false)
  final String? note;
  @JsonKey(name: 'owner', includeIfNull: false)
  final String owner;
  @JsonKey(name: 'ownerName', includeIfNull: false)
  final String ownerName;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final MountPermissions permissions;
  @JsonKey(name: 'provider', includeIfNull: false)
  final String? provider;
  @JsonKey(name: 'server', includeIfNull: false)
  final String? server;
  @JsonKey(name: 'shareId', includeIfNull: false)
  final int shareId;
  @JsonKey(name: 'sharedAt', includeIfNull: false)
  final DateTime sharedAt;
  static const fromJsonFactory = _$MountFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Mount &&
            (identical(other.canLeave, canLeave) || const DeepCollectionEquality().equals(other.canLeave, canLeave)) &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.groups, groups) || const DeepCollectionEquality().equals(other.groups, groups)) &&
            (identical(other.isDir, isDir) || const DeepCollectionEquality().equals(other.isDir, isDir)) &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.note, note) || const DeepCollectionEquality().equals(other.note, note)) &&
            (identical(other.owner, owner) || const DeepCollectionEquality().equals(other.owner, owner)) &&
            (identical(other.ownerName, ownerName) ||
                const DeepCollectionEquality().equals(other.ownerName, ownerName)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.provider, provider) || const DeepCollectionEquality().equals(other.provider, provider)) &&
            (identical(other.server, server) || const DeepCollectionEquality().equals(other.server, server)) &&
            (identical(other.shareId, shareId) || const DeepCollectionEquality().equals(other.shareId, shareId)) &&
            (identical(other.sharedAt, sharedAt) || const DeepCollectionEquality().equals(other.sharedAt, sharedAt)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(canLeave) ^
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(groups) ^
      const DeepCollectionEquality().hash(isDir) ^
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(note) ^
      const DeepCollectionEquality().hash(owner) ^
      const DeepCollectionEquality().hash(ownerName) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(provider) ^
      const DeepCollectionEquality().hash(server) ^
      const DeepCollectionEquality().hash(shareId) ^
      const DeepCollectionEquality().hash(sharedAt) ^
      runtimeType.hashCode;
}

extension $MountExtension on Mount {
  Mount copyWith({
    bool? canLeave,
    DateTime? expiresAt,
    List<String>? groups,
    bool? isDir,
    enums.MountKind? kind,
    String? note,
    String? owner,
    String? ownerName,
    String? path,
    MountPermissions? permissions,
    String? provider,
    String? server,
    int? shareId,
    DateTime? sharedAt,
  }) {
    return Mount(
      canLeave: canLeave ?? this.canLeave,
      expiresAt: expiresAt ?? this.expiresAt,
      groups: groups ?? this.groups,
      isDir: isDir ?? this.isDir,
      kind: kind ?? this.kind,
      note: note ?? this.note,
      owner: owner ?? this.owner,
      ownerName: ownerName ?? this.ownerName,
      path: path ?? this.path,
      permissions: permissions ?? this.permissions,
      provider: provider ?? this.provider,
      server: server ?? this.server,
      shareId: shareId ?? this.shareId,
      sharedAt: sharedAt ?? this.sharedAt,
    );
  }

  Mount copyWithWrapped({
    Wrapped<bool>? canLeave,
    Wrapped<DateTime?>? expiresAt,
    Wrapped<List<String>?>? groups,
    Wrapped<bool>? isDir,
    Wrapped<enums.MountKind>? kind,
    Wrapped<String?>? note,
    Wrapped<String>? owner,
    Wrapped<String>? ownerName,
    Wrapped<String>? path,
    Wrapped<MountPermissions>? permissions,
    Wrapped<String?>? provider,
    Wrapped<String?>? server,
    Wrapped<int>? shareId,
    Wrapped<DateTime>? sharedAt,
  }) {
    return Mount(
      canLeave: (canLeave != null ? canLeave.value : this.canLeave),
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      groups: (groups != null ? groups.value : this.groups),
      isDir: (isDir != null ? isDir.value : this.isDir),
      kind: (kind != null ? kind.value : this.kind),
      note: (note != null ? note.value : this.note),
      owner: (owner != null ? owner.value : this.owner),
      ownerName: (ownerName != null ? ownerName.value : this.ownerName),
      path: (path != null ? path.value : this.path),
      permissions: (permissions != null ? permissions.value : this.permissions),
      provider: (provider != null ? provider.value : this.provider),
      server: (server != null ? server.value : this.server),
      shareId: (shareId != null ? shareId.value : this.shareId),
      sharedAt: (sharedAt != null ? sharedAt.value : this.sharedAt),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class MountPermissions {
  const MountPermissions({required this.create, required this.delete, required this.edit});

  factory MountPermissions.fromJson(Map<String, dynamic> json) => _$MountPermissionsFromJson(json);

  static const toJsonFactory = _$MountPermissionsToJson;
  Map<String, dynamic> toJson() => _$MountPermissionsToJson(this);

  @JsonKey(name: 'create', includeIfNull: false)
  final bool create;
  @JsonKey(name: 'delete', includeIfNull: false)
  final bool delete;
  @JsonKey(name: 'edit', includeIfNull: false)
  final bool edit;
  static const fromJsonFactory = _$MountPermissionsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is MountPermissions &&
            (identical(other.create, create) || const DeepCollectionEquality().equals(other.create, create)) &&
            (identical(other.delete, delete) || const DeepCollectionEquality().equals(other.delete, delete)) &&
            (identical(other.edit, edit) || const DeepCollectionEquality().equals(other.edit, edit)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(create) ^
      const DeepCollectionEquality().hash(delete) ^
      const DeepCollectionEquality().hash(edit) ^
      runtimeType.hashCode;
}

extension $MountPermissionsExtension on MountPermissions {
  MountPermissions copyWith({bool? create, bool? delete, bool? edit}) {
    return MountPermissions(create: create ?? this.create, delete: delete ?? this.delete, edit: edit ?? this.edit);
  }

  MountPermissions copyWithWrapped({Wrapped<bool>? create, Wrapped<bool>? delete, Wrapped<bool>? edit}) {
    return MountPermissions(
      create: (create != null ? create.value : this.create),
      delete: (delete != null ? delete.value : this.delete),
      edit: (edit != null ? edit.value : this.edit),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class MoveEventInputBody {
  const MoveEventInputBody({required this.calendarId});

  factory MoveEventInputBody.fromJson(Map<String, dynamic> json) => _$MoveEventInputBodyFromJson(json);

  static const toJsonFactory = _$MoveEventInputBodyToJson;
  Map<String, dynamic> toJson() => _$MoveEventInputBodyToJson(this);

  @JsonKey(name: 'calendarId', includeIfNull: false)
  final int calendarId;
  static const fromJsonFactory = _$MoveEventInputBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is MoveEventInputBody &&
            (identical(other.calendarId, calendarId) ||
                const DeepCollectionEquality().equals(other.calendarId, calendarId)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(calendarId) ^ runtimeType.hashCode;
}

extension $MoveEventInputBodyExtension on MoveEventInputBody {
  MoveEventInputBody copyWith({int? calendarId}) {
    return MoveEventInputBody(calendarId: calendarId ?? this.calendarId);
  }

  MoveEventInputBody copyWithWrapped({Wrapped<int>? calendarId}) {
    return MoveEventInputBody(calendarId: (calendarId != null ? calendarId.value : this.calendarId));
  }
}

@JsonSerializable(explicitToJson: true)
class MoveRequest {
  const MoveRequest({this.baseRev, required this.from, required this.to});

  factory MoveRequest.fromJson(Map<String, dynamic> json) => _$MoveRequestFromJson(json);

  static const toJsonFactory = _$MoveRequestToJson;
  Map<String, dynamic> toJson() => _$MoveRequestToJson(this);

  @JsonKey(name: 'baseRev', includeIfNull: false)
  final int? baseRev;
  @JsonKey(name: 'from', includeIfNull: false)
  final String from;
  @JsonKey(name: 'to', includeIfNull: false)
  final String to;
  static const fromJsonFactory = _$MoveRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is MoveRequest &&
            (identical(other.baseRev, baseRev) || const DeepCollectionEquality().equals(other.baseRev, baseRev)) &&
            (identical(other.from, from) || const DeepCollectionEquality().equals(other.from, from)) &&
            (identical(other.to, to) || const DeepCollectionEquality().equals(other.to, to)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(baseRev) ^
      const DeepCollectionEquality().hash(from) ^
      const DeepCollectionEquality().hash(to) ^
      runtimeType.hashCode;
}

extension $MoveRequestExtension on MoveRequest {
  MoveRequest copyWith({int? baseRev, String? from, String? to}) {
    return MoveRequest(baseRev: baseRev ?? this.baseRev, from: from ?? this.from, to: to ?? this.to);
  }

  MoveRequest copyWithWrapped({Wrapped<int?>? baseRev, Wrapped<String>? from, Wrapped<String>? to}) {
    return MoveRequest(
      baseRev: (baseRev != null ? baseRev.value : this.baseRev),
      from: (from != null ? from.value : this.from),
      to: (to != null ? to.value : this.to),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewAppPassword {
  const NewAppPassword({
    required this.createdAt,
    required this.id,
    required this.lastUsedAddress,
    this.lastUsedAt,
    required this.name,
    required this.readOnly,
    required this.token,
  });

  factory NewAppPassword.fromJson(Map<String, dynamic> json) => _$NewAppPasswordFromJson(json);

  static const toJsonFactory = _$NewAppPasswordToJson;
  Map<String, dynamic> toJson() => _$NewAppPasswordToJson(this);

  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'lastUsedAddress', includeIfNull: false)
  final String lastUsedAddress;
  @JsonKey(name: 'lastUsedAt', includeIfNull: false)
  final DateTime? lastUsedAt;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'readOnly', includeIfNull: false)
  final bool readOnly;
  @JsonKey(name: 'token', includeIfNull: false)
  final String token;
  static const fromJsonFactory = _$NewAppPasswordFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewAppPassword &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.lastUsedAddress, lastUsedAddress) ||
                const DeepCollectionEquality().equals(other.lastUsedAddress, lastUsedAddress)) &&
            (identical(other.lastUsedAt, lastUsedAt) ||
                const DeepCollectionEquality().equals(other.lastUsedAt, lastUsedAt)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.readOnly, readOnly) || const DeepCollectionEquality().equals(other.readOnly, readOnly)) &&
            (identical(other.token, token) || const DeepCollectionEquality().equals(other.token, token)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(lastUsedAddress) ^
      const DeepCollectionEquality().hash(lastUsedAt) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(readOnly) ^
      const DeepCollectionEquality().hash(token) ^
      runtimeType.hashCode;
}

extension $NewAppPasswordExtension on NewAppPassword {
  NewAppPassword copyWith({
    DateTime? createdAt,
    int? id,
    String? lastUsedAddress,
    DateTime? lastUsedAt,
    String? name,
    bool? readOnly,
    String? token,
  }) {
    return NewAppPassword(
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      lastUsedAddress: lastUsedAddress ?? this.lastUsedAddress,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      name: name ?? this.name,
      readOnly: readOnly ?? this.readOnly,
      token: token ?? this.token,
    );
  }

  NewAppPassword copyWithWrapped({
    Wrapped<DateTime>? createdAt,
    Wrapped<int>? id,
    Wrapped<String>? lastUsedAddress,
    Wrapped<DateTime?>? lastUsedAt,
    Wrapped<String>? name,
    Wrapped<bool>? readOnly,
    Wrapped<String>? token,
  }) {
    return NewAppPassword(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      id: (id != null ? id.value : this.id),
      lastUsedAddress: (lastUsedAddress != null ? lastUsedAddress.value : this.lastUsedAddress),
      lastUsedAt: (lastUsedAt != null ? lastUsedAt.value : this.lastUsedAt),
      name: (name != null ? name.value : this.name),
      readOnly: (readOnly != null ? readOnly.value : this.readOnly),
      token: (token != null ? token.value : this.token),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewAuthProvider {
  const NewAuthProvider({
    this.allowSignup,
    required this.clientId,
    required this.clientSecret,
    this.issuer,
    this.label,
    this.linkByEmail,
    required this.preset,
    this.realm,
    this.scopes,
    this.serverUrl,
    this.slug,
    this.tenantId,
    this.usernameClaim,
  });

  factory NewAuthProvider.fromJson(Map<String, dynamic> json) => _$NewAuthProviderFromJson(json);

  static const toJsonFactory = _$NewAuthProviderToJson;
  Map<String, dynamic> toJson() => _$NewAuthProviderToJson(this);

  @JsonKey(name: 'allowSignup', includeIfNull: false)
  final bool? allowSignup;
  @JsonKey(name: 'clientId', includeIfNull: false)
  final String clientId;
  @JsonKey(name: 'clientSecret', includeIfNull: false)
  final String clientSecret;
  @JsonKey(name: 'issuer', includeIfNull: false)
  final String? issuer;
  @JsonKey(name: 'label', includeIfNull: false)
  final String? label;
  @JsonKey(name: 'linkByEmail', includeIfNull: false)
  final bool? linkByEmail;
  @JsonKey(name: 'preset', includeIfNull: false)
  final String preset;
  @JsonKey(name: 'realm', includeIfNull: false)
  final String? realm;
  @JsonKey(name: 'scopes', includeIfNull: false)
  final String? scopes;
  @JsonKey(name: 'serverUrl', includeIfNull: false)
  final String? serverUrl;
  @JsonKey(name: 'slug', includeIfNull: false)
  final String? slug;
  @JsonKey(name: 'tenantId', includeIfNull: false)
  final String? tenantId;
  @JsonKey(name: 'usernameClaim', includeIfNull: false)
  final String? usernameClaim;
  static const fromJsonFactory = _$NewAuthProviderFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewAuthProvider &&
            (identical(other.allowSignup, allowSignup) ||
                const DeepCollectionEquality().equals(other.allowSignup, allowSignup)) &&
            (identical(other.clientId, clientId) || const DeepCollectionEquality().equals(other.clientId, clientId)) &&
            (identical(other.clientSecret, clientSecret) ||
                const DeepCollectionEquality().equals(other.clientSecret, clientSecret)) &&
            (identical(other.issuer, issuer) || const DeepCollectionEquality().equals(other.issuer, issuer)) &&
            (identical(other.label, label) || const DeepCollectionEquality().equals(other.label, label)) &&
            (identical(other.linkByEmail, linkByEmail) ||
                const DeepCollectionEquality().equals(other.linkByEmail, linkByEmail)) &&
            (identical(other.preset, preset) || const DeepCollectionEquality().equals(other.preset, preset)) &&
            (identical(other.realm, realm) || const DeepCollectionEquality().equals(other.realm, realm)) &&
            (identical(other.scopes, scopes) || const DeepCollectionEquality().equals(other.scopes, scopes)) &&
            (identical(other.serverUrl, serverUrl) ||
                const DeepCollectionEquality().equals(other.serverUrl, serverUrl)) &&
            (identical(other.slug, slug) || const DeepCollectionEquality().equals(other.slug, slug)) &&
            (identical(other.tenantId, tenantId) || const DeepCollectionEquality().equals(other.tenantId, tenantId)) &&
            (identical(other.usernameClaim, usernameClaim) ||
                const DeepCollectionEquality().equals(other.usernameClaim, usernameClaim)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(allowSignup) ^
      const DeepCollectionEquality().hash(clientId) ^
      const DeepCollectionEquality().hash(clientSecret) ^
      const DeepCollectionEquality().hash(issuer) ^
      const DeepCollectionEquality().hash(label) ^
      const DeepCollectionEquality().hash(linkByEmail) ^
      const DeepCollectionEquality().hash(preset) ^
      const DeepCollectionEquality().hash(realm) ^
      const DeepCollectionEquality().hash(scopes) ^
      const DeepCollectionEquality().hash(serverUrl) ^
      const DeepCollectionEquality().hash(slug) ^
      const DeepCollectionEquality().hash(tenantId) ^
      const DeepCollectionEquality().hash(usernameClaim) ^
      runtimeType.hashCode;
}

extension $NewAuthProviderExtension on NewAuthProvider {
  NewAuthProvider copyWith({
    bool? allowSignup,
    String? clientId,
    String? clientSecret,
    String? issuer,
    String? label,
    bool? linkByEmail,
    String? preset,
    String? realm,
    String? scopes,
    String? serverUrl,
    String? slug,
    String? tenantId,
    String? usernameClaim,
  }) {
    return NewAuthProvider(
      allowSignup: allowSignup ?? this.allowSignup,
      clientId: clientId ?? this.clientId,
      clientSecret: clientSecret ?? this.clientSecret,
      issuer: issuer ?? this.issuer,
      label: label ?? this.label,
      linkByEmail: linkByEmail ?? this.linkByEmail,
      preset: preset ?? this.preset,
      realm: realm ?? this.realm,
      scopes: scopes ?? this.scopes,
      serverUrl: serverUrl ?? this.serverUrl,
      slug: slug ?? this.slug,
      tenantId: tenantId ?? this.tenantId,
      usernameClaim: usernameClaim ?? this.usernameClaim,
    );
  }

  NewAuthProvider copyWithWrapped({
    Wrapped<bool?>? allowSignup,
    Wrapped<String>? clientId,
    Wrapped<String>? clientSecret,
    Wrapped<String?>? issuer,
    Wrapped<String?>? label,
    Wrapped<bool?>? linkByEmail,
    Wrapped<String>? preset,
    Wrapped<String?>? realm,
    Wrapped<String?>? scopes,
    Wrapped<String?>? serverUrl,
    Wrapped<String?>? slug,
    Wrapped<String?>? tenantId,
    Wrapped<String?>? usernameClaim,
  }) {
    return NewAuthProvider(
      allowSignup: (allowSignup != null ? allowSignup.value : this.allowSignup),
      clientId: (clientId != null ? clientId.value : this.clientId),
      clientSecret: (clientSecret != null ? clientSecret.value : this.clientSecret),
      issuer: (issuer != null ? issuer.value : this.issuer),
      label: (label != null ? label.value : this.label),
      linkByEmail: (linkByEmail != null ? linkByEmail.value : this.linkByEmail),
      preset: (preset != null ? preset.value : this.preset),
      realm: (realm != null ? realm.value : this.realm),
      scopes: (scopes != null ? scopes.value : this.scopes),
      serverUrl: (serverUrl != null ? serverUrl.value : this.serverUrl),
      slug: (slug != null ? slug.value : this.slug),
      tenantId: (tenantId != null ? tenantId.value : this.tenantId),
      usernameClaim: (usernameClaim != null ? usernameClaim.value : this.usernameClaim),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewCalendar {
  const NewCalendar({this.color, this.description, required this.name, this.timezone, this.uri});

  factory NewCalendar.fromJson(Map<String, dynamic> json) => _$NewCalendarFromJson(json);

  static const toJsonFactory = _$NewCalendarToJson;
  Map<String, dynamic> toJson() => _$NewCalendarToJson(this);

  @JsonKey(name: 'color', includeIfNull: false)
  final String? color;
  @JsonKey(name: 'description', includeIfNull: false)
  final String? description;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'timezone', includeIfNull: false)
  final String? timezone;
  @JsonKey(name: 'uri', includeIfNull: false)
  final String? uri;
  static const fromJsonFactory = _$NewCalendarFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewCalendar &&
            (identical(other.color, color) || const DeepCollectionEquality().equals(other.color, color)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(other.description, description)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.timezone, timezone) || const DeepCollectionEquality().equals(other.timezone, timezone)) &&
            (identical(other.uri, uri) || const DeepCollectionEquality().equals(other.uri, uri)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(color) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(timezone) ^
      const DeepCollectionEquality().hash(uri) ^
      runtimeType.hashCode;
}

extension $NewCalendarExtension on NewCalendar {
  NewCalendar copyWith({String? color, String? description, String? name, String? timezone, String? uri}) {
    return NewCalendar(
      color: color ?? this.color,
      description: description ?? this.description,
      name: name ?? this.name,
      timezone: timezone ?? this.timezone,
      uri: uri ?? this.uri,
    );
  }

  NewCalendar copyWithWrapped({
    Wrapped<String?>? color,
    Wrapped<String?>? description,
    Wrapped<String>? name,
    Wrapped<String?>? timezone,
    Wrapped<String?>? uri,
  }) {
    return NewCalendar(
      color: (color != null ? color.value : this.color),
      description: (description != null ? description.value : this.description),
      name: (name != null ? name.value : this.name),
      timezone: (timezone != null ? timezone.value : this.timezone),
      uri: (uri != null ? uri.value : this.uri),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewCalendarShare {
  const NewCalendarShare({required this.access, required this.recipientId, required this.recipientKind});

  factory NewCalendarShare.fromJson(Map<String, dynamic> json) => _$NewCalendarShareFromJson(json);

  static const toJsonFactory = _$NewCalendarShareToJson;
  Map<String, dynamic> toJson() => _$NewCalendarShareToJson(this);

  @JsonKey(
    name: 'access',
    includeIfNull: false,
    toJson: newCalendarShareAccessToJson,
    fromJson: newCalendarShareAccessFromJson,
  )
  final enums.NewCalendarShareAccess access;
  @JsonKey(name: 'recipientId', includeIfNull: false)
  final int recipientId;
  @JsonKey(
    name: 'recipientKind',
    includeIfNull: false,
    toJson: newCalendarShareRecipientKindToJson,
    fromJson: newCalendarShareRecipientKindFromJson,
  )
  final enums.NewCalendarShareRecipientKind recipientKind;
  static const fromJsonFactory = _$NewCalendarShareFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewCalendarShare &&
            (identical(other.access, access) || const DeepCollectionEquality().equals(other.access, access)) &&
            (identical(other.recipientId, recipientId) ||
                const DeepCollectionEquality().equals(other.recipientId, recipientId)) &&
            (identical(other.recipientKind, recipientKind) ||
                const DeepCollectionEquality().equals(other.recipientKind, recipientKind)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(access) ^
      const DeepCollectionEquality().hash(recipientId) ^
      const DeepCollectionEquality().hash(recipientKind) ^
      runtimeType.hashCode;
}

extension $NewCalendarShareExtension on NewCalendarShare {
  NewCalendarShare copyWith({
    enums.NewCalendarShareAccess? access,
    int? recipientId,
    enums.NewCalendarShareRecipientKind? recipientKind,
  }) {
    return NewCalendarShare(
      access: access ?? this.access,
      recipientId: recipientId ?? this.recipientId,
      recipientKind: recipientKind ?? this.recipientKind,
    );
  }

  NewCalendarShare copyWithWrapped({
    Wrapped<enums.NewCalendarShareAccess>? access,
    Wrapped<int>? recipientId,
    Wrapped<enums.NewCalendarShareRecipientKind>? recipientKind,
  }) {
    return NewCalendarShare(
      access: (access != null ? access.value : this.access),
      recipientId: (recipientId != null ? recipientId.value : this.recipientId),
      recipientKind: (recipientKind != null ? recipientKind.value : this.recipientKind),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewFeed {
  const NewFeed({required this.mode, this.name});

  factory NewFeed.fromJson(Map<String, dynamic> json) => _$NewFeedFromJson(json);

  static const toJsonFactory = _$NewFeedToJson;
  Map<String, dynamic> toJson() => _$NewFeedToJson(this);

  @JsonKey(name: 'mode', includeIfNull: false, toJson: newFeedModeToJson, fromJson: newFeedModeFromJson)
  final enums.NewFeedMode mode;
  @JsonKey(name: 'name', includeIfNull: false)
  final String? name;
  static const fromJsonFactory = _$NewFeedFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewFeed &&
            (identical(other.mode, mode) || const DeepCollectionEquality().equals(other.mode, mode)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(mode) ^ const DeepCollectionEquality().hash(name) ^ runtimeType.hashCode;
}

extension $NewFeedExtension on NewFeed {
  NewFeed copyWith({enums.NewFeedMode? mode, String? name}) {
    return NewFeed(mode: mode ?? this.mode, name: name ?? this.name);
  }

  NewFeed copyWithWrapped({Wrapped<enums.NewFeedMode>? mode, Wrapped<String?>? name}) {
    return NewFeed(mode: (mode != null ? mode.value : this.mode), name: (name != null ? name.value : this.name));
  }
}

@JsonSerializable(explicitToJson: true)
class NewMember {
  const NewMember({this.role, required this.userId});

  factory NewMember.fromJson(Map<String, dynamic> json) => _$NewMemberFromJson(json);

  static const toJsonFactory = _$NewMemberToJson;
  Map<String, dynamic> toJson() => _$NewMemberToJson(this);

  @JsonKey(
    name: 'role',
    includeIfNull: false,
    toJson: newMemberRoleNullableToJson,
    fromJson: newMemberRoleRoleNullableFromJson,
  )
  final enums.NewMemberRole? role;
  static enums.NewMemberRole? newMemberRoleRoleNullableFromJson(Object? value) =>
      newMemberRoleNullableFromJson(value, enums.NewMemberRole.member);

  @JsonKey(name: 'userId', includeIfNull: false)
  final int userId;
  static const fromJsonFactory = _$NewMemberFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewMember &&
            (identical(other.role, role) || const DeepCollectionEquality().equals(other.role, role)) &&
            (identical(other.userId, userId) || const DeepCollectionEquality().equals(other.userId, userId)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(role) ^ const DeepCollectionEquality().hash(userId) ^ runtimeType.hashCode;
}

extension $NewMemberExtension on NewMember {
  NewMember copyWith({enums.NewMemberRole? role, int? userId}) {
    return NewMember(role: role ?? this.role, userId: userId ?? this.userId);
  }

  NewMember copyWithWrapped({Wrapped<enums.NewMemberRole?>? role, Wrapped<int>? userId}) {
    return NewMember(
      role: (role != null ? role.value : this.role),
      userId: (userId != null ? userId.value : this.userId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewOutgoingShare {
  const NewOutgoingShare({this.expiresAt, required this.fileId, required this.permissions, required this.recipient});

  factory NewOutgoingShare.fromJson(Map<String, dynamic> json) => _$NewOutgoingShareFromJson(json);

  static const toJsonFactory = _$NewOutgoingShareToJson;
  Map<String, dynamic> toJson() => _$NewOutgoingShareToJson(this);

  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'fileId', includeIfNull: false)
  final int fileId;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final SharePermissions permissions;
  @JsonKey(name: 'recipient', includeIfNull: false)
  final String recipient;
  static const fromJsonFactory = _$NewOutgoingShareFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewOutgoingShare &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.fileId, fileId) || const DeepCollectionEquality().equals(other.fileId, fileId)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.recipient, recipient) ||
                const DeepCollectionEquality().equals(other.recipient, recipient)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(fileId) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(recipient) ^
      runtimeType.hashCode;
}

extension $NewOutgoingShareExtension on NewOutgoingShare {
  NewOutgoingShare copyWith({DateTime? expiresAt, int? fileId, SharePermissions? permissions, String? recipient}) {
    return NewOutgoingShare(
      expiresAt: expiresAt ?? this.expiresAt,
      fileId: fileId ?? this.fileId,
      permissions: permissions ?? this.permissions,
      recipient: recipient ?? this.recipient,
    );
  }

  NewOutgoingShare copyWithWrapped({
    Wrapped<DateTime?>? expiresAt,
    Wrapped<int>? fileId,
    Wrapped<SharePermissions>? permissions,
    Wrapped<String>? recipient,
  }) {
    return NewOutgoingShare(
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      fileId: (fileId != null ? fileId.value : this.fileId),
      permissions: (permissions != null ? permissions.value : this.permissions),
      recipient: (recipient != null ? recipient.value : this.recipient),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewShare {
  const NewShare({this.expiresAt, required this.fileId, this.note, required this.permissions, required this.recipient});

  factory NewShare.fromJson(Map<String, dynamic> json) => _$NewShareFromJson(json);

  static const toJsonFactory = _$NewShareToJson;
  Map<String, dynamic> toJson() => _$NewShareToJson(this);

  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'fileId', includeIfNull: false)
  final int fileId;
  @JsonKey(name: 'note', includeIfNull: false)
  final String? note;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final SharePermissions permissions;
  @JsonKey(name: 'recipient', includeIfNull: false)
  final RecipientRef recipient;
  static const fromJsonFactory = _$NewShareFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewShare &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.fileId, fileId) || const DeepCollectionEquality().equals(other.fileId, fileId)) &&
            (identical(other.note, note) || const DeepCollectionEquality().equals(other.note, note)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.recipient, recipient) ||
                const DeepCollectionEquality().equals(other.recipient, recipient)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(fileId) ^
      const DeepCollectionEquality().hash(note) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(recipient) ^
      runtimeType.hashCode;
}

extension $NewShareExtension on NewShare {
  NewShare copyWith({
    DateTime? expiresAt,
    int? fileId,
    String? note,
    SharePermissions? permissions,
    RecipientRef? recipient,
  }) {
    return NewShare(
      expiresAt: expiresAt ?? this.expiresAt,
      fileId: fileId ?? this.fileId,
      note: note ?? this.note,
      permissions: permissions ?? this.permissions,
      recipient: recipient ?? this.recipient,
    );
  }

  NewShare copyWithWrapped({
    Wrapped<DateTime?>? expiresAt,
    Wrapped<int>? fileId,
    Wrapped<String?>? note,
    Wrapped<SharePermissions>? permissions,
    Wrapped<RecipientRef>? recipient,
  }) {
    return NewShare(
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      fileId: (fileId != null ? fileId.value : this.fileId),
      note: (note != null ? note.value : this.note),
      permissions: (permissions != null ? permissions.value : this.permissions),
      recipient: (recipient != null ? recipient.value : this.recipient),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewShareLink {
  const NewShareLink({this.expiresAt, required this.fileId, this.password, this.permissions});

  factory NewShareLink.fromJson(Map<String, dynamic> json) => _$NewShareLinkFromJson(json);

  static const toJsonFactory = _$NewShareLinkToJson;
  Map<String, dynamic> toJson() => _$NewShareLinkToJson(this);

  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'fileId', includeIfNull: false)
  final int fileId;
  @JsonKey(name: 'password', includeIfNull: false)
  final String? password;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final LinkPermissions? permissions;
  static const fromJsonFactory = _$NewShareLinkFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewShareLink &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.fileId, fileId) || const DeepCollectionEquality().equals(other.fileId, fileId)) &&
            (identical(other.password, password) || const DeepCollectionEquality().equals(other.password, password)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(fileId) ^
      const DeepCollectionEquality().hash(password) ^
      const DeepCollectionEquality().hash(permissions) ^
      runtimeType.hashCode;
}

extension $NewShareLinkExtension on NewShareLink {
  NewShareLink copyWith({DateTime? expiresAt, int? fileId, String? password, LinkPermissions? permissions}) {
    return NewShareLink(
      expiresAt: expiresAt ?? this.expiresAt,
      fileId: fileId ?? this.fileId,
      password: password ?? this.password,
      permissions: permissions ?? this.permissions,
    );
  }

  NewShareLink copyWithWrapped({
    Wrapped<DateTime?>? expiresAt,
    Wrapped<int>? fileId,
    Wrapped<String?>? password,
    Wrapped<LinkPermissions?>? permissions,
  }) {
    return NewShareLink(
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      fileId: (fileId != null ? fileId.value : this.fileId),
      password: (password != null ? password.value : this.password),
      permissions: (permissions != null ? permissions.value : this.permissions),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewSubscription {
  const NewSubscription({this.color, this.name, this.refreshSeconds, required this.url});

  factory NewSubscription.fromJson(Map<String, dynamic> json) => _$NewSubscriptionFromJson(json);

  static const toJsonFactory = _$NewSubscriptionToJson;
  Map<String, dynamic> toJson() => _$NewSubscriptionToJson(this);

  @JsonKey(name: 'color', includeIfNull: false)
  final String? color;
  @JsonKey(name: 'name', includeIfNull: false)
  final String? name;
  @JsonKey(name: 'refreshSeconds', includeIfNull: false)
  final int? refreshSeconds;
  @JsonKey(name: 'url', includeIfNull: false)
  final String url;
  static const fromJsonFactory = _$NewSubscriptionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewSubscription &&
            (identical(other.color, color) || const DeepCollectionEquality().equals(other.color, color)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.refreshSeconds, refreshSeconds) ||
                const DeepCollectionEquality().equals(other.refreshSeconds, refreshSeconds)) &&
            (identical(other.url, url) || const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(color) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(refreshSeconds) ^
      const DeepCollectionEquality().hash(url) ^
      runtimeType.hashCode;
}

extension $NewSubscriptionExtension on NewSubscription {
  NewSubscription copyWith({String? color, String? name, int? refreshSeconds, String? url}) {
    return NewSubscription(
      color: color ?? this.color,
      name: name ?? this.name,
      refreshSeconds: refreshSeconds ?? this.refreshSeconds,
      url: url ?? this.url,
    );
  }

  NewSubscription copyWithWrapped({
    Wrapped<String?>? color,
    Wrapped<String?>? name,
    Wrapped<int?>? refreshSeconds,
    Wrapped<String>? url,
  }) {
    return NewSubscription(
      color: (color != null ? color.value : this.color),
      name: (name != null ? name.value : this.name),
      refreshSeconds: (refreshSeconds != null ? refreshSeconds.value : this.refreshSeconds),
      url: (url != null ? url.value : this.url),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NewUser {
  const NewUser({this.email, required this.password, this.quotaBytes, required this.role, required this.username});

  factory NewUser.fromJson(Map<String, dynamic> json) => _$NewUserFromJson(json);

  static const toJsonFactory = _$NewUserToJson;
  Map<String, dynamic> toJson() => _$NewUserToJson(this);

  @JsonKey(name: 'email', includeIfNull: false)
  final String? email;
  @JsonKey(name: 'password', includeIfNull: false)
  final String password;
  @JsonKey(name: 'quotaBytes', includeIfNull: false)
  final int? quotaBytes;
  @JsonKey(name: 'role', includeIfNull: false, toJson: newUserRoleToJson, fromJson: newUserRoleFromJson)
  final enums.NewUserRole role;
  @JsonKey(name: 'username', includeIfNull: false)
  final String username;
  static const fromJsonFactory = _$NewUserFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NewUser &&
            (identical(other.email, email) || const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.password, password) || const DeepCollectionEquality().equals(other.password, password)) &&
            (identical(other.quotaBytes, quotaBytes) ||
                const DeepCollectionEquality().equals(other.quotaBytes, quotaBytes)) &&
            (identical(other.role, role) || const DeepCollectionEquality().equals(other.role, role)) &&
            (identical(other.username, username) || const DeepCollectionEquality().equals(other.username, username)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(password) ^
      const DeepCollectionEquality().hash(quotaBytes) ^
      const DeepCollectionEquality().hash(role) ^
      const DeepCollectionEquality().hash(username) ^
      runtimeType.hashCode;
}

extension $NewUserExtension on NewUser {
  NewUser copyWith({String? email, String? password, int? quotaBytes, enums.NewUserRole? role, String? username}) {
    return NewUser(
      email: email ?? this.email,
      password: password ?? this.password,
      quotaBytes: quotaBytes ?? this.quotaBytes,
      role: role ?? this.role,
      username: username ?? this.username,
    );
  }

  NewUser copyWithWrapped({
    Wrapped<String?>? email,
    Wrapped<String>? password,
    Wrapped<int?>? quotaBytes,
    Wrapped<enums.NewUserRole>? role,
    Wrapped<String>? username,
  }) {
    return NewUser(
      email: (email != null ? email.value : this.email),
      password: (password != null ? password.value : this.password),
      quotaBytes: (quotaBytes != null ? quotaBytes.value : this.quotaBytes),
      role: (role != null ? role.value : this.role),
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NotesItem {
  const NotesItem({required this.entry, this.hasNotes, this.hasReadme});

  factory NotesItem.fromJson(Map<String, dynamic> json) => _$NotesItemFromJson(json);

  static const toJsonFactory = _$NotesItemToJson;
  Map<String, dynamic> toJson() => _$NotesItemToJson(this);

  @JsonKey(name: 'entry', includeIfNull: false)
  final Entry entry;
  @JsonKey(name: 'hasNotes', includeIfNull: false)
  final bool? hasNotes;
  @JsonKey(name: 'hasReadme', includeIfNull: false)
  final bool? hasReadme;
  static const fromJsonFactory = _$NotesItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NotesItem &&
            (identical(other.entry, entry) || const DeepCollectionEquality().equals(other.entry, entry)) &&
            (identical(other.hasNotes, hasNotes) || const DeepCollectionEquality().equals(other.hasNotes, hasNotes)) &&
            (identical(other.hasReadme, hasReadme) ||
                const DeepCollectionEquality().equals(other.hasReadme, hasReadme)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(entry) ^
      const DeepCollectionEquality().hash(hasNotes) ^
      const DeepCollectionEquality().hash(hasReadme) ^
      runtimeType.hashCode;
}

extension $NotesItemExtension on NotesItem {
  NotesItem copyWith({Entry? entry, bool? hasNotes, bool? hasReadme}) {
    return NotesItem(
      entry: entry ?? this.entry,
      hasNotes: hasNotes ?? this.hasNotes,
      hasReadme: hasReadme ?? this.hasReadme,
    );
  }

  NotesItem copyWithWrapped({Wrapped<Entry>? entry, Wrapped<bool?>? hasNotes, Wrapped<bool?>? hasReadme}) {
    return NotesItem(
      entry: (entry != null ? entry.value : this.entry),
      hasNotes: (hasNotes != null ? hasNotes.value : this.hasNotes),
      hasReadme: (hasReadme != null ? hasReadme.value : this.hasReadme),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NotesListing {
  const NotesListing({this.items, required this.path});

  factory NotesListing.fromJson(Map<String, dynamic> json) => _$NotesListingFromJson(json);

  static const toJsonFactory = _$NotesListingToJson;
  Map<String, dynamic> toJson() => _$NotesListingToJson(this);

  @JsonKey(name: 'items', includeIfNull: false, defaultValue: <NotesItem>[])
  final List<NotesItem>? items;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  static const fromJsonFactory = _$NotesListingFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NotesListing &&
            (identical(other.items, items) || const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^ const DeepCollectionEquality().hash(path) ^ runtimeType.hashCode;
}

extension $NotesListingExtension on NotesListing {
  NotesListing copyWith({List<NotesItem>? items, String? path}) {
    return NotesListing(items: items ?? this.items, path: path ?? this.path);
  }

  NotesListing copyWithWrapped({Wrapped<List<NotesItem>?>? items, Wrapped<String>? path}) {
    return NotesListing(
      items: (items != null ? items.value : this.items),
      path: (path != null ? path.value : this.path),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NotesSettings {
  const NotesSettings({this.path});

  factory NotesSettings.fromJson(Map<String, dynamic> json) => _$NotesSettingsFromJson(json);

  static const toJsonFactory = _$NotesSettingsToJson;
  Map<String, dynamic> toJson() => _$NotesSettingsToJson(this);

  @JsonKey(name: 'path', includeIfNull: false)
  final String? path;
  static const fromJsonFactory = _$NotesSettingsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NotesSettings &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(path) ^ runtimeType.hashCode;
}

extension $NotesSettingsExtension on NotesSettings {
  NotesSettings copyWith({String? path}) {
    return NotesSettings(path: path ?? this.path);
  }

  NotesSettings copyWithWrapped({Wrapped<String?>? path}) {
    return NotesSettings(path: (path != null ? path.value : this.path));
  }
}

@JsonSerializable(explicitToJson: true)
class Notification {
  const Notification({required this.createdAt, required this.id, required this.kind, required this.read, this.share});

  factory Notification.fromJson(Map<String, dynamic> json) => _$NotificationFromJson(json);

  static const toJsonFactory = _$NotificationToJson;
  Map<String, dynamic> toJson() => _$NotificationToJson(this);

  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'kind', includeIfNull: false, toJson: notificationKindToJson, fromJson: notificationKindFromJson)
  final enums.NotificationKind kind;
  @JsonKey(name: 'read', includeIfNull: false)
  final bool read;
  @JsonKey(name: 'share', includeIfNull: false)
  final ShareNotice? share;
  static const fromJsonFactory = _$NotificationFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Notification &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.read, read) || const DeepCollectionEquality().equals(other.read, read)) &&
            (identical(other.share, share) || const DeepCollectionEquality().equals(other.share, share)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(read) ^
      const DeepCollectionEquality().hash(share) ^
      runtimeType.hashCode;
}

extension $NotificationExtension on Notification {
  Notification copyWith({DateTime? createdAt, int? id, enums.NotificationKind? kind, bool? read, ShareNotice? share}) {
    return Notification(
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      kind: kind ?? this.kind,
      read: read ?? this.read,
      share: share ?? this.share,
    );
  }

  Notification copyWithWrapped({
    Wrapped<DateTime>? createdAt,
    Wrapped<int>? id,
    Wrapped<enums.NotificationKind>? kind,
    Wrapped<bool>? read,
    Wrapped<ShareNotice?>? share,
  }) {
    return Notification(
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      id: (id != null ? id.value : this.id),
      kind: (kind != null ? kind.value : this.kind),
      read: (read != null ? read.value : this.read),
      share: (share != null ? share.value : this.share),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class NotificationPage {
  const NotificationPage({required this.cursor, required this.hasMore, this.notifications});

  factory NotificationPage.fromJson(Map<String, dynamic> json) => _$NotificationPageFromJson(json);

  static const toJsonFactory = _$NotificationPageToJson;
  Map<String, dynamic> toJson() => _$NotificationPageToJson(this);

  @JsonKey(name: 'cursor', includeIfNull: false)
  final int cursor;
  @JsonKey(name: 'hasMore', includeIfNull: false)
  final bool hasMore;
  @JsonKey(name: 'notifications', includeIfNull: false, defaultValue: <Notification>[])
  final List<Notification>? notifications;
  static const fromJsonFactory = _$NotificationPageFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is NotificationPage &&
            (identical(other.cursor, cursor) || const DeepCollectionEquality().equals(other.cursor, cursor)) &&
            (identical(other.hasMore, hasMore) || const DeepCollectionEquality().equals(other.hasMore, hasMore)) &&
            (identical(other.notifications, notifications) ||
                const DeepCollectionEquality().equals(other.notifications, notifications)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(cursor) ^
      const DeepCollectionEquality().hash(hasMore) ^
      const DeepCollectionEquality().hash(notifications) ^
      runtimeType.hashCode;
}

extension $NotificationPageExtension on NotificationPage {
  NotificationPage copyWith({int? cursor, bool? hasMore, List<Notification>? notifications}) {
    return NotificationPage(
      cursor: cursor ?? this.cursor,
      hasMore: hasMore ?? this.hasMore,
      notifications: notifications ?? this.notifications,
    );
  }

  NotificationPage copyWithWrapped({
    Wrapped<int>? cursor,
    Wrapped<bool>? hasMore,
    Wrapped<List<Notification>?>? notifications,
  }) {
    return NotificationPage(
      cursor: (cursor != null ? cursor.value : this.cursor),
      hasMore: (hasMore != null ? hasMore.value : this.hasMore),
      notifications: (notifications != null ? notifications.value : this.notifications),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class OfficeSessionRequest {
  const OfficeSessionRequest({required this.origin, required this.path, this.versionId});

  factory OfficeSessionRequest.fromJson(Map<String, dynamic> json) => _$OfficeSessionRequestFromJson(json);

  static const toJsonFactory = _$OfficeSessionRequestToJson;
  Map<String, dynamic> toJson() => _$OfficeSessionRequestToJson(this);

  @JsonKey(name: 'origin', includeIfNull: false)
  final String origin;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'versionId', includeIfNull: false)
  final int? versionId;
  static const fromJsonFactory = _$OfficeSessionRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is OfficeSessionRequest &&
            (identical(other.origin, origin) || const DeepCollectionEquality().equals(other.origin, origin)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.versionId, versionId) ||
                const DeepCollectionEquality().equals(other.versionId, versionId)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(origin) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(versionId) ^
      runtimeType.hashCode;
}

extension $OfficeSessionRequestExtension on OfficeSessionRequest {
  OfficeSessionRequest copyWith({String? origin, String? path, int? versionId}) {
    return OfficeSessionRequest(
      origin: origin ?? this.origin,
      path: path ?? this.path,
      versionId: versionId ?? this.versionId,
    );
  }

  OfficeSessionRequest copyWithWrapped({Wrapped<String>? origin, Wrapped<String>? path, Wrapped<int?>? versionId}) {
    return OfficeSessionRequest(
      origin: (origin != null ? origin.value : this.origin),
      path: (path != null ? path.value : this.path),
      versionId: (versionId != null ? versionId.value : this.versionId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Outgoing {
  const Outgoing({required this.kind, this.target, required this.targetPath, required this.title});

  factory Outgoing.fromJson(Map<String, dynamic> json) => _$OutgoingFromJson(json);

  static const toJsonFactory = _$OutgoingToJson;
  Map<String, dynamic> toJson() => _$OutgoingToJson(this);

  @JsonKey(name: 'kind', includeIfNull: false)
  final String kind;
  @JsonKey(name: 'target', includeIfNull: false)
  final Entry? target;
  @JsonKey(name: 'targetPath', includeIfNull: false)
  final String targetPath;
  @JsonKey(name: 'title', includeIfNull: false)
  final String title;
  static const fromJsonFactory = _$OutgoingFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Outgoing &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.target, target) || const DeepCollectionEquality().equals(other.target, target)) &&
            (identical(other.targetPath, targetPath) ||
                const DeepCollectionEquality().equals(other.targetPath, targetPath)) &&
            (identical(other.title, title) || const DeepCollectionEquality().equals(other.title, title)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(target) ^
      const DeepCollectionEquality().hash(targetPath) ^
      const DeepCollectionEquality().hash(title) ^
      runtimeType.hashCode;
}

extension $OutgoingExtension on Outgoing {
  Outgoing copyWith({String? kind, Entry? target, String? targetPath, String? title}) {
    return Outgoing(
      kind: kind ?? this.kind,
      target: target ?? this.target,
      targetPath: targetPath ?? this.targetPath,
      title: title ?? this.title,
    );
  }

  Outgoing copyWithWrapped({
    Wrapped<String>? kind,
    Wrapped<Entry?>? target,
    Wrapped<String>? targetPath,
    Wrapped<String>? title,
  }) {
    return Outgoing(
      kind: (kind != null ? kind.value : this.kind),
      target: (target != null ? target.value : this.target),
      targetPath: (targetPath != null ? targetPath.value : this.targetPath),
      title: (title != null ? title.value : this.title),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class OutgoingShare {
  const OutgoingShare({
    required this.available,
    required this.createdAt,
    this.expiresAt,
    required this.file,
    required this.id,
    required this.permissions,
    required this.recipient,
    required this.recipientName,
    required this.state,
  });

  factory OutgoingShare.fromJson(Map<String, dynamic> json) => _$OutgoingShareFromJson(json);

  static const toJsonFactory = _$OutgoingShareToJson;
  Map<String, dynamic> toJson() => _$OutgoingShareToJson(this);

  @JsonKey(name: 'available', includeIfNull: false)
  final bool available;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'file', includeIfNull: false)
  final FileSummary file;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final SharePermissions permissions;
  @JsonKey(name: 'recipient', includeIfNull: false)
  final String recipient;
  @JsonKey(name: 'recipientName', includeIfNull: false)
  final String recipientName;
  @JsonKey(name: 'state', includeIfNull: false, toJson: outgoingShareStateToJson, fromJson: outgoingShareStateFromJson)
  final enums.OutgoingShareState state;
  static const fromJsonFactory = _$OutgoingShareFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is OutgoingShare &&
            (identical(other.available, available) ||
                const DeepCollectionEquality().equals(other.available, available)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.file, file) || const DeepCollectionEquality().equals(other.file, file)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.recipient, recipient) ||
                const DeepCollectionEquality().equals(other.recipient, recipient)) &&
            (identical(other.recipientName, recipientName) ||
                const DeepCollectionEquality().equals(other.recipientName, recipientName)) &&
            (identical(other.state, state) || const DeepCollectionEquality().equals(other.state, state)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(available) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(file) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(recipient) ^
      const DeepCollectionEquality().hash(recipientName) ^
      const DeepCollectionEquality().hash(state) ^
      runtimeType.hashCode;
}

extension $OutgoingShareExtension on OutgoingShare {
  OutgoingShare copyWith({
    bool? available,
    DateTime? createdAt,
    DateTime? expiresAt,
    FileSummary? file,
    int? id,
    SharePermissions? permissions,
    String? recipient,
    String? recipientName,
    enums.OutgoingShareState? state,
  }) {
    return OutgoingShare(
      available: available ?? this.available,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      file: file ?? this.file,
      id: id ?? this.id,
      permissions: permissions ?? this.permissions,
      recipient: recipient ?? this.recipient,
      recipientName: recipientName ?? this.recipientName,
      state: state ?? this.state,
    );
  }

  OutgoingShare copyWithWrapped({
    Wrapped<bool>? available,
    Wrapped<DateTime>? createdAt,
    Wrapped<DateTime?>? expiresAt,
    Wrapped<FileSummary>? file,
    Wrapped<int>? id,
    Wrapped<SharePermissions>? permissions,
    Wrapped<String>? recipient,
    Wrapped<String>? recipientName,
    Wrapped<enums.OutgoingShareState>? state,
  }) {
    return OutgoingShare(
      available: (available != null ? available.value : this.available),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      file: (file != null ? file.value : this.file),
      id: (id != null ? id.value : this.id),
      permissions: (permissions != null ? permissions.value : this.permissions),
      recipient: (recipient != null ? recipient.value : this.recipient),
      recipientName: (recipientName != null ? recipientName.value : this.recipientName),
      state: (state != null ? state.value : this.state),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class OutgoingShareChanges {
  const OutgoingShareChanges({this.expiresAt, this.noExpiry, this.permissions});

  factory OutgoingShareChanges.fromJson(Map<String, dynamic> json) => _$OutgoingShareChangesFromJson(json);

  static const toJsonFactory = _$OutgoingShareChangesToJson;
  Map<String, dynamic> toJson() => _$OutgoingShareChangesToJson(this);

  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'noExpiry', includeIfNull: false)
  final bool? noExpiry;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final SharePermissions? permissions;
  static const fromJsonFactory = _$OutgoingShareChangesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is OutgoingShareChanges &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.noExpiry, noExpiry) || const DeepCollectionEquality().equals(other.noExpiry, noExpiry)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(noExpiry) ^
      const DeepCollectionEquality().hash(permissions) ^
      runtimeType.hashCode;
}

extension $OutgoingShareChangesExtension on OutgoingShareChanges {
  OutgoingShareChanges copyWith({DateTime? expiresAt, bool? noExpiry, SharePermissions? permissions}) {
    return OutgoingShareChanges(
      expiresAt: expiresAt ?? this.expiresAt,
      noExpiry: noExpiry ?? this.noExpiry,
      permissions: permissions ?? this.permissions,
    );
  }

  OutgoingShareChanges copyWithWrapped({
    Wrapped<DateTime?>? expiresAt,
    Wrapped<bool?>? noExpiry,
    Wrapped<SharePermissions?>? permissions,
  }) {
    return OutgoingShareChanges(
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      noExpiry: (noExpiry != null ? noExpiry.value : this.noExpiry),
      permissions: (permissions != null ? permissions.value : this.permissions),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class PasswordChange {
  const PasswordChange({required this.currentPassword, required this.newPassword});

  factory PasswordChange.fromJson(Map<String, dynamic> json) => _$PasswordChangeFromJson(json);

  static const toJsonFactory = _$PasswordChangeToJson;
  Map<String, dynamic> toJson() => _$PasswordChangeToJson(this);

  @JsonKey(name: 'currentPassword', includeIfNull: false)
  final String currentPassword;
  @JsonKey(name: 'newPassword', includeIfNull: false)
  final String newPassword;
  static const fromJsonFactory = _$PasswordChangeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PasswordChange &&
            (identical(other.currentPassword, currentPassword) ||
                const DeepCollectionEquality().equals(other.currentPassword, currentPassword)) &&
            (identical(other.newPassword, newPassword) ||
                const DeepCollectionEquality().equals(other.newPassword, newPassword)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(currentPassword) ^
      const DeepCollectionEquality().hash(newPassword) ^
      runtimeType.hashCode;
}

extension $PasswordChangeExtension on PasswordChange {
  PasswordChange copyWith({String? currentPassword, String? newPassword}) {
    return PasswordChange(
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
    );
  }

  PasswordChange copyWithWrapped({Wrapped<String>? currentPassword, Wrapped<String>? newPassword}) {
    return PasswordChange(
      currentPassword: (currentPassword != null ? currentPassword.value : this.currentPassword),
      newPassword: (newPassword != null ? newPassword.value : this.newPassword),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class PasswordResetCodeRequest {
  const PasswordResetCodeRequest({required this.code, required this.login, required this.password});

  factory PasswordResetCodeRequest.fromJson(Map<String, dynamic> json) => _$PasswordResetCodeRequestFromJson(json);

  static const toJsonFactory = _$PasswordResetCodeRequestToJson;
  Map<String, dynamic> toJson() => _$PasswordResetCodeRequestToJson(this);

  @JsonKey(name: 'code', includeIfNull: false)
  final String code;
  @JsonKey(name: 'login', includeIfNull: false)
  final String login;
  @JsonKey(name: 'password', includeIfNull: false)
  final String password;
  static const fromJsonFactory = _$PasswordResetCodeRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PasswordResetCodeRequest &&
            (identical(other.code, code) || const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.login, login) || const DeepCollectionEquality().equals(other.login, login)) &&
            (identical(other.password, password) || const DeepCollectionEquality().equals(other.password, password)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(login) ^
      const DeepCollectionEquality().hash(password) ^
      runtimeType.hashCode;
}

extension $PasswordResetCodeRequestExtension on PasswordResetCodeRequest {
  PasswordResetCodeRequest copyWith({String? code, String? login, String? password}) {
    return PasswordResetCodeRequest(
      code: code ?? this.code,
      login: login ?? this.login,
      password: password ?? this.password,
    );
  }

  PasswordResetCodeRequest copyWithWrapped({Wrapped<String>? code, Wrapped<String>? login, Wrapped<String>? password}) {
    return PasswordResetCodeRequest(
      code: (code != null ? code.value : this.code),
      login: (login != null ? login.value : this.login),
      password: (password != null ? password.value : this.password),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class PasswordResetRequest {
  const PasswordResetRequest({required this.login});

  factory PasswordResetRequest.fromJson(Map<String, dynamic> json) => _$PasswordResetRequestFromJson(json);

  static const toJsonFactory = _$PasswordResetRequestToJson;
  Map<String, dynamic> toJson() => _$PasswordResetRequestToJson(this);

  @JsonKey(name: 'login', includeIfNull: false)
  final String login;
  static const fromJsonFactory = _$PasswordResetRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PasswordResetRequest &&
            (identical(other.login, login) || const DeepCollectionEquality().equals(other.login, login)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(login) ^ runtimeType.hashCode;
}

extension $PasswordResetRequestExtension on PasswordResetRequest {
  PasswordResetRequest copyWith({String? login}) {
    return PasswordResetRequest(login: login ?? this.login);
  }

  PasswordResetRequest copyWithWrapped({Wrapped<String>? login}) {
    return PasswordResetRequest(login: (login != null ? login.value : this.login));
  }
}

@JsonSerializable(explicitToJson: true)
class PathRequest {
  const PathRequest({required this.path});

  factory PathRequest.fromJson(Map<String, dynamic> json) => _$PathRequestFromJson(json);

  static const toJsonFactory = _$PathRequestToJson;
  Map<String, dynamic> toJson() => _$PathRequestToJson(this);

  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  static const fromJsonFactory = _$PathRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PathRequest &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(path) ^ runtimeType.hashCode;
}

extension $PathRequestExtension on PathRequest {
  PathRequest copyWith({String? path}) {
    return PathRequest(path: path ?? this.path);
  }

  PathRequest copyWithWrapped({Wrapped<String>? path}) {
    return PathRequest(path: (path != null ? path.value : this.path));
  }
}

@JsonSerializable(explicitToJson: true)
class Person {
  const Person({required this.email, this.name, required this.self});

  factory Person.fromJson(Map<String, dynamic> json) => _$PersonFromJson(json);

  static const toJsonFactory = _$PersonToJson;
  Map<String, dynamic> toJson() => _$PersonToJson(this);

  @JsonKey(name: 'email', includeIfNull: false)
  final String email;
  @JsonKey(name: 'name', includeIfNull: false)
  final String? name;
  @JsonKey(name: 'self', includeIfNull: false)
  final bool self;
  static const fromJsonFactory = _$PersonFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Person &&
            (identical(other.email, email) || const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.self, self) || const DeepCollectionEquality().equals(other.self, self)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(self) ^
      runtimeType.hashCode;
}

extension $PersonExtension on Person {
  Person copyWith({String? email, String? name, bool? self}) {
    return Person(email: email ?? this.email, name: name ?? this.name, self: self ?? this.self);
  }

  Person copyWithWrapped({Wrapped<String>? email, Wrapped<String?>? name, Wrapped<bool>? self}) {
    return Person(
      email: (email != null ? email.value : this.email),
      name: (name != null ? name.value : this.name),
      self: (self != null ? self.value : this.self),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Place {
  const Place({required this.address, required this.label, required this.name});

  factory Place.fromJson(Map<String, dynamic> json) => _$PlaceFromJson(json);

  static const toJsonFactory = _$PlaceToJson;
  Map<String, dynamic> toJson() => _$PlaceToJson(this);

  @JsonKey(name: 'address', includeIfNull: false)
  final String address;
  @JsonKey(name: 'label', includeIfNull: false)
  final String label;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  static const fromJsonFactory = _$PlaceFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Place &&
            (identical(other.address, address) || const DeepCollectionEquality().equals(other.address, address)) &&
            (identical(other.label, label) || const DeepCollectionEquality().equals(other.label, label)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(label) ^
      const DeepCollectionEquality().hash(name) ^
      runtimeType.hashCode;
}

extension $PlaceExtension on Place {
  Place copyWith({String? address, String? label, String? name}) {
    return Place(address: address ?? this.address, label: label ?? this.label, name: name ?? this.name);
  }

  Place copyWithWrapped({Wrapped<String>? address, Wrapped<String>? label, Wrapped<String>? name}) {
    return Place(
      address: (address != null ? address.value : this.address),
      label: (label != null ? label.value : this.label),
      name: (name != null ? name.value : this.name),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class PlaceSuggestions {
  const PlaceSuggestions({required this.places});

  factory PlaceSuggestions.fromJson(Map<String, dynamic> json) => _$PlaceSuggestionsFromJson(json);

  static const toJsonFactory = _$PlaceSuggestionsToJson;
  Map<String, dynamic> toJson() => _$PlaceSuggestionsToJson(this);

  @JsonKey(name: 'places', includeIfNull: false, defaultValue: <Place>[])
  final List<Place> places;
  static const fromJsonFactory = _$PlaceSuggestionsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PlaceSuggestions &&
            (identical(other.places, places) || const DeepCollectionEquality().equals(other.places, places)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(places) ^ runtimeType.hashCode;
}

extension $PlaceSuggestionsExtension on PlaceSuggestions {
  PlaceSuggestions copyWith({List<Place>? places}) {
    return PlaceSuggestions(places: places ?? this.places);
  }

  PlaceSuggestions copyWithWrapped({Wrapped<List<Place>>? places}) {
    return PlaceSuggestions(places: (places != null ? places.value : this.places));
  }
}

@JsonSerializable(explicitToJson: true)
class PollTokenBody {
  const PollTokenBody({required this.pollToken});

  factory PollTokenBody.fromJson(Map<String, dynamic> json) => _$PollTokenBodyFromJson(json);

  static const toJsonFactory = _$PollTokenBodyToJson;
  Map<String, dynamic> toJson() => _$PollTokenBodyToJson(this);

  @JsonKey(name: 'pollToken', includeIfNull: false)
  final String pollToken;
  static const fromJsonFactory = _$PollTokenBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PollTokenBody &&
            (identical(other.pollToken, pollToken) ||
                const DeepCollectionEquality().equals(other.pollToken, pollToken)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(pollToken) ^ runtimeType.hashCode;
}

extension $PollTokenBodyExtension on PollTokenBody {
  PollTokenBody copyWith({String? pollToken}) {
    return PollTokenBody(pollToken: pollToken ?? this.pollToken);
  }

  PollTokenBody copyWithWrapped({Wrapped<String>? pollToken}) {
    return PollTokenBody(pollToken: (pollToken != null ? pollToken.value : this.pollToken));
  }
}

@JsonSerializable(explicitToJson: true)
class Preferences {
  const Preferences({required this.quota, required this.security, required this.shares});

  factory Preferences.fromJson(Map<String, dynamic> json) => _$PreferencesFromJson(json);

  static const toJsonFactory = _$PreferencesToJson;
  Map<String, dynamic> toJson() => _$PreferencesToJson(this);

  @JsonKey(name: 'quota', includeIfNull: false)
  final bool quota;
  @JsonKey(name: 'security', includeIfNull: false)
  final bool security;
  @JsonKey(name: 'shares', includeIfNull: false)
  final bool shares;
  static const fromJsonFactory = _$PreferencesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Preferences &&
            (identical(other.quota, quota) || const DeepCollectionEquality().equals(other.quota, quota)) &&
            (identical(other.security, security) || const DeepCollectionEquality().equals(other.security, security)) &&
            (identical(other.shares, shares) || const DeepCollectionEquality().equals(other.shares, shares)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(quota) ^
      const DeepCollectionEquality().hash(security) ^
      const DeepCollectionEquality().hash(shares) ^
      runtimeType.hashCode;
}

extension $PreferencesExtension on Preferences {
  Preferences copyWith({bool? quota, bool? security, bool? shares}) {
    return Preferences(quota: quota ?? this.quota, security: security ?? this.security, shares: shares ?? this.shares);
  }

  Preferences copyWithWrapped({Wrapped<bool>? quota, Wrapped<bool>? security, Wrapped<bool>? shares}) {
    return Preferences(
      quota: (quota != null ? quota.value : this.quota),
      security: (security != null ? security.value : this.security),
      shares: (shares != null ? shares.value : this.shares),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class PreviewRegeneration {
  const PreviewRegeneration({required this.files});

  factory PreviewRegeneration.fromJson(Map<String, dynamic> json) => _$PreviewRegenerationFromJson(json);

  static const toJsonFactory = _$PreviewRegenerationToJson;
  Map<String, dynamic> toJson() => _$PreviewRegenerationToJson(this);

  @JsonKey(name: 'files', includeIfNull: false)
  final int files;
  static const fromJsonFactory = _$PreviewRegenerationFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PreviewRegeneration &&
            (identical(other.files, files) || const DeepCollectionEquality().equals(other.files, files)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(files) ^ runtimeType.hashCode;
}

extension $PreviewRegenerationExtension on PreviewRegeneration {
  PreviewRegeneration copyWith({int? files}) {
    return PreviewRegeneration(files: files ?? this.files);
  }

  PreviewRegeneration copyWithWrapped({Wrapped<int>? files}) {
    return PreviewRegeneration(files: (files != null ? files.value : this.files));
  }
}

@JsonSerializable(explicitToJson: true)
class Profile {
  const Profile({
    required this.address,
    this.age,
    required this.displayName,
    required this.email,
    required this.firstName,
    required this.lastName,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);

  static const toJsonFactory = _$ProfileToJson;
  Map<String, dynamic> toJson() => _$ProfileToJson(this);

  @JsonKey(name: 'address', includeIfNull: false)
  final String address;
  @JsonKey(name: 'age', includeIfNull: false)
  final int? age;
  @JsonKey(name: 'displayName', includeIfNull: false)
  final String displayName;
  @JsonKey(name: 'email', includeIfNull: false)
  final String email;
  @JsonKey(name: 'firstName', includeIfNull: false)
  final String firstName;
  @JsonKey(name: 'lastName', includeIfNull: false)
  final String lastName;
  static const fromJsonFactory = _$ProfileFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Profile &&
            (identical(other.address, address) || const DeepCollectionEquality().equals(other.address, address)) &&
            (identical(other.age, age) || const DeepCollectionEquality().equals(other.age, age)) &&
            (identical(other.displayName, displayName) ||
                const DeepCollectionEquality().equals(other.displayName, displayName)) &&
            (identical(other.email, email) || const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(other.firstName, firstName)) &&
            (identical(other.lastName, lastName) || const DeepCollectionEquality().equals(other.lastName, lastName)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(age) ^
      const DeepCollectionEquality().hash(displayName) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      runtimeType.hashCode;
}

extension $ProfileExtension on Profile {
  Profile copyWith({
    String? address,
    int? age,
    String? displayName,
    String? email,
    String? firstName,
    String? lastName,
  }) {
    return Profile(
      address: address ?? this.address,
      age: age ?? this.age,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
    );
  }

  Profile copyWithWrapped({
    Wrapped<String>? address,
    Wrapped<int?>? age,
    Wrapped<String>? displayName,
    Wrapped<String>? email,
    Wrapped<String>? firstName,
    Wrapped<String>? lastName,
  }) {
    return Profile(
      address: (address != null ? address.value : this.address),
      age: (age != null ? age.value : this.age),
      displayName: (displayName != null ? displayName.value : this.displayName),
      email: (email != null ? email.value : this.email),
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ProviderOrder {
  const ProviderOrder({this.ids});

  factory ProviderOrder.fromJson(Map<String, dynamic> json) => _$ProviderOrderFromJson(json);

  static const toJsonFactory = _$ProviderOrderToJson;
  Map<String, dynamic> toJson() => _$ProviderOrderToJson(this);

  @JsonKey(name: 'ids', includeIfNull: false, defaultValue: <String>[])
  final List<String>? ids;
  static const fromJsonFactory = _$ProviderOrderFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ProviderOrder &&
            (identical(other.ids, ids) || const DeepCollectionEquality().equals(other.ids, ids)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(ids) ^ runtimeType.hashCode;
}

extension $ProviderOrderExtension on ProviderOrder {
  ProviderOrder copyWith({List<String>? ids}) {
    return ProviderOrder(ids: ids ?? this.ids);
  }

  ProviderOrder copyWithWrapped({Wrapped<List<String>?>? ids}) {
    return ProviderOrder(ids: (ids != null ? ids.value : this.ids));
  }
}

@JsonSerializable(explicitToJson: true)
class QueryFilter {
  const QueryFilter({required this.end, required this.key, required this.op, required this.start, this.values});

  factory QueryFilter.fromJson(Map<String, dynamic> json) => _$QueryFilterFromJson(json);

  static const toJsonFactory = _$QueryFilterToJson;
  Map<String, dynamic> toJson() => _$QueryFilterToJson(this);

  @JsonKey(name: 'end', includeIfNull: false)
  final int end;
  @JsonKey(name: 'key', includeIfNull: false, toJson: queryFilterKeyToJson, fromJson: queryFilterKeyFromJson)
  final enums.QueryFilterKey key;
  @JsonKey(name: 'op', includeIfNull: false, toJson: queryFilterOpToJson, fromJson: queryFilterOpFromJson)
  final enums.QueryFilterOp op;
  @JsonKey(name: 'start', includeIfNull: false)
  final int start;
  @JsonKey(name: 'values', includeIfNull: false, defaultValue: <String>[])
  final List<String>? values;
  static const fromJsonFactory = _$QueryFilterFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is QueryFilter &&
            (identical(other.end, end) || const DeepCollectionEquality().equals(other.end, end)) &&
            (identical(other.key, key) || const DeepCollectionEquality().equals(other.key, key)) &&
            (identical(other.op, op) || const DeepCollectionEquality().equals(other.op, op)) &&
            (identical(other.start, start) || const DeepCollectionEquality().equals(other.start, start)) &&
            (identical(other.values, values) || const DeepCollectionEquality().equals(other.values, values)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(end) ^
      const DeepCollectionEquality().hash(key) ^
      const DeepCollectionEquality().hash(op) ^
      const DeepCollectionEquality().hash(start) ^
      const DeepCollectionEquality().hash(values) ^
      runtimeType.hashCode;
}

extension $QueryFilterExtension on QueryFilter {
  QueryFilter copyWith({
    int? end,
    enums.QueryFilterKey? key,
    enums.QueryFilterOp? op,
    int? start,
    List<String>? values,
  }) {
    return QueryFilter(
      end: end ?? this.end,
      key: key ?? this.key,
      op: op ?? this.op,
      start: start ?? this.start,
      values: values ?? this.values,
    );
  }

  QueryFilter copyWithWrapped({
    Wrapped<int>? end,
    Wrapped<enums.QueryFilterKey>? key,
    Wrapped<enums.QueryFilterOp>? op,
    Wrapped<int>? start,
    Wrapped<List<String>?>? values,
  }) {
    return QueryFilter(
      end: (end != null ? end.value : this.end),
      key: (key != null ? key.value : this.key),
      op: (op != null ? op.value : this.op),
      start: (start != null ? start.value : this.start),
      values: (values != null ? values.value : this.values),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class QueryWarning {
  const QueryWarning({required this.end, required this.message, required this.start});

  factory QueryWarning.fromJson(Map<String, dynamic> json) => _$QueryWarningFromJson(json);

  static const toJsonFactory = _$QueryWarningToJson;
  Map<String, dynamic> toJson() => _$QueryWarningToJson(this);

  @JsonKey(name: 'end', includeIfNull: false)
  final int end;
  @JsonKey(name: 'message', includeIfNull: false)
  final String message;
  @JsonKey(name: 'start', includeIfNull: false)
  final int start;
  static const fromJsonFactory = _$QueryWarningFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is QueryWarning &&
            (identical(other.end, end) || const DeepCollectionEquality().equals(other.end, end)) &&
            (identical(other.message, message) || const DeepCollectionEquality().equals(other.message, message)) &&
            (identical(other.start, start) || const DeepCollectionEquality().equals(other.start, start)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(end) ^
      const DeepCollectionEquality().hash(message) ^
      const DeepCollectionEquality().hash(start) ^
      runtimeType.hashCode;
}

extension $QueryWarningExtension on QueryWarning {
  QueryWarning copyWith({int? end, String? message, int? start}) {
    return QueryWarning(end: end ?? this.end, message: message ?? this.message, start: start ?? this.start);
  }

  QueryWarning copyWithWrapped({Wrapped<int>? end, Wrapped<String>? message, Wrapped<int>? start}) {
    return QueryWarning(
      end: (end != null ? end.value : this.end),
      message: (message != null ? message.value : this.message),
      start: (start != null ? start.value : this.start),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RecipeImportRequest {
  const RecipeImportRequest({this.content, required this.folder, this.url});

  factory RecipeImportRequest.fromJson(Map<String, dynamic> json) => _$RecipeImportRequestFromJson(json);

  static const toJsonFactory = _$RecipeImportRequestToJson;
  Map<String, dynamic> toJson() => _$RecipeImportRequestToJson(this);

  @JsonKey(name: 'content', includeIfNull: false)
  final String? content;
  @JsonKey(name: 'folder', includeIfNull: false)
  final String folder;
  @JsonKey(name: 'url', includeIfNull: false)
  final String? url;
  static const fromJsonFactory = _$RecipeImportRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RecipeImportRequest &&
            (identical(other.content, content) || const DeepCollectionEquality().equals(other.content, content)) &&
            (identical(other.folder, folder) || const DeepCollectionEquality().equals(other.folder, folder)) &&
            (identical(other.url, url) || const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(content) ^
      const DeepCollectionEquality().hash(folder) ^
      const DeepCollectionEquality().hash(url) ^
      runtimeType.hashCode;
}

extension $RecipeImportRequestExtension on RecipeImportRequest {
  RecipeImportRequest copyWith({String? content, String? folder, String? url}) {
    return RecipeImportRequest(content: content ?? this.content, folder: folder ?? this.folder, url: url ?? this.url);
  }

  RecipeImportRequest copyWithWrapped({Wrapped<String?>? content, Wrapped<String>? folder, Wrapped<String?>? url}) {
    return RecipeImportRequest(
      content: (content != null ? content.value : this.content),
      folder: (folder != null ? folder.value : this.folder),
      url: (url != null ? url.value : this.url),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Recipient {
  const Recipient({this.avatar, required this.id, required this.kind, required this.name, this.username});

  factory Recipient.fromJson(Map<String, dynamic> json) => _$RecipientFromJson(json);

  static const toJsonFactory = _$RecipientToJson;
  Map<String, dynamic> toJson() => _$RecipientToJson(this);

  @JsonKey(name: 'avatar', includeIfNull: false)
  final Avatar? avatar;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'kind', includeIfNull: false, toJson: recipientKindToJson, fromJson: recipientKindFromJson)
  final enums.RecipientKind kind;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'username', includeIfNull: false)
  final String? username;
  static const fromJsonFactory = _$RecipientFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Recipient &&
            (identical(other.avatar, avatar) || const DeepCollectionEquality().equals(other.avatar, avatar)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.username, username) || const DeepCollectionEquality().equals(other.username, username)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(avatar) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(username) ^
      runtimeType.hashCode;
}

extension $RecipientExtension on Recipient {
  Recipient copyWith({Avatar? avatar, int? id, enums.RecipientKind? kind, String? name, String? username}) {
    return Recipient(
      avatar: avatar ?? this.avatar,
      id: id ?? this.id,
      kind: kind ?? this.kind,
      name: name ?? this.name,
      username: username ?? this.username,
    );
  }

  Recipient copyWithWrapped({
    Wrapped<Avatar?>? avatar,
    Wrapped<int>? id,
    Wrapped<enums.RecipientKind>? kind,
    Wrapped<String>? name,
    Wrapped<String?>? username,
  }) {
    return Recipient(
      avatar: (avatar != null ? avatar.value : this.avatar),
      id: (id != null ? id.value : this.id),
      kind: (kind != null ? kind.value : this.kind),
      name: (name != null ? name.value : this.name),
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RecipientRef {
  const RecipientRef({required this.id, required this.kind});

  factory RecipientRef.fromJson(Map<String, dynamic> json) => _$RecipientRefFromJson(json);

  static const toJsonFactory = _$RecipientRefToJson;
  Map<String, dynamic> toJson() => _$RecipientRefToJson(this);

  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'kind', includeIfNull: false, toJson: recipientRefKindToJson, fromJson: recipientRefKindFromJson)
  final enums.RecipientRefKind kind;
  static const fromJsonFactory = _$RecipientRefFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RecipientRef &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^ const DeepCollectionEquality().hash(kind) ^ runtimeType.hashCode;
}

extension $RecipientRefExtension on RecipientRef {
  RecipientRef copyWith({int? id, enums.RecipientRefKind? kind}) {
    return RecipientRef(id: id ?? this.id, kind: kind ?? this.kind);
  }

  RecipientRef copyWithWrapped({Wrapped<int>? id, Wrapped<enums.RecipientRefKind>? kind}) {
    return RecipientRef(id: (id != null ? id.value : this.id), kind: (kind != null ? kind.value : this.kind));
  }
}

@JsonSerializable(explicitToJson: true)
class RecoveryCodes {
  const RecoveryCodes({this.codes});

  factory RecoveryCodes.fromJson(Map<String, dynamic> json) => _$RecoveryCodesFromJson(json);

  static const toJsonFactory = _$RecoveryCodesToJson;
  Map<String, dynamic> toJson() => _$RecoveryCodesToJson(this);

  @JsonKey(name: 'codes', includeIfNull: false, defaultValue: <String>[])
  final List<String>? codes;
  static const fromJsonFactory = _$RecoveryCodesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RecoveryCodes &&
            (identical(other.codes, codes) || const DeepCollectionEquality().equals(other.codes, codes)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(codes) ^ runtimeType.hashCode;
}

extension $RecoveryCodesExtension on RecoveryCodes {
  RecoveryCodes copyWith({List<String>? codes}) {
    return RecoveryCodes(codes: codes ?? this.codes);
  }

  RecoveryCodes copyWithWrapped({Wrapped<List<String>?>? codes}) {
    return RecoveryCodes(codes: (codes != null ? codes.value : this.codes));
  }
}

@JsonSerializable(explicitToJson: true)
class RefreshRequest {
  const RefreshRequest({this.deviceName, required this.refreshToken});

  factory RefreshRequest.fromJson(Map<String, dynamic> json) => _$RefreshRequestFromJson(json);

  static const toJsonFactory = _$RefreshRequestToJson;
  Map<String, dynamic> toJson() => _$RefreshRequestToJson(this);

  @JsonKey(name: 'deviceName', includeIfNull: false)
  final String? deviceName;
  @JsonKey(name: 'refreshToken', includeIfNull: false)
  final String refreshToken;
  static const fromJsonFactory = _$RefreshRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RefreshRequest &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(other.deviceName, deviceName)) &&
            (identical(other.refreshToken, refreshToken) ||
                const DeepCollectionEquality().equals(other.refreshToken, refreshToken)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(deviceName) ^
      const DeepCollectionEquality().hash(refreshToken) ^
      runtimeType.hashCode;
}

extension $RefreshRequestExtension on RefreshRequest {
  RefreshRequest copyWith({String? deviceName, String? refreshToken}) {
    return RefreshRequest(deviceName: deviceName ?? this.deviceName, refreshToken: refreshToken ?? this.refreshToken);
  }

  RefreshRequest copyWithWrapped({Wrapped<String?>? deviceName, Wrapped<String>? refreshToken}) {
    return RefreshRequest(
      deviceName: (deviceName != null ? deviceName.value : this.deviceName),
      refreshToken: (refreshToken != null ? refreshToken.value : this.refreshToken),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RemoteEntry {
  const RemoteEntry({
    required this.etag,
    required this.isDir,
    required this.mime,
    required this.mtime,
    required this.name,
    required this.path,
    required this.permissions,
    required this.rev,
    required this.size,
  });

  factory RemoteEntry.fromJson(Map<String, dynamic> json) => _$RemoteEntryFromJson(json);

  static const toJsonFactory = _$RemoteEntryToJson;
  Map<String, dynamic> toJson() => _$RemoteEntryToJson(this);

  @JsonKey(name: 'etag', includeIfNull: false)
  final String etag;
  @JsonKey(name: 'isDir', includeIfNull: false)
  final bool isDir;
  @JsonKey(name: 'mime', includeIfNull: false)
  final String mime;
  @JsonKey(name: 'mtime', includeIfNull: false)
  final DateTime mtime;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final SharePermissions permissions;
  @JsonKey(name: 'rev', includeIfNull: false)
  final int rev;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  static const fromJsonFactory = _$RemoteEntryFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RemoteEntry &&
            (identical(other.etag, etag) || const DeepCollectionEquality().equals(other.etag, etag)) &&
            (identical(other.isDir, isDir) || const DeepCollectionEquality().equals(other.isDir, isDir)) &&
            (identical(other.mime, mime) || const DeepCollectionEquality().equals(other.mime, mime)) &&
            (identical(other.mtime, mtime) || const DeepCollectionEquality().equals(other.mtime, mtime)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.rev, rev) || const DeepCollectionEquality().equals(other.rev, rev)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(etag) ^
      const DeepCollectionEquality().hash(isDir) ^
      const DeepCollectionEquality().hash(mime) ^
      const DeepCollectionEquality().hash(mtime) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(rev) ^
      const DeepCollectionEquality().hash(size) ^
      runtimeType.hashCode;
}

extension $RemoteEntryExtension on RemoteEntry {
  RemoteEntry copyWith({
    String? etag,
    bool? isDir,
    String? mime,
    DateTime? mtime,
    String? name,
    String? path,
    SharePermissions? permissions,
    int? rev,
    int? size,
  }) {
    return RemoteEntry(
      etag: etag ?? this.etag,
      isDir: isDir ?? this.isDir,
      mime: mime ?? this.mime,
      mtime: mtime ?? this.mtime,
      name: name ?? this.name,
      path: path ?? this.path,
      permissions: permissions ?? this.permissions,
      rev: rev ?? this.rev,
      size: size ?? this.size,
    );
  }

  RemoteEntry copyWithWrapped({
    Wrapped<String>? etag,
    Wrapped<bool>? isDir,
    Wrapped<String>? mime,
    Wrapped<DateTime>? mtime,
    Wrapped<String>? name,
    Wrapped<String>? path,
    Wrapped<SharePermissions>? permissions,
    Wrapped<int>? rev,
    Wrapped<int>? size,
  }) {
    return RemoteEntry(
      etag: (etag != null ? etag.value : this.etag),
      isDir: (isDir != null ? isDir.value : this.isDir),
      mime: (mime != null ? mime.value : this.mime),
      mtime: (mtime != null ? mtime.value : this.mtime),
      name: (name != null ? name.value : this.name),
      path: (path != null ? path.value : this.path),
      permissions: (permissions != null ? permissions.value : this.permissions),
      rev: (rev != null ? rev.value : this.rev),
      size: (size != null ? size.value : this.size),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RemoteListResponse {
  const RemoteListResponse({this.entries, required this.item});

  factory RemoteListResponse.fromJson(Map<String, dynamic> json) => _$RemoteListResponseFromJson(json);

  static const toJsonFactory = _$RemoteListResponseToJson;
  Map<String, dynamic> toJson() => _$RemoteListResponseToJson(this);

  @JsonKey(name: 'entries', includeIfNull: false, defaultValue: <RemoteEntry>[])
  final List<RemoteEntry>? entries;
  @JsonKey(name: 'item', includeIfNull: false)
  final RemoteEntry item;
  static const fromJsonFactory = _$RemoteListResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RemoteListResponse &&
            (identical(other.entries, entries) || const DeepCollectionEquality().equals(other.entries, entries)) &&
            (identical(other.item, item) || const DeepCollectionEquality().equals(other.item, item)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(entries) ^ const DeepCollectionEquality().hash(item) ^ runtimeType.hashCode;
}

extension $RemoteListResponseExtension on RemoteListResponse {
  RemoteListResponse copyWith({List<RemoteEntry>? entries, RemoteEntry? item}) {
    return RemoteListResponse(entries: entries ?? this.entries, item: item ?? this.item);
  }

  RemoteListResponse copyWithWrapped({Wrapped<List<RemoteEntry>?>? entries, Wrapped<RemoteEntry>? item}) {
    return RemoteListResponse(
      entries: (entries != null ? entries.value : this.entries),
      item: (item != null ? item.value : this.item),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ResolveRequest {
  const ResolveRequest({this.ids});

  factory ResolveRequest.fromJson(Map<String, dynamic> json) => _$ResolveRequestFromJson(json);

  static const toJsonFactory = _$ResolveRequestToJson;
  Map<String, dynamic> toJson() => _$ResolveRequestToJson(this);

  @JsonKey(name: 'ids', includeIfNull: false, defaultValue: <int>[])
  final List<int>? ids;
  static const fromJsonFactory = _$ResolveRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ResolveRequest &&
            (identical(other.ids, ids) || const DeepCollectionEquality().equals(other.ids, ids)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(ids) ^ runtimeType.hashCode;
}

extension $ResolveRequestExtension on ResolveRequest {
  ResolveRequest copyWith({List<int>? ids}) {
    return ResolveRequest(ids: ids ?? this.ids);
  }

  ResolveRequest copyWithWrapped({Wrapped<List<int>?>? ids}) {
    return ResolveRequest(ids: (ids != null ? ids.value : this.ids));
  }
}

@JsonSerializable(explicitToJson: true)
class ResolveResponse {
  const ResolveResponse({this.entries});

  factory ResolveResponse.fromJson(Map<String, dynamic> json) => _$ResolveResponseFromJson(json);

  static const toJsonFactory = _$ResolveResponseToJson;
  Map<String, dynamic> toJson() => _$ResolveResponseToJson(this);

  @JsonKey(name: 'entries', includeIfNull: false, defaultValue: <Entry>[])
  final List<Entry>? entries;
  static const fromJsonFactory = _$ResolveResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ResolveResponse &&
            (identical(other.entries, entries) || const DeepCollectionEquality().equals(other.entries, entries)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(entries) ^ runtimeType.hashCode;
}

extension $ResolveResponseExtension on ResolveResponse {
  ResolveResponse copyWith({List<Entry>? entries}) {
    return ResolveResponse(entries: entries ?? this.entries);
  }

  ResolveResponse copyWithWrapped({Wrapped<List<Entry>?>? entries}) {
    return ResolveResponse(entries: (entries != null ? entries.value : this.entries));
  }
}

@JsonSerializable(explicitToJson: true)
class RestoreRequest {
  const RestoreRequest({this.onConflict});

  factory RestoreRequest.fromJson(Map<String, dynamic> json) => _$RestoreRequestFromJson(json);

  static const toJsonFactory = _$RestoreRequestToJson;
  Map<String, dynamic> toJson() => _$RestoreRequestToJson(this);

  @JsonKey(
    name: 'onConflict',
    includeIfNull: false,
    toJson: restoreRequestOnConflictNullableToJson,
    fromJson: restoreRequestOnConflictOnConflictNullableFromJson,
  )
  final enums.RestoreRequestOnConflict? onConflict;
  static enums.RestoreRequestOnConflict? restoreRequestOnConflictOnConflictNullableFromJson(Object? value) =>
      restoreRequestOnConflictNullableFromJson(value, enums.RestoreRequestOnConflict.fail);

  static const fromJsonFactory = _$RestoreRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RestoreRequest &&
            (identical(other.onConflict, onConflict) ||
                const DeepCollectionEquality().equals(other.onConflict, onConflict)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(onConflict) ^ runtimeType.hashCode;
}

extension $RestoreRequestExtension on RestoreRequest {
  RestoreRequest copyWith({enums.RestoreRequestOnConflict? onConflict}) {
    return RestoreRequest(onConflict: onConflict ?? this.onConflict);
  }

  RestoreRequest copyWithWrapped({Wrapped<enums.RestoreRequestOnConflict?>? onConflict}) {
    return RestoreRequest(onConflict: (onConflict != null ? onConflict.value : this.onConflict));
  }
}

@JsonSerializable(explicitToJson: true)
class Results {
  const Results({
    required this.facets,
    this.filters,
    required this.query,
    this.results,
    required this.total,
    this.warnings,
  });

  factory Results.fromJson(Map<String, dynamic> json) => _$ResultsFromJson(json);

  static const toJsonFactory = _$ResultsToJson;
  Map<String, dynamic> toJson() => _$ResultsToJson(this);

  @JsonKey(name: 'facets', includeIfNull: false)
  final Facets facets;
  @JsonKey(name: 'filters', includeIfNull: false, defaultValue: <QueryFilter>[])
  final List<QueryFilter>? filters;
  @JsonKey(name: 'query', includeIfNull: false)
  final String query;
  @JsonKey(name: 'results', includeIfNull: false, defaultValue: <Match>[])
  final List<Match>? results;
  @JsonKey(name: 'total', includeIfNull: false)
  final int total;
  @JsonKey(name: 'warnings', includeIfNull: false, defaultValue: <QueryWarning>[])
  final List<QueryWarning>? warnings;
  static const fromJsonFactory = _$ResultsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Results &&
            (identical(other.facets, facets) || const DeepCollectionEquality().equals(other.facets, facets)) &&
            (identical(other.filters, filters) || const DeepCollectionEquality().equals(other.filters, filters)) &&
            (identical(other.query, query) || const DeepCollectionEquality().equals(other.query, query)) &&
            (identical(other.results, results) || const DeepCollectionEquality().equals(other.results, results)) &&
            (identical(other.total, total) || const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.warnings, warnings) || const DeepCollectionEquality().equals(other.warnings, warnings)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(facets) ^
      const DeepCollectionEquality().hash(filters) ^
      const DeepCollectionEquality().hash(query) ^
      const DeepCollectionEquality().hash(results) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(warnings) ^
      runtimeType.hashCode;
}

extension $ResultsExtension on Results {
  Results copyWith({
    Facets? facets,
    List<QueryFilter>? filters,
    String? query,
    List<Match>? results,
    int? total,
    List<QueryWarning>? warnings,
  }) {
    return Results(
      facets: facets ?? this.facets,
      filters: filters ?? this.filters,
      query: query ?? this.query,
      results: results ?? this.results,
      total: total ?? this.total,
      warnings: warnings ?? this.warnings,
    );
  }

  Results copyWithWrapped({
    Wrapped<Facets>? facets,
    Wrapped<List<QueryFilter>?>? filters,
    Wrapped<String>? query,
    Wrapped<List<Match>?>? results,
    Wrapped<int>? total,
    Wrapped<List<QueryWarning>?>? warnings,
  }) {
    return Results(
      facets: (facets != null ? facets.value : this.facets),
      filters: (filters != null ? filters.value : this.filters),
      query: (query != null ? query.value : this.query),
      results: (results != null ? results.value : this.results),
      total: (total != null ? total.value : this.total),
      warnings: (warnings != null ? warnings.value : this.warnings),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RoleChange {
  const RoleChange({required this.role});

  factory RoleChange.fromJson(Map<String, dynamic> json) => _$RoleChangeFromJson(json);

  static const toJsonFactory = _$RoleChangeToJson;
  Map<String, dynamic> toJson() => _$RoleChangeToJson(this);

  @JsonKey(name: 'role', includeIfNull: false, toJson: roleChangeRoleToJson, fromJson: roleChangeRoleFromJson)
  final enums.RoleChangeRole role;
  static const fromJsonFactory = _$RoleChangeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RoleChange &&
            (identical(other.role, role) || const DeepCollectionEquality().equals(other.role, role)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(role) ^ runtimeType.hashCode;
}

extension $RoleChangeExtension on RoleChange {
  RoleChange copyWith({enums.RoleChangeRole? role}) {
    return RoleChange(role: role ?? this.role);
  }

  RoleChange copyWithWrapped({Wrapped<enums.RoleChangeRole>? role}) {
    return RoleChange(role: (role != null ? role.value : this.role));
  }
}

@JsonSerializable(explicitToJson: true)
class RsvpEventInputBody {
  const RsvpEventInputBody({this.recurrenceId, required this.status});

  factory RsvpEventInputBody.fromJson(Map<String, dynamic> json) => _$RsvpEventInputBodyFromJson(json);

  static const toJsonFactory = _$RsvpEventInputBodyToJson;
  Map<String, dynamic> toJson() => _$RsvpEventInputBodyToJson(this);

  @JsonKey(name: 'recurrenceId', includeIfNull: false)
  final String? recurrenceId;
  @JsonKey(name: 'status', includeIfNull: false)
  final String status;
  static const fromJsonFactory = _$RsvpEventInputBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RsvpEventInputBody &&
            (identical(other.recurrenceId, recurrenceId) ||
                const DeepCollectionEquality().equals(other.recurrenceId, recurrenceId)) &&
            (identical(other.status, status) || const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(recurrenceId) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $RsvpEventInputBodyExtension on RsvpEventInputBody {
  RsvpEventInputBody copyWith({String? recurrenceId, String? status}) {
    return RsvpEventInputBody(recurrenceId: recurrenceId ?? this.recurrenceId, status: status ?? this.status);
  }

  RsvpEventInputBody copyWithWrapped({Wrapped<String?>? recurrenceId, Wrapped<String>? status}) {
    return RsvpEventInputBody(
      recurrenceId: (recurrenceId != null ? recurrenceId.value : this.recurrenceId),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SearchStatus {
  const SearchStatus({required this.documents, required this.extraction, this.lastSync});

  factory SearchStatus.fromJson(Map<String, dynamic> json) => _$SearchStatusFromJson(json);

  static const toJsonFactory = _$SearchStatusToJson;
  Map<String, dynamic> toJson() => _$SearchStatusToJson(this);

  @JsonKey(name: 'documents', includeIfNull: false)
  final int documents;
  @JsonKey(name: 'extraction', includeIfNull: false)
  final ExtractionStatus extraction;
  @JsonKey(name: 'lastSync', includeIfNull: false)
  final DateTime? lastSync;
  static const fromJsonFactory = _$SearchStatusFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SearchStatus &&
            (identical(other.documents, documents) ||
                const DeepCollectionEquality().equals(other.documents, documents)) &&
            (identical(other.extraction, extraction) ||
                const DeepCollectionEquality().equals(other.extraction, extraction)) &&
            (identical(other.lastSync, lastSync) || const DeepCollectionEquality().equals(other.lastSync, lastSync)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(documents) ^
      const DeepCollectionEquality().hash(extraction) ^
      const DeepCollectionEquality().hash(lastSync) ^
      runtimeType.hashCode;
}

extension $SearchStatusExtension on SearchStatus {
  SearchStatus copyWith({int? documents, ExtractionStatus? extraction, DateTime? lastSync}) {
    return SearchStatus(
      documents: documents ?? this.documents,
      extraction: extraction ?? this.extraction,
      lastSync: lastSync ?? this.lastSync,
    );
  }

  SearchStatus copyWithWrapped({
    Wrapped<int>? documents,
    Wrapped<ExtractionStatus>? extraction,
    Wrapped<DateTime?>? lastSync,
  }) {
    return SearchStatus(
      documents: (documents != null ? documents.value : this.documents),
      extraction: (extraction != null ? extraction.value : this.extraction),
      lastSync: (lastSync != null ? lastSync.value : this.lastSync),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SecondFactorRequest {
  const SecondFactorRequest({required this.challenge, this.code, this.deviceName, this.recoveryCode});

  factory SecondFactorRequest.fromJson(Map<String, dynamic> json) => _$SecondFactorRequestFromJson(json);

  static const toJsonFactory = _$SecondFactorRequestToJson;
  Map<String, dynamic> toJson() => _$SecondFactorRequestToJson(this);

  @JsonKey(name: 'challenge', includeIfNull: false)
  final String challenge;
  @JsonKey(name: 'code', includeIfNull: false)
  final String? code;
  @JsonKey(name: 'deviceName', includeIfNull: false)
  final String? deviceName;
  @JsonKey(name: 'recoveryCode', includeIfNull: false)
  final String? recoveryCode;
  static const fromJsonFactory = _$SecondFactorRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SecondFactorRequest &&
            (identical(other.challenge, challenge) ||
                const DeepCollectionEquality().equals(other.challenge, challenge)) &&
            (identical(other.code, code) || const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(other.deviceName, deviceName)) &&
            (identical(other.recoveryCode, recoveryCode) ||
                const DeepCollectionEquality().equals(other.recoveryCode, recoveryCode)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(challenge) ^
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(deviceName) ^
      const DeepCollectionEquality().hash(recoveryCode) ^
      runtimeType.hashCode;
}

extension $SecondFactorRequestExtension on SecondFactorRequest {
  SecondFactorRequest copyWith({String? challenge, String? code, String? deviceName, String? recoveryCode}) {
    return SecondFactorRequest(
      challenge: challenge ?? this.challenge,
      code: code ?? this.code,
      deviceName: deviceName ?? this.deviceName,
      recoveryCode: recoveryCode ?? this.recoveryCode,
    );
  }

  SecondFactorRequest copyWithWrapped({
    Wrapped<String>? challenge,
    Wrapped<String?>? code,
    Wrapped<String?>? deviceName,
    Wrapped<String?>? recoveryCode,
  }) {
    return SecondFactorRequest(
      challenge: (challenge != null ? challenge.value : this.challenge),
      code: (code != null ? code.value : this.code),
      deviceName: (deviceName != null ? deviceName.value : this.deviceName),
      recoveryCode: (recoveryCode != null ? recoveryCode.value : this.recoveryCode),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Server {
  const Server({
    required this.allowPrivateNetwork,
    required this.apiVersion,
    required this.createdAt,
    this.discoveredAt,
    required this.id,
    required this.keyFingerprint,
    required this.provider,
    required this.remote,
    required this.signsRequests,
    required this.verifySenderAddress,
  });

  factory Server.fromJson(Map<String, dynamic> json) => _$ServerFromJson(json);

  static const toJsonFactory = _$ServerToJson;
  Map<String, dynamic> toJson() => _$ServerToJson(this);

  @JsonKey(name: 'allowPrivateNetwork', includeIfNull: false)
  final bool allowPrivateNetwork;
  @JsonKey(name: 'apiVersion', includeIfNull: false)
  final String apiVersion;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'discoveredAt', includeIfNull: false)
  final DateTime? discoveredAt;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'keyFingerprint', includeIfNull: false)
  final String keyFingerprint;
  @JsonKey(name: 'provider', includeIfNull: false)
  final String provider;
  @JsonKey(name: 'remote', includeIfNull: false)
  final String remote;
  @JsonKey(name: 'signsRequests', includeIfNull: false)
  final bool signsRequests;
  @JsonKey(name: 'verifySenderAddress', includeIfNull: false)
  final bool verifySenderAddress;
  static const fromJsonFactory = _$ServerFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Server &&
            (identical(other.allowPrivateNetwork, allowPrivateNetwork) ||
                const DeepCollectionEquality().equals(other.allowPrivateNetwork, allowPrivateNetwork)) &&
            (identical(other.apiVersion, apiVersion) ||
                const DeepCollectionEquality().equals(other.apiVersion, apiVersion)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.discoveredAt, discoveredAt) ||
                const DeepCollectionEquality().equals(other.discoveredAt, discoveredAt)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.keyFingerprint, keyFingerprint) ||
                const DeepCollectionEquality().equals(other.keyFingerprint, keyFingerprint)) &&
            (identical(other.provider, provider) || const DeepCollectionEquality().equals(other.provider, provider)) &&
            (identical(other.remote, remote) || const DeepCollectionEquality().equals(other.remote, remote)) &&
            (identical(other.signsRequests, signsRequests) ||
                const DeepCollectionEquality().equals(other.signsRequests, signsRequests)) &&
            (identical(other.verifySenderAddress, verifySenderAddress) ||
                const DeepCollectionEquality().equals(other.verifySenderAddress, verifySenderAddress)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(allowPrivateNetwork) ^
      const DeepCollectionEquality().hash(apiVersion) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(discoveredAt) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(keyFingerprint) ^
      const DeepCollectionEquality().hash(provider) ^
      const DeepCollectionEquality().hash(remote) ^
      const DeepCollectionEquality().hash(signsRequests) ^
      const DeepCollectionEquality().hash(verifySenderAddress) ^
      runtimeType.hashCode;
}

extension $ServerExtension on Server {
  Server copyWith({
    bool? allowPrivateNetwork,
    String? apiVersion,
    DateTime? createdAt,
    DateTime? discoveredAt,
    int? id,
    String? keyFingerprint,
    String? provider,
    String? remote,
    bool? signsRequests,
    bool? verifySenderAddress,
  }) {
    return Server(
      allowPrivateNetwork: allowPrivateNetwork ?? this.allowPrivateNetwork,
      apiVersion: apiVersion ?? this.apiVersion,
      createdAt: createdAt ?? this.createdAt,
      discoveredAt: discoveredAt ?? this.discoveredAt,
      id: id ?? this.id,
      keyFingerprint: keyFingerprint ?? this.keyFingerprint,
      provider: provider ?? this.provider,
      remote: remote ?? this.remote,
      signsRequests: signsRequests ?? this.signsRequests,
      verifySenderAddress: verifySenderAddress ?? this.verifySenderAddress,
    );
  }

  Server copyWithWrapped({
    Wrapped<bool>? allowPrivateNetwork,
    Wrapped<String>? apiVersion,
    Wrapped<DateTime>? createdAt,
    Wrapped<DateTime?>? discoveredAt,
    Wrapped<int>? id,
    Wrapped<String>? keyFingerprint,
    Wrapped<String>? provider,
    Wrapped<String>? remote,
    Wrapped<bool>? signsRequests,
    Wrapped<bool>? verifySenderAddress,
  }) {
    return Server(
      allowPrivateNetwork: (allowPrivateNetwork != null ? allowPrivateNetwork.value : this.allowPrivateNetwork),
      apiVersion: (apiVersion != null ? apiVersion.value : this.apiVersion),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      discoveredAt: (discoveredAt != null ? discoveredAt.value : this.discoveredAt),
      id: (id != null ? id.value : this.id),
      keyFingerprint: (keyFingerprint != null ? keyFingerprint.value : this.keyFingerprint),
      provider: (provider != null ? provider.value : this.provider),
      remote: (remote != null ? remote.value : this.remote),
      signsRequests: (signsRequests != null ? signsRequests.value : this.signsRequests),
      verifySenderAddress: (verifySenderAddress != null ? verifySenderAddress.value : this.verifySenderAddress),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ServerInfo {
  const ServerInfo({required this.buildNumber, this.instanceProof, required this.version});

  factory ServerInfo.fromJson(Map<String, dynamic> json) => _$ServerInfoFromJson(json);

  static const toJsonFactory = _$ServerInfoToJson;
  Map<String, dynamic> toJson() => _$ServerInfoToJson(this);

  @JsonKey(name: 'buildNumber', includeIfNull: false)
  final String buildNumber;
  @JsonKey(name: 'instanceProof', includeIfNull: false)
  final String? instanceProof;
  @JsonKey(name: 'version', includeIfNull: false)
  final String version;
  static const fromJsonFactory = _$ServerInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerInfo &&
            (identical(other.buildNumber, buildNumber) ||
                const DeepCollectionEquality().equals(other.buildNumber, buildNumber)) &&
            (identical(other.instanceProof, instanceProof) ||
                const DeepCollectionEquality().equals(other.instanceProof, instanceProof)) &&
            (identical(other.version, version) || const DeepCollectionEquality().equals(other.version, version)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(buildNumber) ^
      const DeepCollectionEquality().hash(instanceProof) ^
      const DeepCollectionEquality().hash(version) ^
      runtimeType.hashCode;
}

extension $ServerInfoExtension on ServerInfo {
  ServerInfo copyWith({String? buildNumber, String? instanceProof, String? version}) {
    return ServerInfo(
      buildNumber: buildNumber ?? this.buildNumber,
      instanceProof: instanceProof ?? this.instanceProof,
      version: version ?? this.version,
    );
  }

  ServerInfo copyWithWrapped({
    Wrapped<String>? buildNumber,
    Wrapped<String?>? instanceProof,
    Wrapped<String>? version,
  }) {
    return ServerInfo(
      buildNumber: (buildNumber != null ? buildNumber.value : this.buildNumber),
      instanceProof: (instanceProof != null ? instanceProof.value : this.instanceProof),
      version: (version != null ? version.value : this.version),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ServerInstance {
  const ServerInstance({required this.instanceId});

  factory ServerInstance.fromJson(Map<String, dynamic> json) => _$ServerInstanceFromJson(json);

  static const toJsonFactory = _$ServerInstanceToJson;
  Map<String, dynamic> toJson() => _$ServerInstanceToJson(this);

  @JsonKey(name: 'instanceId', includeIfNull: false)
  final String instanceId;
  static const fromJsonFactory = _$ServerInstanceFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerInstance &&
            (identical(other.instanceId, instanceId) ||
                const DeepCollectionEquality().equals(other.instanceId, instanceId)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(instanceId) ^ runtimeType.hashCode;
}

extension $ServerInstanceExtension on ServerInstance {
  ServerInstance copyWith({String? instanceId}) {
    return ServerInstance(instanceId: instanceId ?? this.instanceId);
  }

  ServerInstance copyWithWrapped({Wrapped<String>? instanceId}) {
    return ServerInstance(instanceId: (instanceId != null ? instanceId.value : this.instanceId));
  }
}

@JsonSerializable(explicitToJson: true)
class ServerLogEntry {
  const ServerLogEntry({
    required this.attrs,
    required this.component,
    required this.id,
    required this.level,
    required this.message,
    this.time,
  });

  factory ServerLogEntry.fromJson(Map<String, dynamic> json) => _$ServerLogEntryFromJson(json);

  static const toJsonFactory = _$ServerLogEntryToJson;
  Map<String, dynamic> toJson() => _$ServerLogEntryToJson(this);

  @JsonKey(name: 'attrs', includeIfNull: false)
  final Map<String, dynamic> attrs;
  @JsonKey(name: 'component', includeIfNull: false)
  final String component;
  @JsonKey(name: 'id', includeIfNull: false)
  final String id;
  @JsonKey(name: 'level', includeIfNull: false)
  final String level;
  @JsonKey(name: 'message', includeIfNull: false)
  final String message;
  @JsonKey(name: 'time', includeIfNull: false)
  final DateTime? time;
  static const fromJsonFactory = _$ServerLogEntryFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerLogEntry &&
            (identical(other.attrs, attrs) || const DeepCollectionEquality().equals(other.attrs, attrs)) &&
            (identical(other.component, component) ||
                const DeepCollectionEquality().equals(other.component, component)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.level, level) || const DeepCollectionEquality().equals(other.level, level)) &&
            (identical(other.message, message) || const DeepCollectionEquality().equals(other.message, message)) &&
            (identical(other.time, time) || const DeepCollectionEquality().equals(other.time, time)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(attrs) ^
      const DeepCollectionEquality().hash(component) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(level) ^
      const DeepCollectionEquality().hash(message) ^
      const DeepCollectionEquality().hash(time) ^
      runtimeType.hashCode;
}

extension $ServerLogEntryExtension on ServerLogEntry {
  ServerLogEntry copyWith({
    Map<String, dynamic>? attrs,
    String? component,
    String? id,
    String? level,
    String? message,
    DateTime? time,
  }) {
    return ServerLogEntry(
      attrs: attrs ?? this.attrs,
      component: component ?? this.component,
      id: id ?? this.id,
      level: level ?? this.level,
      message: message ?? this.message,
      time: time ?? this.time,
    );
  }

  ServerLogEntry copyWithWrapped({
    Wrapped<Map<String, dynamic>>? attrs,
    Wrapped<String>? component,
    Wrapped<String>? id,
    Wrapped<String>? level,
    Wrapped<String>? message,
    Wrapped<DateTime?>? time,
  }) {
    return ServerLogEntry(
      attrs: (attrs != null ? attrs.value : this.attrs),
      component: (component != null ? component.value : this.component),
      id: (id != null ? id.value : this.id),
      level: (level != null ? level.value : this.level),
      message: (message != null ? message.value : this.message),
      time: (time != null ? time.value : this.time),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ServerLogFile {
  const ServerLogFile({required this.day, required this.name, required this.size});

  factory ServerLogFile.fromJson(Map<String, dynamic> json) => _$ServerLogFileFromJson(json);

  static const toJsonFactory = _$ServerLogFileToJson;
  Map<String, dynamic> toJson() => _$ServerLogFileToJson(this);

  @JsonKey(name: 'day', includeIfNull: false, toJson: _dateToJson)
  final DateTime day;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  static const fromJsonFactory = _$ServerLogFileFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerLogFile &&
            (identical(other.day, day) || const DeepCollectionEquality().equals(other.day, day)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(day) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(size) ^
      runtimeType.hashCode;
}

extension $ServerLogFileExtension on ServerLogFile {
  ServerLogFile copyWith({DateTime? day, String? name, int? size}) {
    return ServerLogFile(day: day ?? this.day, name: name ?? this.name, size: size ?? this.size);
  }

  ServerLogFile copyWithWrapped({Wrapped<DateTime>? day, Wrapped<String>? name, Wrapped<int>? size}) {
    return ServerLogFile(
      day: (day != null ? day.value : this.day),
      name: (name != null ? name.value : this.name),
      size: (size != null ? size.value : this.size),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ServerLogPage {
  const ServerLogPage({this.entries, required this.nextCursor});

  factory ServerLogPage.fromJson(Map<String, dynamic> json) => _$ServerLogPageFromJson(json);

  static const toJsonFactory = _$ServerLogPageToJson;
  Map<String, dynamic> toJson() => _$ServerLogPageToJson(this);

  @JsonKey(name: 'entries', includeIfNull: false, defaultValue: <ServerLogEntry>[])
  final List<ServerLogEntry>? entries;
  @JsonKey(name: 'nextCursor', includeIfNull: false)
  final String nextCursor;
  static const fromJsonFactory = _$ServerLogPageFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerLogPage &&
            (identical(other.entries, entries) || const DeepCollectionEquality().equals(other.entries, entries)) &&
            (identical(other.nextCursor, nextCursor) ||
                const DeepCollectionEquality().equals(other.nextCursor, nextCursor)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(entries) ^
      const DeepCollectionEquality().hash(nextCursor) ^
      runtimeType.hashCode;
}

extension $ServerLogPageExtension on ServerLogPage {
  ServerLogPage copyWith({List<ServerLogEntry>? entries, String? nextCursor}) {
    return ServerLogPage(entries: entries ?? this.entries, nextCursor: nextCursor ?? this.nextCursor);
  }

  ServerLogPage copyWithWrapped({Wrapped<List<ServerLogEntry>?>? entries, Wrapped<String>? nextCursor}) {
    return ServerLogPage(
      entries: (entries != null ? entries.value : this.entries),
      nextCursor: (nextCursor != null ? nextCursor.value : this.nextCursor),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ServerOptions {
  const ServerOptions({this.allowPrivateNetwork, this.skipAddressCheck});

  factory ServerOptions.fromJson(Map<String, dynamic> json) => _$ServerOptionsFromJson(json);

  static const toJsonFactory = _$ServerOptionsToJson;
  Map<String, dynamic> toJson() => _$ServerOptionsToJson(this);

  @JsonKey(name: 'allowPrivateNetwork', includeIfNull: false)
  final bool? allowPrivateNetwork;
  @JsonKey(name: 'skipAddressCheck', includeIfNull: false)
  final bool? skipAddressCheck;
  static const fromJsonFactory = _$ServerOptionsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerOptions &&
            (identical(other.allowPrivateNetwork, allowPrivateNetwork) ||
                const DeepCollectionEquality().equals(other.allowPrivateNetwork, allowPrivateNetwork)) &&
            (identical(other.skipAddressCheck, skipAddressCheck) ||
                const DeepCollectionEquality().equals(other.skipAddressCheck, skipAddressCheck)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(allowPrivateNetwork) ^
      const DeepCollectionEquality().hash(skipAddressCheck) ^
      runtimeType.hashCode;
}

extension $ServerOptionsExtension on ServerOptions {
  ServerOptions copyWith({bool? allowPrivateNetwork, bool? skipAddressCheck}) {
    return ServerOptions(
      allowPrivateNetwork: allowPrivateNetwork ?? this.allowPrivateNetwork,
      skipAddressCheck: skipAddressCheck ?? this.skipAddressCheck,
    );
  }

  ServerOptions copyWithWrapped({Wrapped<bool?>? allowPrivateNetwork, Wrapped<bool?>? skipAddressCheck}) {
    return ServerOptions(
      allowPrivateNetwork: (allowPrivateNetwork != null ? allowPrivateNetwork.value : this.allowPrivateNetwork),
      skipAddressCheck: (skipAddressCheck != null ? skipAddressCheck.value : this.skipAddressCheck),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ServerSettings {
  const ServerSettings({
    required this.accentColor,
    required this.federationEnabled,
    required this.instanceName,
    required this.ocrEnabled,
    this.ocrLanguages,
    required this.ocrMaxPages,
    required this.requireTwoFactor,
    required this.searchContentEnabled,
    required this.smtpFrom,
    required this.smtpHost,
    required this.smtpManagedByConfig,
    required this.smtpPasswordSet,
    required this.smtpPort,
    required this.smtpSecurity,
    required this.smtpUsername,
    required this.trashEnabled,
    required this.trashRetentionDays,
    required this.twoFactorGraceDays,
    required this.versionsEnabled,
    required this.versionsKeepAllHours,
    required this.versionsMaxAgeDays,
    required this.versionsMaxPerFile,
    required this.welcomeMessage,
  });

  factory ServerSettings.fromJson(Map<String, dynamic> json) => _$ServerSettingsFromJson(json);

  static const toJsonFactory = _$ServerSettingsToJson;
  Map<String, dynamic> toJson() => _$ServerSettingsToJson(this);

  @JsonKey(name: 'accentColor', includeIfNull: false)
  final String accentColor;
  @JsonKey(name: 'federationEnabled', includeIfNull: false)
  final bool federationEnabled;
  @JsonKey(name: 'instanceName', includeIfNull: false)
  final String instanceName;
  @JsonKey(name: 'ocrEnabled', includeIfNull: false)
  final bool ocrEnabled;
  @JsonKey(name: 'ocrLanguages', includeIfNull: false, defaultValue: <String>[])
  final List<String>? ocrLanguages;
  @JsonKey(name: 'ocrMaxPages', includeIfNull: false)
  final int ocrMaxPages;
  @JsonKey(name: 'requireTwoFactor', includeIfNull: false)
  final bool requireTwoFactor;
  @JsonKey(name: 'searchContentEnabled', includeIfNull: false)
  final bool searchContentEnabled;
  @JsonKey(name: 'smtpFrom', includeIfNull: false)
  final String smtpFrom;
  @JsonKey(name: 'smtpHost', includeIfNull: false)
  final String smtpHost;
  @JsonKey(name: 'smtpManagedByConfig', includeIfNull: false)
  final bool smtpManagedByConfig;
  @JsonKey(name: 'smtpPasswordSet', includeIfNull: false)
  final bool smtpPasswordSet;
  @JsonKey(name: 'smtpPort', includeIfNull: false)
  final int smtpPort;
  @JsonKey(
    name: 'smtpSecurity',
    includeIfNull: false,
    toJson: serverSettingsSmtpSecurityToJson,
    fromJson: serverSettingsSmtpSecurityFromJson,
  )
  final enums.ServerSettingsSmtpSecurity smtpSecurity;
  @JsonKey(name: 'smtpUsername', includeIfNull: false)
  final String smtpUsername;
  @JsonKey(name: 'trashEnabled', includeIfNull: false)
  final bool trashEnabled;
  @JsonKey(name: 'trashRetentionDays', includeIfNull: false)
  final int trashRetentionDays;
  @JsonKey(name: 'twoFactorGraceDays', includeIfNull: false)
  final int twoFactorGraceDays;
  @JsonKey(name: 'versionsEnabled', includeIfNull: false)
  final bool versionsEnabled;
  @JsonKey(name: 'versionsKeepAllHours', includeIfNull: false)
  final int versionsKeepAllHours;
  @JsonKey(name: 'versionsMaxAgeDays', includeIfNull: false)
  final int versionsMaxAgeDays;
  @JsonKey(name: 'versionsMaxPerFile', includeIfNull: false)
  final int versionsMaxPerFile;
  @JsonKey(name: 'welcomeMessage', includeIfNull: false)
  final String welcomeMessage;
  static const fromJsonFactory = _$ServerSettingsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerSettings &&
            (identical(other.accentColor, accentColor) ||
                const DeepCollectionEquality().equals(other.accentColor, accentColor)) &&
            (identical(other.federationEnabled, federationEnabled) ||
                const DeepCollectionEquality().equals(other.federationEnabled, federationEnabled)) &&
            (identical(other.instanceName, instanceName) ||
                const DeepCollectionEquality().equals(other.instanceName, instanceName)) &&
            (identical(other.ocrEnabled, ocrEnabled) ||
                const DeepCollectionEquality().equals(other.ocrEnabled, ocrEnabled)) &&
            (identical(other.ocrLanguages, ocrLanguages) ||
                const DeepCollectionEquality().equals(other.ocrLanguages, ocrLanguages)) &&
            (identical(other.ocrMaxPages, ocrMaxPages) ||
                const DeepCollectionEquality().equals(other.ocrMaxPages, ocrMaxPages)) &&
            (identical(other.requireTwoFactor, requireTwoFactor) ||
                const DeepCollectionEquality().equals(other.requireTwoFactor, requireTwoFactor)) &&
            (identical(other.searchContentEnabled, searchContentEnabled) ||
                const DeepCollectionEquality().equals(other.searchContentEnabled, searchContentEnabled)) &&
            (identical(other.smtpFrom, smtpFrom) || const DeepCollectionEquality().equals(other.smtpFrom, smtpFrom)) &&
            (identical(other.smtpHost, smtpHost) || const DeepCollectionEquality().equals(other.smtpHost, smtpHost)) &&
            (identical(other.smtpManagedByConfig, smtpManagedByConfig) ||
                const DeepCollectionEquality().equals(other.smtpManagedByConfig, smtpManagedByConfig)) &&
            (identical(other.smtpPasswordSet, smtpPasswordSet) ||
                const DeepCollectionEquality().equals(other.smtpPasswordSet, smtpPasswordSet)) &&
            (identical(other.smtpPort, smtpPort) || const DeepCollectionEquality().equals(other.smtpPort, smtpPort)) &&
            (identical(other.smtpSecurity, smtpSecurity) ||
                const DeepCollectionEquality().equals(other.smtpSecurity, smtpSecurity)) &&
            (identical(other.smtpUsername, smtpUsername) ||
                const DeepCollectionEquality().equals(other.smtpUsername, smtpUsername)) &&
            (identical(other.trashEnabled, trashEnabled) ||
                const DeepCollectionEquality().equals(other.trashEnabled, trashEnabled)) &&
            (identical(other.trashRetentionDays, trashRetentionDays) ||
                const DeepCollectionEquality().equals(other.trashRetentionDays, trashRetentionDays)) &&
            (identical(other.twoFactorGraceDays, twoFactorGraceDays) ||
                const DeepCollectionEquality().equals(other.twoFactorGraceDays, twoFactorGraceDays)) &&
            (identical(other.versionsEnabled, versionsEnabled) ||
                const DeepCollectionEquality().equals(other.versionsEnabled, versionsEnabled)) &&
            (identical(other.versionsKeepAllHours, versionsKeepAllHours) ||
                const DeepCollectionEquality().equals(other.versionsKeepAllHours, versionsKeepAllHours)) &&
            (identical(other.versionsMaxAgeDays, versionsMaxAgeDays) ||
                const DeepCollectionEquality().equals(other.versionsMaxAgeDays, versionsMaxAgeDays)) &&
            (identical(other.versionsMaxPerFile, versionsMaxPerFile) ||
                const DeepCollectionEquality().equals(other.versionsMaxPerFile, versionsMaxPerFile)) &&
            (identical(other.welcomeMessage, welcomeMessage) ||
                const DeepCollectionEquality().equals(other.welcomeMessage, welcomeMessage)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accentColor) ^
      const DeepCollectionEquality().hash(federationEnabled) ^
      const DeepCollectionEquality().hash(instanceName) ^
      const DeepCollectionEquality().hash(ocrEnabled) ^
      const DeepCollectionEquality().hash(ocrLanguages) ^
      const DeepCollectionEquality().hash(ocrMaxPages) ^
      const DeepCollectionEquality().hash(requireTwoFactor) ^
      const DeepCollectionEquality().hash(searchContentEnabled) ^
      const DeepCollectionEquality().hash(smtpFrom) ^
      const DeepCollectionEquality().hash(smtpHost) ^
      const DeepCollectionEquality().hash(smtpManagedByConfig) ^
      const DeepCollectionEquality().hash(smtpPasswordSet) ^
      const DeepCollectionEquality().hash(smtpPort) ^
      const DeepCollectionEquality().hash(smtpSecurity) ^
      const DeepCollectionEquality().hash(smtpUsername) ^
      const DeepCollectionEquality().hash(trashEnabled) ^
      const DeepCollectionEquality().hash(trashRetentionDays) ^
      const DeepCollectionEquality().hash(twoFactorGraceDays) ^
      const DeepCollectionEquality().hash(versionsEnabled) ^
      const DeepCollectionEquality().hash(versionsKeepAllHours) ^
      const DeepCollectionEquality().hash(versionsMaxAgeDays) ^
      const DeepCollectionEquality().hash(versionsMaxPerFile) ^
      const DeepCollectionEquality().hash(welcomeMessage) ^
      runtimeType.hashCode;
}

extension $ServerSettingsExtension on ServerSettings {
  ServerSettings copyWith({
    String? accentColor,
    bool? federationEnabled,
    String? instanceName,
    bool? ocrEnabled,
    List<String>? ocrLanguages,
    int? ocrMaxPages,
    bool? requireTwoFactor,
    bool? searchContentEnabled,
    String? smtpFrom,
    String? smtpHost,
    bool? smtpManagedByConfig,
    bool? smtpPasswordSet,
    int? smtpPort,
    enums.ServerSettingsSmtpSecurity? smtpSecurity,
    String? smtpUsername,
    bool? trashEnabled,
    int? trashRetentionDays,
    int? twoFactorGraceDays,
    bool? versionsEnabled,
    int? versionsKeepAllHours,
    int? versionsMaxAgeDays,
    int? versionsMaxPerFile,
    String? welcomeMessage,
  }) {
    return ServerSettings(
      accentColor: accentColor ?? this.accentColor,
      federationEnabled: federationEnabled ?? this.federationEnabled,
      instanceName: instanceName ?? this.instanceName,
      ocrEnabled: ocrEnabled ?? this.ocrEnabled,
      ocrLanguages: ocrLanguages ?? this.ocrLanguages,
      ocrMaxPages: ocrMaxPages ?? this.ocrMaxPages,
      requireTwoFactor: requireTwoFactor ?? this.requireTwoFactor,
      searchContentEnabled: searchContentEnabled ?? this.searchContentEnabled,
      smtpFrom: smtpFrom ?? this.smtpFrom,
      smtpHost: smtpHost ?? this.smtpHost,
      smtpManagedByConfig: smtpManagedByConfig ?? this.smtpManagedByConfig,
      smtpPasswordSet: smtpPasswordSet ?? this.smtpPasswordSet,
      smtpPort: smtpPort ?? this.smtpPort,
      smtpSecurity: smtpSecurity ?? this.smtpSecurity,
      smtpUsername: smtpUsername ?? this.smtpUsername,
      trashEnabled: trashEnabled ?? this.trashEnabled,
      trashRetentionDays: trashRetentionDays ?? this.trashRetentionDays,
      twoFactorGraceDays: twoFactorGraceDays ?? this.twoFactorGraceDays,
      versionsEnabled: versionsEnabled ?? this.versionsEnabled,
      versionsKeepAllHours: versionsKeepAllHours ?? this.versionsKeepAllHours,
      versionsMaxAgeDays: versionsMaxAgeDays ?? this.versionsMaxAgeDays,
      versionsMaxPerFile: versionsMaxPerFile ?? this.versionsMaxPerFile,
      welcomeMessage: welcomeMessage ?? this.welcomeMessage,
    );
  }

  ServerSettings copyWithWrapped({
    Wrapped<String>? accentColor,
    Wrapped<bool>? federationEnabled,
    Wrapped<String>? instanceName,
    Wrapped<bool>? ocrEnabled,
    Wrapped<List<String>?>? ocrLanguages,
    Wrapped<int>? ocrMaxPages,
    Wrapped<bool>? requireTwoFactor,
    Wrapped<bool>? searchContentEnabled,
    Wrapped<String>? smtpFrom,
    Wrapped<String>? smtpHost,
    Wrapped<bool>? smtpManagedByConfig,
    Wrapped<bool>? smtpPasswordSet,
    Wrapped<int>? smtpPort,
    Wrapped<enums.ServerSettingsSmtpSecurity>? smtpSecurity,
    Wrapped<String>? smtpUsername,
    Wrapped<bool>? trashEnabled,
    Wrapped<int>? trashRetentionDays,
    Wrapped<int>? twoFactorGraceDays,
    Wrapped<bool>? versionsEnabled,
    Wrapped<int>? versionsKeepAllHours,
    Wrapped<int>? versionsMaxAgeDays,
    Wrapped<int>? versionsMaxPerFile,
    Wrapped<String>? welcomeMessage,
  }) {
    return ServerSettings(
      accentColor: (accentColor != null ? accentColor.value : this.accentColor),
      federationEnabled: (federationEnabled != null ? federationEnabled.value : this.federationEnabled),
      instanceName: (instanceName != null ? instanceName.value : this.instanceName),
      ocrEnabled: (ocrEnabled != null ? ocrEnabled.value : this.ocrEnabled),
      ocrLanguages: (ocrLanguages != null ? ocrLanguages.value : this.ocrLanguages),
      ocrMaxPages: (ocrMaxPages != null ? ocrMaxPages.value : this.ocrMaxPages),
      requireTwoFactor: (requireTwoFactor != null ? requireTwoFactor.value : this.requireTwoFactor),
      searchContentEnabled: (searchContentEnabled != null ? searchContentEnabled.value : this.searchContentEnabled),
      smtpFrom: (smtpFrom != null ? smtpFrom.value : this.smtpFrom),
      smtpHost: (smtpHost != null ? smtpHost.value : this.smtpHost),
      smtpManagedByConfig: (smtpManagedByConfig != null ? smtpManagedByConfig.value : this.smtpManagedByConfig),
      smtpPasswordSet: (smtpPasswordSet != null ? smtpPasswordSet.value : this.smtpPasswordSet),
      smtpPort: (smtpPort != null ? smtpPort.value : this.smtpPort),
      smtpSecurity: (smtpSecurity != null ? smtpSecurity.value : this.smtpSecurity),
      smtpUsername: (smtpUsername != null ? smtpUsername.value : this.smtpUsername),
      trashEnabled: (trashEnabled != null ? trashEnabled.value : this.trashEnabled),
      trashRetentionDays: (trashRetentionDays != null ? trashRetentionDays.value : this.trashRetentionDays),
      twoFactorGraceDays: (twoFactorGraceDays != null ? twoFactorGraceDays.value : this.twoFactorGraceDays),
      versionsEnabled: (versionsEnabled != null ? versionsEnabled.value : this.versionsEnabled),
      versionsKeepAllHours: (versionsKeepAllHours != null ? versionsKeepAllHours.value : this.versionsKeepAllHours),
      versionsMaxAgeDays: (versionsMaxAgeDays != null ? versionsMaxAgeDays.value : this.versionsMaxAgeDays),
      versionsMaxPerFile: (versionsMaxPerFile != null ? versionsMaxPerFile.value : this.versionsMaxPerFile),
      welcomeMessage: (welcomeMessage != null ? welcomeMessage.value : this.welcomeMessage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ServerSettingsChanges {
  const ServerSettingsChanges({
    this.accentColor,
    this.federationEnabled,
    this.instanceName,
    this.ocrEnabled,
    this.ocrLanguages,
    this.ocrMaxPages,
    this.requireTwoFactor,
    this.searchContentEnabled,
    this.smtpFrom,
    this.smtpHost,
    this.smtpPassword,
    this.smtpPort,
    this.smtpSecurity,
    this.smtpUsername,
    this.trashEnabled,
    this.trashRetentionDays,
    this.twoFactorGraceDays,
    this.versionsEnabled,
    this.versionsKeepAllHours,
    this.versionsMaxAgeDays,
    this.versionsMaxPerFile,
    this.welcomeMessage,
  });

  factory ServerSettingsChanges.fromJson(Map<String, dynamic> json) => _$ServerSettingsChangesFromJson(json);

  static const toJsonFactory = _$ServerSettingsChangesToJson;
  Map<String, dynamic> toJson() => _$ServerSettingsChangesToJson(this);

  @JsonKey(name: 'accentColor', includeIfNull: false)
  final String? accentColor;
  @JsonKey(name: 'federationEnabled', includeIfNull: false)
  final bool? federationEnabled;
  @JsonKey(name: 'instanceName', includeIfNull: false)
  final String? instanceName;
  @JsonKey(name: 'ocrEnabled', includeIfNull: false)
  final bool? ocrEnabled;
  @JsonKey(name: 'ocrLanguages', includeIfNull: false, defaultValue: <String>[])
  final List<String>? ocrLanguages;
  @JsonKey(name: 'ocrMaxPages', includeIfNull: false)
  final int? ocrMaxPages;
  @JsonKey(name: 'requireTwoFactor', includeIfNull: false)
  final bool? requireTwoFactor;
  @JsonKey(name: 'searchContentEnabled', includeIfNull: false)
  final bool? searchContentEnabled;
  @JsonKey(name: 'smtpFrom', includeIfNull: false)
  final String? smtpFrom;
  @JsonKey(name: 'smtpHost', includeIfNull: false)
  final String? smtpHost;
  @JsonKey(name: 'smtpPassword', includeIfNull: false)
  final String? smtpPassword;
  @JsonKey(name: 'smtpPort', includeIfNull: false)
  final int? smtpPort;
  @JsonKey(
    name: 'smtpSecurity',
    includeIfNull: false,
    toJson: serverSettingsChangesSmtpSecurityNullableToJson,
    fromJson: serverSettingsChangesSmtpSecurityNullableFromJson,
  )
  final enums.ServerSettingsChangesSmtpSecurity? smtpSecurity;
  @JsonKey(name: 'smtpUsername', includeIfNull: false)
  final String? smtpUsername;
  @JsonKey(name: 'trashEnabled', includeIfNull: false)
  final bool? trashEnabled;
  @JsonKey(name: 'trashRetentionDays', includeIfNull: false)
  final int? trashRetentionDays;
  @JsonKey(name: 'twoFactorGraceDays', includeIfNull: false)
  final int? twoFactorGraceDays;
  @JsonKey(name: 'versionsEnabled', includeIfNull: false)
  final bool? versionsEnabled;
  @JsonKey(name: 'versionsKeepAllHours', includeIfNull: false)
  final int? versionsKeepAllHours;
  @JsonKey(name: 'versionsMaxAgeDays', includeIfNull: false)
  final int? versionsMaxAgeDays;
  @JsonKey(name: 'versionsMaxPerFile', includeIfNull: false)
  final int? versionsMaxPerFile;
  @JsonKey(name: 'welcomeMessage', includeIfNull: false)
  final String? welcomeMessage;
  static const fromJsonFactory = _$ServerSettingsChangesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServerSettingsChanges &&
            (identical(other.accentColor, accentColor) ||
                const DeepCollectionEquality().equals(other.accentColor, accentColor)) &&
            (identical(other.federationEnabled, federationEnabled) ||
                const DeepCollectionEquality().equals(other.federationEnabled, federationEnabled)) &&
            (identical(other.instanceName, instanceName) ||
                const DeepCollectionEquality().equals(other.instanceName, instanceName)) &&
            (identical(other.ocrEnabled, ocrEnabled) ||
                const DeepCollectionEquality().equals(other.ocrEnabled, ocrEnabled)) &&
            (identical(other.ocrLanguages, ocrLanguages) ||
                const DeepCollectionEquality().equals(other.ocrLanguages, ocrLanguages)) &&
            (identical(other.ocrMaxPages, ocrMaxPages) ||
                const DeepCollectionEquality().equals(other.ocrMaxPages, ocrMaxPages)) &&
            (identical(other.requireTwoFactor, requireTwoFactor) ||
                const DeepCollectionEquality().equals(other.requireTwoFactor, requireTwoFactor)) &&
            (identical(other.searchContentEnabled, searchContentEnabled) ||
                const DeepCollectionEquality().equals(other.searchContentEnabled, searchContentEnabled)) &&
            (identical(other.smtpFrom, smtpFrom) || const DeepCollectionEquality().equals(other.smtpFrom, smtpFrom)) &&
            (identical(other.smtpHost, smtpHost) || const DeepCollectionEquality().equals(other.smtpHost, smtpHost)) &&
            (identical(other.smtpPassword, smtpPassword) ||
                const DeepCollectionEquality().equals(other.smtpPassword, smtpPassword)) &&
            (identical(other.smtpPort, smtpPort) || const DeepCollectionEquality().equals(other.smtpPort, smtpPort)) &&
            (identical(other.smtpSecurity, smtpSecurity) ||
                const DeepCollectionEquality().equals(other.smtpSecurity, smtpSecurity)) &&
            (identical(other.smtpUsername, smtpUsername) ||
                const DeepCollectionEquality().equals(other.smtpUsername, smtpUsername)) &&
            (identical(other.trashEnabled, trashEnabled) ||
                const DeepCollectionEquality().equals(other.trashEnabled, trashEnabled)) &&
            (identical(other.trashRetentionDays, trashRetentionDays) ||
                const DeepCollectionEquality().equals(other.trashRetentionDays, trashRetentionDays)) &&
            (identical(other.twoFactorGraceDays, twoFactorGraceDays) ||
                const DeepCollectionEquality().equals(other.twoFactorGraceDays, twoFactorGraceDays)) &&
            (identical(other.versionsEnabled, versionsEnabled) ||
                const DeepCollectionEquality().equals(other.versionsEnabled, versionsEnabled)) &&
            (identical(other.versionsKeepAllHours, versionsKeepAllHours) ||
                const DeepCollectionEquality().equals(other.versionsKeepAllHours, versionsKeepAllHours)) &&
            (identical(other.versionsMaxAgeDays, versionsMaxAgeDays) ||
                const DeepCollectionEquality().equals(other.versionsMaxAgeDays, versionsMaxAgeDays)) &&
            (identical(other.versionsMaxPerFile, versionsMaxPerFile) ||
                const DeepCollectionEquality().equals(other.versionsMaxPerFile, versionsMaxPerFile)) &&
            (identical(other.welcomeMessage, welcomeMessage) ||
                const DeepCollectionEquality().equals(other.welcomeMessage, welcomeMessage)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accentColor) ^
      const DeepCollectionEquality().hash(federationEnabled) ^
      const DeepCollectionEquality().hash(instanceName) ^
      const DeepCollectionEquality().hash(ocrEnabled) ^
      const DeepCollectionEquality().hash(ocrLanguages) ^
      const DeepCollectionEquality().hash(ocrMaxPages) ^
      const DeepCollectionEquality().hash(requireTwoFactor) ^
      const DeepCollectionEquality().hash(searchContentEnabled) ^
      const DeepCollectionEquality().hash(smtpFrom) ^
      const DeepCollectionEquality().hash(smtpHost) ^
      const DeepCollectionEquality().hash(smtpPassword) ^
      const DeepCollectionEquality().hash(smtpPort) ^
      const DeepCollectionEquality().hash(smtpSecurity) ^
      const DeepCollectionEquality().hash(smtpUsername) ^
      const DeepCollectionEquality().hash(trashEnabled) ^
      const DeepCollectionEquality().hash(trashRetentionDays) ^
      const DeepCollectionEquality().hash(twoFactorGraceDays) ^
      const DeepCollectionEquality().hash(versionsEnabled) ^
      const DeepCollectionEquality().hash(versionsKeepAllHours) ^
      const DeepCollectionEquality().hash(versionsMaxAgeDays) ^
      const DeepCollectionEquality().hash(versionsMaxPerFile) ^
      const DeepCollectionEquality().hash(welcomeMessage) ^
      runtimeType.hashCode;
}

extension $ServerSettingsChangesExtension on ServerSettingsChanges {
  ServerSettingsChanges copyWith({
    String? accentColor,
    bool? federationEnabled,
    String? instanceName,
    bool? ocrEnabled,
    List<String>? ocrLanguages,
    int? ocrMaxPages,
    bool? requireTwoFactor,
    bool? searchContentEnabled,
    String? smtpFrom,
    String? smtpHost,
    String? smtpPassword,
    int? smtpPort,
    enums.ServerSettingsChangesSmtpSecurity? smtpSecurity,
    String? smtpUsername,
    bool? trashEnabled,
    int? trashRetentionDays,
    int? twoFactorGraceDays,
    bool? versionsEnabled,
    int? versionsKeepAllHours,
    int? versionsMaxAgeDays,
    int? versionsMaxPerFile,
    String? welcomeMessage,
  }) {
    return ServerSettingsChanges(
      accentColor: accentColor ?? this.accentColor,
      federationEnabled: federationEnabled ?? this.federationEnabled,
      instanceName: instanceName ?? this.instanceName,
      ocrEnabled: ocrEnabled ?? this.ocrEnabled,
      ocrLanguages: ocrLanguages ?? this.ocrLanguages,
      ocrMaxPages: ocrMaxPages ?? this.ocrMaxPages,
      requireTwoFactor: requireTwoFactor ?? this.requireTwoFactor,
      searchContentEnabled: searchContentEnabled ?? this.searchContentEnabled,
      smtpFrom: smtpFrom ?? this.smtpFrom,
      smtpHost: smtpHost ?? this.smtpHost,
      smtpPassword: smtpPassword ?? this.smtpPassword,
      smtpPort: smtpPort ?? this.smtpPort,
      smtpSecurity: smtpSecurity ?? this.smtpSecurity,
      smtpUsername: smtpUsername ?? this.smtpUsername,
      trashEnabled: trashEnabled ?? this.trashEnabled,
      trashRetentionDays: trashRetentionDays ?? this.trashRetentionDays,
      twoFactorGraceDays: twoFactorGraceDays ?? this.twoFactorGraceDays,
      versionsEnabled: versionsEnabled ?? this.versionsEnabled,
      versionsKeepAllHours: versionsKeepAllHours ?? this.versionsKeepAllHours,
      versionsMaxAgeDays: versionsMaxAgeDays ?? this.versionsMaxAgeDays,
      versionsMaxPerFile: versionsMaxPerFile ?? this.versionsMaxPerFile,
      welcomeMessage: welcomeMessage ?? this.welcomeMessage,
    );
  }

  ServerSettingsChanges copyWithWrapped({
    Wrapped<String?>? accentColor,
    Wrapped<bool?>? federationEnabled,
    Wrapped<String?>? instanceName,
    Wrapped<bool?>? ocrEnabled,
    Wrapped<List<String>?>? ocrLanguages,
    Wrapped<int?>? ocrMaxPages,
    Wrapped<bool?>? requireTwoFactor,
    Wrapped<bool?>? searchContentEnabled,
    Wrapped<String?>? smtpFrom,
    Wrapped<String?>? smtpHost,
    Wrapped<String?>? smtpPassword,
    Wrapped<int?>? smtpPort,
    Wrapped<enums.ServerSettingsChangesSmtpSecurity?>? smtpSecurity,
    Wrapped<String?>? smtpUsername,
    Wrapped<bool?>? trashEnabled,
    Wrapped<int?>? trashRetentionDays,
    Wrapped<int?>? twoFactorGraceDays,
    Wrapped<bool?>? versionsEnabled,
    Wrapped<int?>? versionsKeepAllHours,
    Wrapped<int?>? versionsMaxAgeDays,
    Wrapped<int?>? versionsMaxPerFile,
    Wrapped<String?>? welcomeMessage,
  }) {
    return ServerSettingsChanges(
      accentColor: (accentColor != null ? accentColor.value : this.accentColor),
      federationEnabled: (federationEnabled != null ? federationEnabled.value : this.federationEnabled),
      instanceName: (instanceName != null ? instanceName.value : this.instanceName),
      ocrEnabled: (ocrEnabled != null ? ocrEnabled.value : this.ocrEnabled),
      ocrLanguages: (ocrLanguages != null ? ocrLanguages.value : this.ocrLanguages),
      ocrMaxPages: (ocrMaxPages != null ? ocrMaxPages.value : this.ocrMaxPages),
      requireTwoFactor: (requireTwoFactor != null ? requireTwoFactor.value : this.requireTwoFactor),
      searchContentEnabled: (searchContentEnabled != null ? searchContentEnabled.value : this.searchContentEnabled),
      smtpFrom: (smtpFrom != null ? smtpFrom.value : this.smtpFrom),
      smtpHost: (smtpHost != null ? smtpHost.value : this.smtpHost),
      smtpPassword: (smtpPassword != null ? smtpPassword.value : this.smtpPassword),
      smtpPort: (smtpPort != null ? smtpPort.value : this.smtpPort),
      smtpSecurity: (smtpSecurity != null ? smtpSecurity.value : this.smtpSecurity),
      smtpUsername: (smtpUsername != null ? smtpUsername.value : this.smtpUsername),
      trashEnabled: (trashEnabled != null ? trashEnabled.value : this.trashEnabled),
      trashRetentionDays: (trashRetentionDays != null ? trashRetentionDays.value : this.trashRetentionDays),
      twoFactorGraceDays: (twoFactorGraceDays != null ? twoFactorGraceDays.value : this.twoFactorGraceDays),
      versionsEnabled: (versionsEnabled != null ? versionsEnabled.value : this.versionsEnabled),
      versionsKeepAllHours: (versionsKeepAllHours != null ? versionsKeepAllHours.value : this.versionsKeepAllHours),
      versionsMaxAgeDays: (versionsMaxAgeDays != null ? versionsMaxAgeDays.value : this.versionsMaxAgeDays),
      versionsMaxPerFile: (versionsMaxPerFile != null ? versionsMaxPerFile.value : this.versionsMaxPerFile),
      welcomeMessage: (welcomeMessage != null ? welcomeMessage.value : this.welcomeMessage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SessionRequest {
  const SessionRequest({this.deviceName});

  factory SessionRequest.fromJson(Map<String, dynamic> json) => _$SessionRequestFromJson(json);

  static const toJsonFactory = _$SessionRequestToJson;
  Map<String, dynamic> toJson() => _$SessionRequestToJson(this);

  @JsonKey(name: 'deviceName', includeIfNull: false)
  final String? deviceName;
  static const fromJsonFactory = _$SessionRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SessionRequest &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(other.deviceName, deviceName)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(deviceName) ^ runtimeType.hashCode;
}

extension $SessionRequestExtension on SessionRequest {
  SessionRequest copyWith({String? deviceName}) {
    return SessionRequest(deviceName: deviceName ?? this.deviceName);
  }

  SessionRequest copyWithWrapped({Wrapped<String?>? deviceName}) {
    return SessionRequest(deviceName: (deviceName != null ? deviceName.value : this.deviceName));
  }
}

@JsonSerializable(explicitToJson: true)
class SetupStatus {
  const SetupStatus({required this.needsSetup});

  factory SetupStatus.fromJson(Map<String, dynamic> json) => _$SetupStatusFromJson(json);

  static const toJsonFactory = _$SetupStatusToJson;
  Map<String, dynamic> toJson() => _$SetupStatusToJson(this);

  @JsonKey(name: 'needsSetup', includeIfNull: false)
  final bool needsSetup;
  static const fromJsonFactory = _$SetupStatusFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SetupStatus &&
            (identical(other.needsSetup, needsSetup) ||
                const DeepCollectionEquality().equals(other.needsSetup, needsSetup)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(needsSetup) ^ runtimeType.hashCode;
}

extension $SetupStatusExtension on SetupStatus {
  SetupStatus copyWith({bool? needsSetup}) {
    return SetupStatus(needsSetup: needsSetup ?? this.needsSetup);
  }

  SetupStatus copyWithWrapped({Wrapped<bool>? needsSetup}) {
    return SetupStatus(needsSetup: (needsSetup != null ? needsSetup.value : this.needsSetup));
  }
}

@JsonSerializable(explicitToJson: true)
class Share {
  const Share({
    required this.available,
    required this.canChange,
    required this.canRemove,
    required this.createdAt,
    this.expiresAt,
    required this.file,
    required this.id,
    required this.note,
    required this.owner,
    required this.permissions,
    required this.recipient,
  });

  factory Share.fromJson(Map<String, dynamic> json) => _$ShareFromJson(json);

  static const toJsonFactory = _$ShareToJson;
  Map<String, dynamic> toJson() => _$ShareToJson(this);

  @JsonKey(name: 'available', includeIfNull: false)
  final bool available;
  @JsonKey(name: 'canChange', includeIfNull: false)
  final bool canChange;
  @JsonKey(name: 'canRemove', includeIfNull: false)
  final bool canRemove;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'file', includeIfNull: false)
  final FileSummary file;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'note', includeIfNull: false)
  final String note;
  @JsonKey(name: 'owner', includeIfNull: false)
  final UserSummary owner;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final SharePermissions permissions;
  @JsonKey(name: 'recipient', includeIfNull: false)
  final Recipient recipient;
  static const fromJsonFactory = _$ShareFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Share &&
            (identical(other.available, available) ||
                const DeepCollectionEquality().equals(other.available, available)) &&
            (identical(other.canChange, canChange) ||
                const DeepCollectionEquality().equals(other.canChange, canChange)) &&
            (identical(other.canRemove, canRemove) ||
                const DeepCollectionEquality().equals(other.canRemove, canRemove)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.file, file) || const DeepCollectionEquality().equals(other.file, file)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.note, note) || const DeepCollectionEquality().equals(other.note, note)) &&
            (identical(other.owner, owner) || const DeepCollectionEquality().equals(other.owner, owner)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.recipient, recipient) ||
                const DeepCollectionEquality().equals(other.recipient, recipient)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(available) ^
      const DeepCollectionEquality().hash(canChange) ^
      const DeepCollectionEquality().hash(canRemove) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(file) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(note) ^
      const DeepCollectionEquality().hash(owner) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(recipient) ^
      runtimeType.hashCode;
}

extension $ShareExtension on Share {
  Share copyWith({
    bool? available,
    bool? canChange,
    bool? canRemove,
    DateTime? createdAt,
    DateTime? expiresAt,
    FileSummary? file,
    int? id,
    String? note,
    UserSummary? owner,
    SharePermissions? permissions,
    Recipient? recipient,
  }) {
    return Share(
      available: available ?? this.available,
      canChange: canChange ?? this.canChange,
      canRemove: canRemove ?? this.canRemove,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      file: file ?? this.file,
      id: id ?? this.id,
      note: note ?? this.note,
      owner: owner ?? this.owner,
      permissions: permissions ?? this.permissions,
      recipient: recipient ?? this.recipient,
    );
  }

  Share copyWithWrapped({
    Wrapped<bool>? available,
    Wrapped<bool>? canChange,
    Wrapped<bool>? canRemove,
    Wrapped<DateTime>? createdAt,
    Wrapped<DateTime?>? expiresAt,
    Wrapped<FileSummary>? file,
    Wrapped<int>? id,
    Wrapped<String>? note,
    Wrapped<UserSummary>? owner,
    Wrapped<SharePermissions>? permissions,
    Wrapped<Recipient>? recipient,
  }) {
    return Share(
      available: (available != null ? available.value : this.available),
      canChange: (canChange != null ? canChange.value : this.canChange),
      canRemove: (canRemove != null ? canRemove.value : this.canRemove),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      file: (file != null ? file.value : this.file),
      id: (id != null ? id.value : this.id),
      note: (note != null ? note.value : this.note),
      owner: (owner != null ? owner.value : this.owner),
      permissions: (permissions != null ? permissions.value : this.permissions),
      recipient: (recipient != null ? recipient.value : this.recipient),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShareChanges {
  const ShareChanges({this.expiresAt, this.note, this.permissions, this.removeExpiry});

  factory ShareChanges.fromJson(Map<String, dynamic> json) => _$ShareChangesFromJson(json);

  static const toJsonFactory = _$ShareChangesToJson;
  Map<String, dynamic> toJson() => _$ShareChangesToJson(this);

  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'note', includeIfNull: false)
  final String? note;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final SharePermissions? permissions;
  @JsonKey(name: 'removeExpiry', includeIfNull: false)
  final bool? removeExpiry;
  static const fromJsonFactory = _$ShareChangesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShareChanges &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.note, note) || const DeepCollectionEquality().equals(other.note, note)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)) &&
            (identical(other.removeExpiry, removeExpiry) ||
                const DeepCollectionEquality().equals(other.removeExpiry, removeExpiry)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(note) ^
      const DeepCollectionEquality().hash(permissions) ^
      const DeepCollectionEquality().hash(removeExpiry) ^
      runtimeType.hashCode;
}

extension $ShareChangesExtension on ShareChanges {
  ShareChanges copyWith({DateTime? expiresAt, String? note, SharePermissions? permissions, bool? removeExpiry}) {
    return ShareChanges(
      expiresAt: expiresAt ?? this.expiresAt,
      note: note ?? this.note,
      permissions: permissions ?? this.permissions,
      removeExpiry: removeExpiry ?? this.removeExpiry,
    );
  }

  ShareChanges copyWithWrapped({
    Wrapped<DateTime?>? expiresAt,
    Wrapped<String?>? note,
    Wrapped<SharePermissions?>? permissions,
    Wrapped<bool?>? removeExpiry,
  }) {
    return ShareChanges(
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      note: (note != null ? note.value : this.note),
      permissions: (permissions != null ? permissions.value : this.permissions),
      removeExpiry: (removeExpiry != null ? removeExpiry.value : this.removeExpiry),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShareDisplaySettings {
  const ShareDisplaySettings({required this.showInFiles});

  factory ShareDisplaySettings.fromJson(Map<String, dynamic> json) => _$ShareDisplaySettingsFromJson(json);

  static const toJsonFactory = _$ShareDisplaySettingsToJson;
  Map<String, dynamic> toJson() => _$ShareDisplaySettingsToJson(this);

  @JsonKey(name: 'showInFiles', includeIfNull: false)
  final bool showInFiles;
  static const fromJsonFactory = _$ShareDisplaySettingsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShareDisplaySettings &&
            (identical(other.showInFiles, showInFiles) ||
                const DeepCollectionEquality().equals(other.showInFiles, showInFiles)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(showInFiles) ^ runtimeType.hashCode;
}

extension $ShareDisplaySettingsExtension on ShareDisplaySettings {
  ShareDisplaySettings copyWith({bool? showInFiles}) {
    return ShareDisplaySettings(showInFiles: showInFiles ?? this.showInFiles);
  }

  ShareDisplaySettings copyWithWrapped({Wrapped<bool>? showInFiles}) {
    return ShareDisplaySettings(showInFiles: (showInFiles != null ? showInFiles.value : this.showInFiles));
  }
}

@JsonSerializable(explicitToJson: true)
class ShareLink {
  const ShareLink({
    required this.available,
    required this.code,
    required this.createdAt,
    this.expiresAt,
    required this.file,
    required this.hasPassword,
    required this.id,
    required this.permissions,
  });

  factory ShareLink.fromJson(Map<String, dynamic> json) => _$ShareLinkFromJson(json);

  static const toJsonFactory = _$ShareLinkToJson;
  Map<String, dynamic> toJson() => _$ShareLinkToJson(this);

  @JsonKey(name: 'available', includeIfNull: false)
  final bool available;
  @JsonKey(name: 'code', includeIfNull: false)
  final String code;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'file', includeIfNull: false)
  final FileSummary file;
  @JsonKey(name: 'hasPassword', includeIfNull: false)
  final bool hasPassword;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'permissions', includeIfNull: false)
  final LinkPermissions permissions;
  static const fromJsonFactory = _$ShareLinkFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShareLink &&
            (identical(other.available, available) ||
                const DeepCollectionEquality().equals(other.available, available)) &&
            (identical(other.code, code) || const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.file, file) || const DeepCollectionEquality().equals(other.file, file)) &&
            (identical(other.hasPassword, hasPassword) ||
                const DeepCollectionEquality().equals(other.hasPassword, hasPassword)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.permissions, permissions) ||
                const DeepCollectionEquality().equals(other.permissions, permissions)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(available) ^
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(file) ^
      const DeepCollectionEquality().hash(hasPassword) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(permissions) ^
      runtimeType.hashCode;
}

extension $ShareLinkExtension on ShareLink {
  ShareLink copyWith({
    bool? available,
    String? code,
    DateTime? createdAt,
    DateTime? expiresAt,
    FileSummary? file,
    bool? hasPassword,
    int? id,
    LinkPermissions? permissions,
  }) {
    return ShareLink(
      available: available ?? this.available,
      code: code ?? this.code,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      file: file ?? this.file,
      hasPassword: hasPassword ?? this.hasPassword,
      id: id ?? this.id,
      permissions: permissions ?? this.permissions,
    );
  }

  ShareLink copyWithWrapped({
    Wrapped<bool>? available,
    Wrapped<String>? code,
    Wrapped<DateTime>? createdAt,
    Wrapped<DateTime?>? expiresAt,
    Wrapped<FileSummary>? file,
    Wrapped<bool>? hasPassword,
    Wrapped<int>? id,
    Wrapped<LinkPermissions>? permissions,
  }) {
    return ShareLink(
      available: (available != null ? available.value : this.available),
      code: (code != null ? code.value : this.code),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      file: (file != null ? file.value : this.file),
      hasPassword: (hasPassword != null ? hasPassword.value : this.hasPassword),
      id: (id != null ? id.value : this.id),
      permissions: (permissions != null ? permissions.value : this.permissions),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShareNotice {
  const ShareNotice({
    this.group,
    required this.isDir,
    required this.name,
    this.note,
    required this.owner,
    required this.ownerName,
    this.server,
    required this.shareId,
  });

  factory ShareNotice.fromJson(Map<String, dynamic> json) => _$ShareNoticeFromJson(json);

  static const toJsonFactory = _$ShareNoticeToJson;
  Map<String, dynamic> toJson() => _$ShareNoticeToJson(this);

  @JsonKey(name: 'group', includeIfNull: false)
  final String? group;
  @JsonKey(name: 'isDir', includeIfNull: false)
  final bool isDir;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'note', includeIfNull: false)
  final String? note;
  @JsonKey(name: 'owner', includeIfNull: false)
  final String owner;
  @JsonKey(name: 'ownerName', includeIfNull: false)
  final String ownerName;
  @JsonKey(name: 'server', includeIfNull: false)
  final String? server;
  @JsonKey(name: 'shareId', includeIfNull: false)
  final int shareId;
  static const fromJsonFactory = _$ShareNoticeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShareNotice &&
            (identical(other.group, group) || const DeepCollectionEquality().equals(other.group, group)) &&
            (identical(other.isDir, isDir) || const DeepCollectionEquality().equals(other.isDir, isDir)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.note, note) || const DeepCollectionEquality().equals(other.note, note)) &&
            (identical(other.owner, owner) || const DeepCollectionEquality().equals(other.owner, owner)) &&
            (identical(other.ownerName, ownerName) ||
                const DeepCollectionEquality().equals(other.ownerName, ownerName)) &&
            (identical(other.server, server) || const DeepCollectionEquality().equals(other.server, server)) &&
            (identical(other.shareId, shareId) || const DeepCollectionEquality().equals(other.shareId, shareId)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(group) ^
      const DeepCollectionEquality().hash(isDir) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(note) ^
      const DeepCollectionEquality().hash(owner) ^
      const DeepCollectionEquality().hash(ownerName) ^
      const DeepCollectionEquality().hash(server) ^
      const DeepCollectionEquality().hash(shareId) ^
      runtimeType.hashCode;
}

extension $ShareNoticeExtension on ShareNotice {
  ShareNotice copyWith({
    String? group,
    bool? isDir,
    String? name,
    String? note,
    String? owner,
    String? ownerName,
    String? server,
    int? shareId,
  }) {
    return ShareNotice(
      group: group ?? this.group,
      isDir: isDir ?? this.isDir,
      name: name ?? this.name,
      note: note ?? this.note,
      owner: owner ?? this.owner,
      ownerName: ownerName ?? this.ownerName,
      server: server ?? this.server,
      shareId: shareId ?? this.shareId,
    );
  }

  ShareNotice copyWithWrapped({
    Wrapped<String?>? group,
    Wrapped<bool>? isDir,
    Wrapped<String>? name,
    Wrapped<String?>? note,
    Wrapped<String>? owner,
    Wrapped<String>? ownerName,
    Wrapped<String?>? server,
    Wrapped<int>? shareId,
  }) {
    return ShareNotice(
      group: (group != null ? group.value : this.group),
      isDir: (isDir != null ? isDir.value : this.isDir),
      name: (name != null ? name.value : this.name),
      note: (note != null ? note.value : this.note),
      owner: (owner != null ? owner.value : this.owner),
      ownerName: (ownerName != null ? ownerName.value : this.ownerName),
      server: (server != null ? server.value : this.server),
      shareId: (shareId != null ? shareId.value : this.shareId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SharePermissions {
  const SharePermissions({this.create, this.delete, this.edit});

  factory SharePermissions.fromJson(Map<String, dynamic> json) => _$SharePermissionsFromJson(json);

  static const toJsonFactory = _$SharePermissionsToJson;
  Map<String, dynamic> toJson() => _$SharePermissionsToJson(this);

  @JsonKey(name: 'create', includeIfNull: false)
  final bool? create;
  @JsonKey(name: 'delete', includeIfNull: false)
  final bool? delete;
  @JsonKey(name: 'edit', includeIfNull: false)
  final bool? edit;
  static const fromJsonFactory = _$SharePermissionsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SharePermissions &&
            (identical(other.create, create) || const DeepCollectionEquality().equals(other.create, create)) &&
            (identical(other.delete, delete) || const DeepCollectionEquality().equals(other.delete, delete)) &&
            (identical(other.edit, edit) || const DeepCollectionEquality().equals(other.edit, edit)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(create) ^
      const DeepCollectionEquality().hash(delete) ^
      const DeepCollectionEquality().hash(edit) ^
      runtimeType.hashCode;
}

extension $SharePermissionsExtension on SharePermissions {
  SharePermissions copyWith({bool? create, bool? delete, bool? edit}) {
    return SharePermissions(create: create ?? this.create, delete: delete ?? this.delete, edit: edit ?? this.edit);
  }

  SharePermissions copyWithWrapped({Wrapped<bool?>? create, Wrapped<bool?>? delete, Wrapped<bool?>? edit}) {
    return SharePermissions(
      create: (create != null ? create.value : this.create),
      delete: (delete != null ? delete.value : this.delete),
      edit: (edit != null ? edit.value : this.edit),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SsoTokenRequest {
  const SsoTokenRequest({required this.code, required this.codeVerifier, this.deviceName});

  factory SsoTokenRequest.fromJson(Map<String, dynamic> json) => _$SsoTokenRequestFromJson(json);

  static const toJsonFactory = _$SsoTokenRequestToJson;
  Map<String, dynamic> toJson() => _$SsoTokenRequestToJson(this);

  @JsonKey(name: 'code', includeIfNull: false)
  final String code;
  @JsonKey(name: 'codeVerifier', includeIfNull: false)
  final String codeVerifier;
  @JsonKey(name: 'deviceName', includeIfNull: false)
  final String? deviceName;
  static const fromJsonFactory = _$SsoTokenRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SsoTokenRequest &&
            (identical(other.code, code) || const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.codeVerifier, codeVerifier) ||
                const DeepCollectionEquality().equals(other.codeVerifier, codeVerifier)) &&
            (identical(other.deviceName, deviceName) ||
                const DeepCollectionEquality().equals(other.deviceName, deviceName)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(codeVerifier) ^
      const DeepCollectionEquality().hash(deviceName) ^
      runtimeType.hashCode;
}

extension $SsoTokenRequestExtension on SsoTokenRequest {
  SsoTokenRequest copyWith({String? code, String? codeVerifier, String? deviceName}) {
    return SsoTokenRequest(
      code: code ?? this.code,
      codeVerifier: codeVerifier ?? this.codeVerifier,
      deviceName: deviceName ?? this.deviceName,
    );
  }

  SsoTokenRequest copyWithWrapped({
    Wrapped<String>? code,
    Wrapped<String>? codeVerifier,
    Wrapped<String?>? deviceName,
  }) {
    return SsoTokenRequest(
      code: (code != null ? code.value : this.code),
      codeVerifier: (codeVerifier != null ? codeVerifier.value : this.codeVerifier),
      deviceName: (deviceName != null ? deviceName.value : this.deviceName),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class StreamTicket {
  const StreamTicket({required this.expiresAt, required this.ticket});

  factory StreamTicket.fromJson(Map<String, dynamic> json) => _$StreamTicketFromJson(json);

  static const toJsonFactory = _$StreamTicketToJson;
  Map<String, dynamic> toJson() => _$StreamTicketToJson(this);

  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime expiresAt;
  @JsonKey(name: 'ticket', includeIfNull: false)
  final String ticket;
  static const fromJsonFactory = _$StreamTicketFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is StreamTicket &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.ticket, ticket) || const DeepCollectionEquality().equals(other.ticket, ticket)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(ticket) ^
      runtimeType.hashCode;
}

extension $StreamTicketExtension on StreamTicket {
  StreamTicket copyWith({DateTime? expiresAt, String? ticket}) {
    return StreamTicket(expiresAt: expiresAt ?? this.expiresAt, ticket: ticket ?? this.ticket);
  }

  StreamTicket copyWithWrapped({Wrapped<DateTime>? expiresAt, Wrapped<String>? ticket}) {
    return StreamTicket(
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      ticket: (ticket != null ? ticket.value : this.ticket),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Suggestion {
  const Suggestion({required this.count, required this.insert, required this.kind, required this.value});

  factory Suggestion.fromJson(Map<String, dynamic> json) => _$SuggestionFromJson(json);

  static const toJsonFactory = _$SuggestionToJson;
  Map<String, dynamic> toJson() => _$SuggestionToJson(this);

  @JsonKey(name: 'count', includeIfNull: false)
  final int count;
  @JsonKey(name: 'insert', includeIfNull: false)
  final String insert;
  @JsonKey(name: 'kind', includeIfNull: false, toJson: suggestionKindToJson, fromJson: suggestionKindFromJson)
  final enums.SuggestionKind kind;
  @JsonKey(name: 'value', includeIfNull: false)
  final String value;
  static const fromJsonFactory = _$SuggestionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Suggestion &&
            (identical(other.count, count) || const DeepCollectionEquality().equals(other.count, count)) &&
            (identical(other.insert, insert) || const DeepCollectionEquality().equals(other.insert, insert)) &&
            (identical(other.kind, kind) || const DeepCollectionEquality().equals(other.kind, kind)) &&
            (identical(other.value, value) || const DeepCollectionEquality().equals(other.value, value)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(count) ^
      const DeepCollectionEquality().hash(insert) ^
      const DeepCollectionEquality().hash(kind) ^
      const DeepCollectionEquality().hash(value) ^
      runtimeType.hashCode;
}

extension $SuggestionExtension on Suggestion {
  Suggestion copyWith({int? count, String? insert, enums.SuggestionKind? kind, String? value}) {
    return Suggestion(
      count: count ?? this.count,
      insert: insert ?? this.insert,
      kind: kind ?? this.kind,
      value: value ?? this.value,
    );
  }

  Suggestion copyWithWrapped({
    Wrapped<int>? count,
    Wrapped<String>? insert,
    Wrapped<enums.SuggestionKind>? kind,
    Wrapped<String>? value,
  }) {
    return Suggestion(
      count: (count != null ? count.value : this.count),
      insert: (insert != null ? insert.value : this.insert),
      kind: (kind != null ? kind.value : this.kind),
      value: (value != null ? value.value : this.value),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Suggestions {
  const Suggestions({required this.end, required this.start, this.suggestions});

  factory Suggestions.fromJson(Map<String, dynamic> json) => _$SuggestionsFromJson(json);

  static const toJsonFactory = _$SuggestionsToJson;
  Map<String, dynamic> toJson() => _$SuggestionsToJson(this);

  @JsonKey(name: 'end', includeIfNull: false)
  final int end;
  @JsonKey(name: 'start', includeIfNull: false)
  final int start;
  @JsonKey(name: 'suggestions', includeIfNull: false, defaultValue: <Suggestion>[])
  final List<Suggestion>? suggestions;
  static const fromJsonFactory = _$SuggestionsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Suggestions &&
            (identical(other.end, end) || const DeepCollectionEquality().equals(other.end, end)) &&
            (identical(other.start, start) || const DeepCollectionEquality().equals(other.start, start)) &&
            (identical(other.suggestions, suggestions) ||
                const DeepCollectionEquality().equals(other.suggestions, suggestions)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(end) ^
      const DeepCollectionEquality().hash(start) ^
      const DeepCollectionEquality().hash(suggestions) ^
      runtimeType.hashCode;
}

extension $SuggestionsExtension on Suggestions {
  Suggestions copyWith({int? end, int? start, List<Suggestion>? suggestions}) {
    return Suggestions(end: end ?? this.end, start: start ?? this.start, suggestions: suggestions ?? this.suggestions);
  }

  Suggestions copyWithWrapped({Wrapped<int>? end, Wrapped<int>? start, Wrapped<List<Suggestion>?>? suggestions}) {
    return Suggestions(
      end: (end != null ? end.value : this.end),
      start: (start != null ? start.value : this.start),
      suggestions: (suggestions != null ? suggestions.value : this.suggestions),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TagAssignment {
  const TagAssignment({this.names, this.paths});

  factory TagAssignment.fromJson(Map<String, dynamic> json) => _$TagAssignmentFromJson(json);

  static const toJsonFactory = _$TagAssignmentToJson;
  Map<String, dynamic> toJson() => _$TagAssignmentToJson(this);

  @JsonKey(name: 'names', includeIfNull: false, defaultValue: <String>[])
  final List<String>? names;
  @JsonKey(name: 'paths', includeIfNull: false, defaultValue: <String>[])
  final List<String>? paths;
  static const fromJsonFactory = _$TagAssignmentFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TagAssignment &&
            (identical(other.names, names) || const DeepCollectionEquality().equals(other.names, names)) &&
            (identical(other.paths, paths) || const DeepCollectionEquality().equals(other.paths, paths)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(names) ^ const DeepCollectionEquality().hash(paths) ^ runtimeType.hashCode;
}

extension $TagAssignmentExtension on TagAssignment {
  TagAssignment copyWith({List<String>? names, List<String>? paths}) {
    return TagAssignment(names: names ?? this.names, paths: paths ?? this.paths);
  }

  TagAssignment copyWithWrapped({Wrapped<List<String>?>? names, Wrapped<List<String>?>? paths}) {
    return TagAssignment(
      names: (names != null ? names.value : this.names),
      paths: (paths != null ? paths.value : this.paths),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TagAssignmentResponse {
  const TagAssignmentResponse({this.results});

  factory TagAssignmentResponse.fromJson(Map<String, dynamic> json) => _$TagAssignmentResponseFromJson(json);

  static const toJsonFactory = _$TagAssignmentResponseToJson;
  Map<String, dynamic> toJson() => _$TagAssignmentResponseToJson(this);

  @JsonKey(name: 'results', includeIfNull: false, defaultValue: <TagAssignmentResult>[])
  final List<TagAssignmentResult>? results;
  static const fromJsonFactory = _$TagAssignmentResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TagAssignmentResponse &&
            (identical(other.results, results) || const DeepCollectionEquality().equals(other.results, results)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(results) ^ runtimeType.hashCode;
}

extension $TagAssignmentResponseExtension on TagAssignmentResponse {
  TagAssignmentResponse copyWith({List<TagAssignmentResult>? results}) {
    return TagAssignmentResponse(results: results ?? this.results);
  }

  TagAssignmentResponse copyWithWrapped({Wrapped<List<TagAssignmentResult>?>? results}) {
    return TagAssignmentResponse(results: (results != null ? results.value : this.results));
  }
}

@JsonSerializable(explicitToJson: true)
class TagAssignmentResult {
  const TagAssignmentResult({this.error, required this.path});

  factory TagAssignmentResult.fromJson(Map<String, dynamic> json) => _$TagAssignmentResultFromJson(json);

  static const toJsonFactory = _$TagAssignmentResultToJson;
  Map<String, dynamic> toJson() => _$TagAssignmentResultToJson(this);

  @JsonKey(name: 'error', includeIfNull: false)
  final String? error;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  static const fromJsonFactory = _$TagAssignmentResultFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TagAssignmentResult &&
            (identical(other.error, error) || const DeepCollectionEquality().equals(other.error, error)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(error) ^ const DeepCollectionEquality().hash(path) ^ runtimeType.hashCode;
}

extension $TagAssignmentResultExtension on TagAssignmentResult {
  TagAssignmentResult copyWith({String? error, String? path}) {
    return TagAssignmentResult(error: error ?? this.error, path: path ?? this.path);
  }

  TagAssignmentResult copyWithWrapped({Wrapped<String?>? error, Wrapped<String>? path}) {
    return TagAssignmentResult(
      error: (error != null ? error.value : this.error),
      path: (path != null ? path.value : this.path),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TagChange {
  const TagChange({this.color, this.name});

  factory TagChange.fromJson(Map<String, dynamic> json) => _$TagChangeFromJson(json);

  static const toJsonFactory = _$TagChangeToJson;
  Map<String, dynamic> toJson() => _$TagChangeToJson(this);

  @JsonKey(name: 'color', includeIfNull: false)
  final String? color;
  @JsonKey(name: 'name', includeIfNull: false)
  final String? name;
  static const fromJsonFactory = _$TagChangeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TagChange &&
            (identical(other.color, color) || const DeepCollectionEquality().equals(other.color, color)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(color) ^ const DeepCollectionEquality().hash(name) ^ runtimeType.hashCode;
}

extension $TagChangeExtension on TagChange {
  TagChange copyWith({String? color, String? name}) {
    return TagChange(color: color ?? this.color, name: name ?? this.name);
  }

  TagChange copyWithWrapped({Wrapped<String?>? color, Wrapped<String?>? name}) {
    return TagChange(color: (color != null ? color.value : this.color), name: (name != null ? name.value : this.name));
  }
}

@JsonSerializable(explicitToJson: true)
class TagRequest {
  const TagRequest({this.color, required this.name});

  factory TagRequest.fromJson(Map<String, dynamic> json) => _$TagRequestFromJson(json);

  static const toJsonFactory = _$TagRequestToJson;
  Map<String, dynamic> toJson() => _$TagRequestToJson(this);

  @JsonKey(name: 'color', includeIfNull: false)
  final String? color;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  static const fromJsonFactory = _$TagRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TagRequest &&
            (identical(other.color, color) || const DeepCollectionEquality().equals(other.color, color)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(color) ^ const DeepCollectionEquality().hash(name) ^ runtimeType.hashCode;
}

extension $TagRequestExtension on TagRequest {
  TagRequest copyWith({String? color, String? name}) {
    return TagRequest(color: color ?? this.color, name: name ?? this.name);
  }

  TagRequest copyWithWrapped({Wrapped<String?>? color, Wrapped<String>? name}) {
    return TagRequest(color: (color != null ? color.value : this.color), name: (name != null ? name.value : this.name));
  }
}

@JsonSerializable(explicitToJson: true)
class TestEmailRequest {
  const TestEmailRequest({this.to});

  factory TestEmailRequest.fromJson(Map<String, dynamic> json) => _$TestEmailRequestFromJson(json);

  static const toJsonFactory = _$TestEmailRequestToJson;
  Map<String, dynamic> toJson() => _$TestEmailRequestToJson(this);

  @JsonKey(name: 'to', includeIfNull: false)
  final String? to;
  static const fromJsonFactory = _$TestEmailRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TestEmailRequest && (identical(other.to, to) || const DeepCollectionEquality().equals(other.to, to)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(to) ^ runtimeType.hashCode;
}

extension $TestEmailRequestExtension on TestEmailRequest {
  TestEmailRequest copyWith({String? to}) {
    return TestEmailRequest(to: to ?? this.to);
  }

  TestEmailRequest copyWithWrapped({Wrapped<String?>? to}) {
    return TestEmailRequest(to: (to != null ? to.value : this.to));
  }
}

@JsonSerializable(explicitToJson: true)
class TextSpan {
  const TextSpan({required this.end, required this.start});

  factory TextSpan.fromJson(Map<String, dynamic> json) => _$TextSpanFromJson(json);

  static const toJsonFactory = _$TextSpanToJson;
  Map<String, dynamic> toJson() => _$TextSpanToJson(this);

  @JsonKey(name: 'end', includeIfNull: false)
  final int end;
  @JsonKey(name: 'start', includeIfNull: false)
  final int start;
  static const fromJsonFactory = _$TextSpanFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TextSpan &&
            (identical(other.end, end) || const DeepCollectionEquality().equals(other.end, end)) &&
            (identical(other.start, start) || const DeepCollectionEquality().equals(other.start, start)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(end) ^ const DeepCollectionEquality().hash(start) ^ runtimeType.hashCode;
}

extension $TextSpanExtension on TextSpan {
  TextSpan copyWith({int? end, int? start}) {
    return TextSpan(end: end ?? this.end, start: start ?? this.start);
  }

  TextSpan copyWithWrapped({Wrapped<int>? end, Wrapped<int>? start}) {
    return TextSpan(end: (end != null ? end.value : this.end), start: (start != null ? start.value : this.start));
  }
}

@JsonSerializable(explicitToJson: true)
class TokenPair {
  const TokenPair({required this.accessToken, required this.expiresIn, required this.refreshToken, required this.user});

  factory TokenPair.fromJson(Map<String, dynamic> json) => _$TokenPairFromJson(json);

  static const toJsonFactory = _$TokenPairToJson;
  Map<String, dynamic> toJson() => _$TokenPairToJson(this);

  @JsonKey(name: 'accessToken', includeIfNull: false)
  final String accessToken;
  @JsonKey(name: 'expiresIn', includeIfNull: false)
  final int expiresIn;
  @JsonKey(name: 'refreshToken', includeIfNull: false)
  final String refreshToken;
  @JsonKey(name: 'user', includeIfNull: false)
  final User user;
  static const fromJsonFactory = _$TokenPairFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TokenPair &&
            (identical(other.accessToken, accessToken) ||
                const DeepCollectionEquality().equals(other.accessToken, accessToken)) &&
            (identical(other.expiresIn, expiresIn) ||
                const DeepCollectionEquality().equals(other.expiresIn, expiresIn)) &&
            (identical(other.refreshToken, refreshToken) ||
                const DeepCollectionEquality().equals(other.refreshToken, refreshToken)) &&
            (identical(other.user, user) || const DeepCollectionEquality().equals(other.user, user)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accessToken) ^
      const DeepCollectionEquality().hash(expiresIn) ^
      const DeepCollectionEquality().hash(refreshToken) ^
      const DeepCollectionEquality().hash(user) ^
      runtimeType.hashCode;
}

extension $TokenPairExtension on TokenPair {
  TokenPair copyWith({String? accessToken, int? expiresIn, String? refreshToken, User? user}) {
    return TokenPair(
      accessToken: accessToken ?? this.accessToken,
      expiresIn: expiresIn ?? this.expiresIn,
      refreshToken: refreshToken ?? this.refreshToken,
      user: user ?? this.user,
    );
  }

  TokenPair copyWithWrapped({
    Wrapped<String>? accessToken,
    Wrapped<int>? expiresIn,
    Wrapped<String>? refreshToken,
    Wrapped<User>? user,
  }) {
    return TokenPair(
      accessToken: (accessToken != null ? accessToken.value : this.accessToken),
      expiresIn: (expiresIn != null ? expiresIn.value : this.expiresIn),
      refreshToken: (refreshToken != null ? refreshToken.value : this.refreshToken),
      user: (user != null ? user.value : this.user),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TrashItem {
  const TrashItem({
    required this.deletedAt,
    this.expiresAt,
    required this.hash,
    required this.id,
    required this.isDir,
    required this.mime,
    required this.name,
    required this.originalPath,
    this.previewId,
    required this.previewState,
    required this.size,
  });

  factory TrashItem.fromJson(Map<String, dynamic> json) => _$TrashItemFromJson(json);

  static const toJsonFactory = _$TrashItemToJson;
  Map<String, dynamic> toJson() => _$TrashItemToJson(this);

  @JsonKey(name: 'deletedAt', includeIfNull: false)
  final DateTime deletedAt;
  @JsonKey(name: 'expiresAt', includeIfNull: false)
  final DateTime? expiresAt;
  @JsonKey(name: 'hash', includeIfNull: false)
  final String hash;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'isDir', includeIfNull: false)
  final bool isDir;
  @JsonKey(name: 'mime', includeIfNull: false)
  final String mime;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  @JsonKey(name: 'originalPath', includeIfNull: false)
  final String originalPath;
  @JsonKey(name: 'previewId', includeIfNull: false)
  final String? previewId;
  @JsonKey(
    name: 'previewState',
    includeIfNull: false,
    toJson: trashItemPreviewStateToJson,
    fromJson: trashItemPreviewStateFromJson,
  )
  final enums.TrashItemPreviewState previewState;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  static const fromJsonFactory = _$TrashItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrashItem &&
            (identical(other.deletedAt, deletedAt) ||
                const DeepCollectionEquality().equals(other.deletedAt, deletedAt)) &&
            (identical(other.expiresAt, expiresAt) ||
                const DeepCollectionEquality().equals(other.expiresAt, expiresAt)) &&
            (identical(other.hash, hash) || const DeepCollectionEquality().equals(other.hash, hash)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.isDir, isDir) || const DeepCollectionEquality().equals(other.isDir, isDir)) &&
            (identical(other.mime, mime) || const DeepCollectionEquality().equals(other.mime, mime)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.originalPath, originalPath) ||
                const DeepCollectionEquality().equals(other.originalPath, originalPath)) &&
            (identical(other.previewId, previewId) ||
                const DeepCollectionEquality().equals(other.previewId, previewId)) &&
            (identical(other.previewState, previewState) ||
                const DeepCollectionEquality().equals(other.previewState, previewState)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(deletedAt) ^
      const DeepCollectionEquality().hash(expiresAt) ^
      const DeepCollectionEquality().hash(hash) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(isDir) ^
      const DeepCollectionEquality().hash(mime) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(originalPath) ^
      const DeepCollectionEquality().hash(previewId) ^
      const DeepCollectionEquality().hash(previewState) ^
      const DeepCollectionEquality().hash(size) ^
      runtimeType.hashCode;
}

extension $TrashItemExtension on TrashItem {
  TrashItem copyWith({
    DateTime? deletedAt,
    DateTime? expiresAt,
    String? hash,
    int? id,
    bool? isDir,
    String? mime,
    String? name,
    String? originalPath,
    String? previewId,
    enums.TrashItemPreviewState? previewState,
    int? size,
  }) {
    return TrashItem(
      deletedAt: deletedAt ?? this.deletedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      hash: hash ?? this.hash,
      id: id ?? this.id,
      isDir: isDir ?? this.isDir,
      mime: mime ?? this.mime,
      name: name ?? this.name,
      originalPath: originalPath ?? this.originalPath,
      previewId: previewId ?? this.previewId,
      previewState: previewState ?? this.previewState,
      size: size ?? this.size,
    );
  }

  TrashItem copyWithWrapped({
    Wrapped<DateTime>? deletedAt,
    Wrapped<DateTime?>? expiresAt,
    Wrapped<String>? hash,
    Wrapped<int>? id,
    Wrapped<bool>? isDir,
    Wrapped<String>? mime,
    Wrapped<String>? name,
    Wrapped<String>? originalPath,
    Wrapped<String?>? previewId,
    Wrapped<enums.TrashItemPreviewState>? previewState,
    Wrapped<int>? size,
  }) {
    return TrashItem(
      deletedAt: (deletedAt != null ? deletedAt.value : this.deletedAt),
      expiresAt: (expiresAt != null ? expiresAt.value : this.expiresAt),
      hash: (hash != null ? hash.value : this.hash),
      id: (id != null ? id.value : this.id),
      isDir: (isDir != null ? isDir.value : this.isDir),
      mime: (mime != null ? mime.value : this.mime),
      name: (name != null ? name.value : this.name),
      originalPath: (originalPath != null ? originalPath.value : this.originalPath),
      previewId: (previewId != null ? previewId.value : this.previewId),
      previewState: (previewState != null ? previewState.value : this.previewState),
      size: (size != null ? size.value : this.size),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TrashListing {
  const TrashListing({this.items, required this.retention, required this.totalBytes});

  factory TrashListing.fromJson(Map<String, dynamic> json) => _$TrashListingFromJson(json);

  static const toJsonFactory = _$TrashListingToJson;
  Map<String, dynamic> toJson() => _$TrashListingToJson(this);

  @JsonKey(name: 'items', includeIfNull: false, defaultValue: <TrashItem>[])
  final List<TrashItem>? items;
  @JsonKey(name: 'retention', includeIfNull: false)
  final TrashRetention retention;
  @JsonKey(name: 'totalBytes', includeIfNull: false)
  final int totalBytes;
  static const fromJsonFactory = _$TrashListingFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrashListing &&
            (identical(other.items, items) || const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.retention, retention) ||
                const DeepCollectionEquality().equals(other.retention, retention)) &&
            (identical(other.totalBytes, totalBytes) ||
                const DeepCollectionEquality().equals(other.totalBytes, totalBytes)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(retention) ^
      const DeepCollectionEquality().hash(totalBytes) ^
      runtimeType.hashCode;
}

extension $TrashListingExtension on TrashListing {
  TrashListing copyWith({List<TrashItem>? items, TrashRetention? retention, int? totalBytes}) {
    return TrashListing(
      items: items ?? this.items,
      retention: retention ?? this.retention,
      totalBytes: totalBytes ?? this.totalBytes,
    );
  }

  TrashListing copyWithWrapped({
    Wrapped<List<TrashItem>?>? items,
    Wrapped<TrashRetention>? retention,
    Wrapped<int>? totalBytes,
  }) {
    return TrashListing(
      items: (items != null ? items.value : this.items),
      retention: (retention != null ? retention.value : this.retention),
      totalBytes: (totalBytes != null ? totalBytes.value : this.totalBytes),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TrashPreferences {
  const TrashPreferences({this.days, this.enabled});

  factory TrashPreferences.fromJson(Map<String, dynamic> json) => _$TrashPreferencesFromJson(json);

  static const toJsonFactory = _$TrashPreferencesToJson;
  Map<String, dynamic> toJson() => _$TrashPreferencesToJson(this);

  @JsonKey(name: 'days', includeIfNull: false)
  final int? days;
  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool? enabled;
  static const fromJsonFactory = _$TrashPreferencesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrashPreferences &&
            (identical(other.days, days) || const DeepCollectionEquality().equals(other.days, days)) &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(days) ^ const DeepCollectionEquality().hash(enabled) ^ runtimeType.hashCode;
}

extension $TrashPreferencesExtension on TrashPreferences {
  TrashPreferences copyWith({int? days, bool? enabled}) {
    return TrashPreferences(days: days ?? this.days, enabled: enabled ?? this.enabled);
  }

  TrashPreferences copyWithWrapped({Wrapped<int?>? days, Wrapped<bool?>? enabled}) {
    return TrashPreferences(
      days: (days != null ? days.value : this.days),
      enabled: (enabled != null ? enabled.value : this.enabled),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TrashRetention {
  const TrashRetention({
    required this.days,
    required this.enabled,
    required this.serverDays,
    required this.serverEnabled,
    required this.source,
    required this.user,
  });

  factory TrashRetention.fromJson(Map<String, dynamic> json) => _$TrashRetentionFromJson(json);

  static const toJsonFactory = _$TrashRetentionToJson;
  Map<String, dynamic> toJson() => _$TrashRetentionToJson(this);

  @JsonKey(name: 'days', includeIfNull: false)
  final int days;
  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool enabled;
  @JsonKey(name: 'serverDays', includeIfNull: false)
  final int serverDays;
  @JsonKey(name: 'serverEnabled', includeIfNull: false)
  final bool serverEnabled;
  @JsonKey(
    name: 'source',
    includeIfNull: false,
    toJson: trashRetentionSourceToJson,
    fromJson: trashRetentionSourceFromJson,
  )
  final enums.TrashRetentionSource source;
  @JsonKey(name: 'user', includeIfNull: false)
  final TrashPreferences user;
  static const fromJsonFactory = _$TrashRetentionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrashRetention &&
            (identical(other.days, days) || const DeepCollectionEquality().equals(other.days, days)) &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)) &&
            (identical(other.serverDays, serverDays) ||
                const DeepCollectionEquality().equals(other.serverDays, serverDays)) &&
            (identical(other.serverEnabled, serverEnabled) ||
                const DeepCollectionEquality().equals(other.serverEnabled, serverEnabled)) &&
            (identical(other.source, source) || const DeepCollectionEquality().equals(other.source, source)) &&
            (identical(other.user, user) || const DeepCollectionEquality().equals(other.user, user)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(days) ^
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(serverDays) ^
      const DeepCollectionEquality().hash(serverEnabled) ^
      const DeepCollectionEquality().hash(source) ^
      const DeepCollectionEquality().hash(user) ^
      runtimeType.hashCode;
}

extension $TrashRetentionExtension on TrashRetention {
  TrashRetention copyWith({
    int? days,
    bool? enabled,
    int? serverDays,
    bool? serverEnabled,
    enums.TrashRetentionSource? source,
    TrashPreferences? user,
  }) {
    return TrashRetention(
      days: days ?? this.days,
      enabled: enabled ?? this.enabled,
      serverDays: serverDays ?? this.serverDays,
      serverEnabled: serverEnabled ?? this.serverEnabled,
      source: source ?? this.source,
      user: user ?? this.user,
    );
  }

  TrashRetention copyWithWrapped({
    Wrapped<int>? days,
    Wrapped<bool>? enabled,
    Wrapped<int>? serverDays,
    Wrapped<bool>? serverEnabled,
    Wrapped<enums.TrashRetentionSource>? source,
    Wrapped<TrashPreferences>? user,
  }) {
    return TrashRetention(
      days: (days != null ? days.value : this.days),
      enabled: (enabled != null ? enabled.value : this.enabled),
      serverDays: (serverDays != null ? serverDays.value : this.serverDays),
      serverEnabled: (serverEnabled != null ? serverEnabled.value : this.serverEnabled),
      source: (source != null ? source.value : this.source),
      user: (user != null ? user.value : this.user),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TrustedServerRequest {
  const TrustedServerRequest({this.allowPrivateNetwork, required this.remote, this.skipAddressCheck});

  factory TrustedServerRequest.fromJson(Map<String, dynamic> json) => _$TrustedServerRequestFromJson(json);

  static const toJsonFactory = _$TrustedServerRequestToJson;
  Map<String, dynamic> toJson() => _$TrustedServerRequestToJson(this);

  @JsonKey(name: 'allowPrivateNetwork', includeIfNull: false)
  final bool? allowPrivateNetwork;
  @JsonKey(name: 'remote', includeIfNull: false)
  final String remote;
  @JsonKey(name: 'skipAddressCheck', includeIfNull: false)
  final bool? skipAddressCheck;
  static const fromJsonFactory = _$TrustedServerRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrustedServerRequest &&
            (identical(other.allowPrivateNetwork, allowPrivateNetwork) ||
                const DeepCollectionEquality().equals(other.allowPrivateNetwork, allowPrivateNetwork)) &&
            (identical(other.remote, remote) || const DeepCollectionEquality().equals(other.remote, remote)) &&
            (identical(other.skipAddressCheck, skipAddressCheck) ||
                const DeepCollectionEquality().equals(other.skipAddressCheck, skipAddressCheck)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(allowPrivateNetwork) ^
      const DeepCollectionEquality().hash(remote) ^
      const DeepCollectionEquality().hash(skipAddressCheck) ^
      runtimeType.hashCode;
}

extension $TrustedServerRequestExtension on TrustedServerRequest {
  TrustedServerRequest copyWith({bool? allowPrivateNetwork, String? remote, bool? skipAddressCheck}) {
    return TrustedServerRequest(
      allowPrivateNetwork: allowPrivateNetwork ?? this.allowPrivateNetwork,
      remote: remote ?? this.remote,
      skipAddressCheck: skipAddressCheck ?? this.skipAddressCheck,
    );
  }

  TrustedServerRequest copyWithWrapped({
    Wrapped<bool?>? allowPrivateNetwork,
    Wrapped<String>? remote,
    Wrapped<bool?>? skipAddressCheck,
  }) {
    return TrustedServerRequest(
      allowPrivateNetwork: (allowPrivateNetwork != null ? allowPrivateNetwork.value : this.allowPrivateNetwork),
      remote: (remote != null ? remote.value : this.remote),
      skipAddressCheck: (skipAddressCheck != null ? skipAddressCheck.value : this.skipAddressCheck),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TwoFactorCodeRequest {
  const TwoFactorCodeRequest({required this.code});

  factory TwoFactorCodeRequest.fromJson(Map<String, dynamic> json) => _$TwoFactorCodeRequestFromJson(json);

  static const toJsonFactory = _$TwoFactorCodeRequestToJson;
  Map<String, dynamic> toJson() => _$TwoFactorCodeRequestToJson(this);

  @JsonKey(name: 'code', includeIfNull: false)
  final String code;
  static const fromJsonFactory = _$TwoFactorCodeRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TwoFactorCodeRequest &&
            (identical(other.code, code) || const DeepCollectionEquality().equals(other.code, code)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(code) ^ runtimeType.hashCode;
}

extension $TwoFactorCodeRequestExtension on TwoFactorCodeRequest {
  TwoFactorCodeRequest copyWith({String? code}) {
    return TwoFactorCodeRequest(code: code ?? this.code);
  }

  TwoFactorCodeRequest copyWithWrapped({Wrapped<String>? code}) {
    return TwoFactorCodeRequest(code: (code != null ? code.value : this.code));
  }
}

@JsonSerializable(explicitToJson: true)
class TwoFactorPasswordRequest {
  const TwoFactorPasswordRequest({this.password});

  factory TwoFactorPasswordRequest.fromJson(Map<String, dynamic> json) => _$TwoFactorPasswordRequestFromJson(json);

  static const toJsonFactory = _$TwoFactorPasswordRequestToJson;
  Map<String, dynamic> toJson() => _$TwoFactorPasswordRequestToJson(this);

  @JsonKey(name: 'password', includeIfNull: false)
  final String? password;
  static const fromJsonFactory = _$TwoFactorPasswordRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TwoFactorPasswordRequest &&
            (identical(other.password, password) || const DeepCollectionEquality().equals(other.password, password)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(password) ^ runtimeType.hashCode;
}

extension $TwoFactorPasswordRequestExtension on TwoFactorPasswordRequest {
  TwoFactorPasswordRequest copyWith({String? password}) {
    return TwoFactorPasswordRequest(password: password ?? this.password);
  }

  TwoFactorPasswordRequest copyWithWrapped({Wrapped<String?>? password}) {
    return TwoFactorPasswordRequest(password: (password != null ? password.value : this.password));
  }
}

@JsonSerializable(explicitToJson: true)
class TwoFactorSettings {
  const TwoFactorSettings({
    this.deadline,
    required this.enabled,
    required this.recoveryCodesRemaining,
    required this.required,
  });

  factory TwoFactorSettings.fromJson(Map<String, dynamic> json) => _$TwoFactorSettingsFromJson(json);

  static const toJsonFactory = _$TwoFactorSettingsToJson;
  Map<String, dynamic> toJson() => _$TwoFactorSettingsToJson(this);

  @JsonKey(name: 'deadline', includeIfNull: false)
  final DateTime? deadline;
  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool enabled;
  @JsonKey(name: 'recoveryCodesRemaining', includeIfNull: false)
  final int recoveryCodesRemaining;
  @JsonKey(name: 'required', includeIfNull: false)
  final bool required;
  static const fromJsonFactory = _$TwoFactorSettingsFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TwoFactorSettings &&
            (identical(other.deadline, deadline) || const DeepCollectionEquality().equals(other.deadline, deadline)) &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)) &&
            (identical(other.recoveryCodesRemaining, recoveryCodesRemaining) ||
                const DeepCollectionEquality().equals(other.recoveryCodesRemaining, recoveryCodesRemaining)) &&
            (identical(other.required, required) || const DeepCollectionEquality().equals(other.required, required)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(deadline) ^
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(recoveryCodesRemaining) ^
      const DeepCollectionEquality().hash(required) ^
      runtimeType.hashCode;
}

extension $TwoFactorSettingsExtension on TwoFactorSettings {
  TwoFactorSettings copyWith({DateTime? deadline, bool? enabled, int? recoveryCodesRemaining, bool? required}) {
    return TwoFactorSettings(
      deadline: deadline ?? this.deadline,
      enabled: enabled ?? this.enabled,
      recoveryCodesRemaining: recoveryCodesRemaining ?? this.recoveryCodesRemaining,
      required: required ?? this.required,
    );
  }

  TwoFactorSettings copyWithWrapped({
    Wrapped<DateTime?>? deadline,
    Wrapped<bool>? enabled,
    Wrapped<int>? recoveryCodesRemaining,
    Wrapped<bool>? required,
  }) {
    return TwoFactorSettings(
      deadline: (deadline != null ? deadline.value : this.deadline),
      enabled: (enabled != null ? enabled.value : this.enabled),
      recoveryCodesRemaining: (recoveryCodesRemaining != null
          ? recoveryCodesRemaining.value
          : this.recoveryCodesRemaining),
      required: (required != null ? required.value : this.required),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TwoFactorSetup {
  const TwoFactorSetup({required this.secret, required this.url});

  factory TwoFactorSetup.fromJson(Map<String, dynamic> json) => _$TwoFactorSetupFromJson(json);

  static const toJsonFactory = _$TwoFactorSetupToJson;
  Map<String, dynamic> toJson() => _$TwoFactorSetupToJson(this);

  @JsonKey(name: 'secret', includeIfNull: false)
  final String secret;
  @JsonKey(name: 'url', includeIfNull: false)
  final String url;
  static const fromJsonFactory = _$TwoFactorSetupFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TwoFactorSetup &&
            (identical(other.secret, secret) || const DeepCollectionEquality().equals(other.secret, secret)) &&
            (identical(other.url, url) || const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(secret) ^ const DeepCollectionEquality().hash(url) ^ runtimeType.hashCode;
}

extension $TwoFactorSetupExtension on TwoFactorSetup {
  TwoFactorSetup copyWith({String? secret, String? url}) {
    return TwoFactorSetup(secret: secret ?? this.secret, url: url ?? this.url);
  }

  TwoFactorSetup copyWithWrapped({Wrapped<String>? secret, Wrapped<String>? url}) {
    return TwoFactorSetup(
      secret: (secret != null ? secret.value : this.secret),
      url: (url != null ? url.value : this.url),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TwoFactorStatus {
  const TwoFactorStatus({this.deadline, required this.enabled, required this.setupRequired});

  factory TwoFactorStatus.fromJson(Map<String, dynamic> json) => _$TwoFactorStatusFromJson(json);

  static const toJsonFactory = _$TwoFactorStatusToJson;
  Map<String, dynamic> toJson() => _$TwoFactorStatusToJson(this);

  @JsonKey(name: 'deadline', includeIfNull: false)
  final DateTime? deadline;
  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool enabled;
  @JsonKey(name: 'setupRequired', includeIfNull: false)
  final bool setupRequired;
  static const fromJsonFactory = _$TwoFactorStatusFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TwoFactorStatus &&
            (identical(other.deadline, deadline) || const DeepCollectionEquality().equals(other.deadline, deadline)) &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)) &&
            (identical(other.setupRequired, setupRequired) ||
                const DeepCollectionEquality().equals(other.setupRequired, setupRequired)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(deadline) ^
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(setupRequired) ^
      runtimeType.hashCode;
}

extension $TwoFactorStatusExtension on TwoFactorStatus {
  TwoFactorStatus copyWith({DateTime? deadline, bool? enabled, bool? setupRequired}) {
    return TwoFactorStatus(
      deadline: deadline ?? this.deadline,
      enabled: enabled ?? this.enabled,
      setupRequired: setupRequired ?? this.setupRequired,
    );
  }

  TwoFactorStatus copyWithWrapped({
    Wrapped<DateTime?>? deadline,
    Wrapped<bool>? enabled,
    Wrapped<bool>? setupRequired,
  }) {
    return TwoFactorStatus(
      deadline: (deadline != null ? deadline.value : this.deadline),
      enabled: (enabled != null ? enabled.value : this.enabled),
      setupRequired: (setupRequired != null ? setupRequired.value : this.setupRequired),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UnlockRequest {
  const UnlockRequest({this.password});

  factory UnlockRequest.fromJson(Map<String, dynamic> json) => _$UnlockRequestFromJson(json);

  static const toJsonFactory = _$UnlockRequestToJson;
  Map<String, dynamic> toJson() => _$UnlockRequestToJson(this);

  @JsonKey(name: 'password', includeIfNull: false)
  final String? password;
  static const fromJsonFactory = _$UnlockRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UnlockRequest &&
            (identical(other.password, password) || const DeepCollectionEquality().equals(other.password, password)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(password) ^ runtimeType.hashCode;
}

extension $UnlockRequestExtension on UnlockRequest {
  UnlockRequest copyWith({String? password}) {
    return UnlockRequest(password: password ?? this.password);
  }

  UnlockRequest copyWithWrapped({Wrapped<String?>? password}) {
    return UnlockRequest(password: (password != null ? password.value : this.password));
  }
}

@JsonSerializable(explicitToJson: true)
class UnusedTagsResponse {
  const UnusedTagsResponse({required this.removed});

  factory UnusedTagsResponse.fromJson(Map<String, dynamic> json) => _$UnusedTagsResponseFromJson(json);

  static const toJsonFactory = _$UnusedTagsResponseToJson;
  Map<String, dynamic> toJson() => _$UnusedTagsResponseToJson(this);

  @JsonKey(name: 'removed', includeIfNull: false)
  final int removed;
  static const fromJsonFactory = _$UnusedTagsResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UnusedTagsResponse &&
            (identical(other.removed, removed) || const DeepCollectionEquality().equals(other.removed, removed)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(removed) ^ runtimeType.hashCode;
}

extension $UnusedTagsResponseExtension on UnusedTagsResponse {
  UnusedTagsResponse copyWith({int? removed}) {
    return UnusedTagsResponse(removed: removed ?? this.removed);
  }

  UnusedTagsResponse copyWithWrapped({Wrapped<int>? removed}) {
    return UnusedTagsResponse(removed: (removed != null ? removed.value : this.removed));
  }
}

@JsonSerializable(explicitToJson: true)
class UpdateCalendarShareInputBody {
  const UpdateCalendarShareInputBody({required this.access});

  factory UpdateCalendarShareInputBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateCalendarShareInputBodyFromJson(json);

  static const toJsonFactory = _$UpdateCalendarShareInputBodyToJson;
  Map<String, dynamic> toJson() => _$UpdateCalendarShareInputBodyToJson(this);

  @JsonKey(
    name: 'access',
    includeIfNull: false,
    toJson: updateCalendarShareInputBodyAccessToJson,
    fromJson: updateCalendarShareInputBodyAccessFromJson,
  )
  final enums.UpdateCalendarShareInputBodyAccess access;
  static const fromJsonFactory = _$UpdateCalendarShareInputBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UpdateCalendarShareInputBody &&
            (identical(other.access, access) || const DeepCollectionEquality().equals(other.access, access)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(access) ^ runtimeType.hashCode;
}

extension $UpdateCalendarShareInputBodyExtension on UpdateCalendarShareInputBody {
  UpdateCalendarShareInputBody copyWith({enums.UpdateCalendarShareInputBodyAccess? access}) {
    return UpdateCalendarShareInputBody(access: access ?? this.access);
  }

  UpdateCalendarShareInputBody copyWithWrapped({Wrapped<enums.UpdateCalendarShareInputBodyAccess>? access}) {
    return UpdateCalendarShareInputBody(access: (access != null ? access.value : this.access));
  }
}

@JsonSerializable(explicitToJson: true)
class UploadRequest {
  const UploadRequest({
    this.baseRev,
    this.chunks,
    required this.hash,
    this.mtime,
    required this.path,
    required this.size,
  });

  factory UploadRequest.fromJson(Map<String, dynamic> json) => _$UploadRequestFromJson(json);

  static const toJsonFactory = _$UploadRequestToJson;
  Map<String, dynamic> toJson() => _$UploadRequestToJson(this);

  @JsonKey(name: 'baseRev', includeIfNull: false)
  final int? baseRev;
  @JsonKey(name: 'chunks', includeIfNull: false, defaultValue: <ChunkRef>[])
  final List<ChunkRef>? chunks;
  @JsonKey(name: 'hash', includeIfNull: false)
  final String hash;
  @JsonKey(name: 'mtime', includeIfNull: false)
  final DateTime? mtime;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  static const fromJsonFactory = _$UploadRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UploadRequest &&
            (identical(other.baseRev, baseRev) || const DeepCollectionEquality().equals(other.baseRev, baseRev)) &&
            (identical(other.chunks, chunks) || const DeepCollectionEquality().equals(other.chunks, chunks)) &&
            (identical(other.hash, hash) || const DeepCollectionEquality().equals(other.hash, hash)) &&
            (identical(other.mtime, mtime) || const DeepCollectionEquality().equals(other.mtime, mtime)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(baseRev) ^
      const DeepCollectionEquality().hash(chunks) ^
      const DeepCollectionEquality().hash(hash) ^
      const DeepCollectionEquality().hash(mtime) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(size) ^
      runtimeType.hashCode;
}

extension $UploadRequestExtension on UploadRequest {
  UploadRequest copyWith({
    int? baseRev,
    List<ChunkRef>? chunks,
    String? hash,
    DateTime? mtime,
    String? path,
    int? size,
  }) {
    return UploadRequest(
      baseRev: baseRev ?? this.baseRev,
      chunks: chunks ?? this.chunks,
      hash: hash ?? this.hash,
      mtime: mtime ?? this.mtime,
      path: path ?? this.path,
      size: size ?? this.size,
    );
  }

  UploadRequest copyWithWrapped({
    Wrapped<int?>? baseRev,
    Wrapped<List<ChunkRef>?>? chunks,
    Wrapped<String>? hash,
    Wrapped<DateTime?>? mtime,
    Wrapped<String>? path,
    Wrapped<int>? size,
  }) {
    return UploadRequest(
      baseRev: (baseRev != null ? baseRev.value : this.baseRev),
      chunks: (chunks != null ? chunks.value : this.chunks),
      hash: (hash != null ? hash.value : this.hash),
      mtime: (mtime != null ? mtime.value : this.mtime),
      path: (path != null ? path.value : this.path),
      size: (size != null ? size.value : this.size),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class User {
  const User({
    required this.appearance,
    this.avatar,
    required this.createdAt,
    required this.disabled,
    required this.hasPassword,
    required this.historyBytes,
    required this.id,
    required this.profile,
    required this.quotaBytes,
    required this.role,
    required this.sso,
    required this.twoFactor,
    required this.usedBytes,
    required this.username,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  static const toJsonFactory = _$UserToJson;
  Map<String, dynamic> toJson() => _$UserToJson(this);

  @JsonKey(name: 'appearance', includeIfNull: false)
  final Appearance appearance;
  @JsonKey(name: 'avatar', includeIfNull: false)
  final Avatar? avatar;
  @JsonKey(name: 'createdAt', includeIfNull: false)
  final DateTime createdAt;
  @JsonKey(name: 'disabled', includeIfNull: false)
  final bool disabled;
  @JsonKey(name: 'hasPassword', includeIfNull: false)
  final bool hasPassword;
  @JsonKey(name: 'historyBytes', includeIfNull: false)
  final int historyBytes;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'profile', includeIfNull: false)
  final Profile profile;
  @JsonKey(name: 'quotaBytes', includeIfNull: false)
  final int quotaBytes;
  @JsonKey(name: 'role', includeIfNull: false, toJson: userRoleToJson, fromJson: userRoleFromJson)
  final enums.UserRole role;
  @JsonKey(name: 'sso', includeIfNull: false)
  final bool sso;
  @JsonKey(name: 'twoFactor', includeIfNull: false)
  final TwoFactorStatus twoFactor;
  @JsonKey(name: 'usedBytes', includeIfNull: false)
  final int usedBytes;
  @JsonKey(name: 'username', includeIfNull: false)
  final String username;
  static const fromJsonFactory = _$UserFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is User &&
            (identical(other.appearance, appearance) ||
                const DeepCollectionEquality().equals(other.appearance, appearance)) &&
            (identical(other.avatar, avatar) || const DeepCollectionEquality().equals(other.avatar, avatar)) &&
            (identical(other.createdAt, createdAt) ||
                const DeepCollectionEquality().equals(other.createdAt, createdAt)) &&
            (identical(other.disabled, disabled) || const DeepCollectionEquality().equals(other.disabled, disabled)) &&
            (identical(other.hasPassword, hasPassword) ||
                const DeepCollectionEquality().equals(other.hasPassword, hasPassword)) &&
            (identical(other.historyBytes, historyBytes) ||
                const DeepCollectionEquality().equals(other.historyBytes, historyBytes)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.profile, profile) || const DeepCollectionEquality().equals(other.profile, profile)) &&
            (identical(other.quotaBytes, quotaBytes) ||
                const DeepCollectionEquality().equals(other.quotaBytes, quotaBytes)) &&
            (identical(other.role, role) || const DeepCollectionEquality().equals(other.role, role)) &&
            (identical(other.sso, sso) || const DeepCollectionEquality().equals(other.sso, sso)) &&
            (identical(other.twoFactor, twoFactor) ||
                const DeepCollectionEquality().equals(other.twoFactor, twoFactor)) &&
            (identical(other.usedBytes, usedBytes) ||
                const DeepCollectionEquality().equals(other.usedBytes, usedBytes)) &&
            (identical(other.username, username) || const DeepCollectionEquality().equals(other.username, username)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(appearance) ^
      const DeepCollectionEquality().hash(avatar) ^
      const DeepCollectionEquality().hash(createdAt) ^
      const DeepCollectionEquality().hash(disabled) ^
      const DeepCollectionEquality().hash(hasPassword) ^
      const DeepCollectionEquality().hash(historyBytes) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(profile) ^
      const DeepCollectionEquality().hash(quotaBytes) ^
      const DeepCollectionEquality().hash(role) ^
      const DeepCollectionEquality().hash(sso) ^
      const DeepCollectionEquality().hash(twoFactor) ^
      const DeepCollectionEquality().hash(usedBytes) ^
      const DeepCollectionEquality().hash(username) ^
      runtimeType.hashCode;
}

extension $UserExtension on User {
  User copyWith({
    Appearance? appearance,
    Avatar? avatar,
    DateTime? createdAt,
    bool? disabled,
    bool? hasPassword,
    int? historyBytes,
    int? id,
    Profile? profile,
    int? quotaBytes,
    enums.UserRole? role,
    bool? sso,
    TwoFactorStatus? twoFactor,
    int? usedBytes,
    String? username,
  }) {
    return User(
      appearance: appearance ?? this.appearance,
      avatar: avatar ?? this.avatar,
      createdAt: createdAt ?? this.createdAt,
      disabled: disabled ?? this.disabled,
      hasPassword: hasPassword ?? this.hasPassword,
      historyBytes: historyBytes ?? this.historyBytes,
      id: id ?? this.id,
      profile: profile ?? this.profile,
      quotaBytes: quotaBytes ?? this.quotaBytes,
      role: role ?? this.role,
      sso: sso ?? this.sso,
      twoFactor: twoFactor ?? this.twoFactor,
      usedBytes: usedBytes ?? this.usedBytes,
      username: username ?? this.username,
    );
  }

  User copyWithWrapped({
    Wrapped<Appearance>? appearance,
    Wrapped<Avatar?>? avatar,
    Wrapped<DateTime>? createdAt,
    Wrapped<bool>? disabled,
    Wrapped<bool>? hasPassword,
    Wrapped<int>? historyBytes,
    Wrapped<int>? id,
    Wrapped<Profile>? profile,
    Wrapped<int>? quotaBytes,
    Wrapped<enums.UserRole>? role,
    Wrapped<bool>? sso,
    Wrapped<TwoFactorStatus>? twoFactor,
    Wrapped<int>? usedBytes,
    Wrapped<String>? username,
  }) {
    return User(
      appearance: (appearance != null ? appearance.value : this.appearance),
      avatar: (avatar != null ? avatar.value : this.avatar),
      createdAt: (createdAt != null ? createdAt.value : this.createdAt),
      disabled: (disabled != null ? disabled.value : this.disabled),
      hasPassword: (hasPassword != null ? hasPassword.value : this.hasPassword),
      historyBytes: (historyBytes != null ? historyBytes.value : this.historyBytes),
      id: (id != null ? id.value : this.id),
      profile: (profile != null ? profile.value : this.profile),
      quotaBytes: (quotaBytes != null ? quotaBytes.value : this.quotaBytes),
      role: (role != null ? role.value : this.role),
      sso: (sso != null ? sso.value : this.sso),
      twoFactor: (twoFactor != null ? twoFactor.value : this.twoFactor),
      usedBytes: (usedBytes != null ? usedBytes.value : this.usedBytes),
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserBusy {
  const UserBusy({this.busy, required this.user});

  factory UserBusy.fromJson(Map<String, dynamic> json) => _$UserBusyFromJson(json);

  static const toJsonFactory = _$UserBusyToJson;
  Map<String, dynamic> toJson() => _$UserBusyToJson(this);

  @JsonKey(name: 'busy', includeIfNull: false, defaultValue: <BusyPeriod>[])
  final List<BusyPeriod>? busy;
  @JsonKey(name: 'user', includeIfNull: false)
  final UserSummary user;
  static const fromJsonFactory = _$UserBusyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserBusy &&
            (identical(other.busy, busy) || const DeepCollectionEquality().equals(other.busy, busy)) &&
            (identical(other.user, user) || const DeepCollectionEquality().equals(other.user, user)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(busy) ^ const DeepCollectionEquality().hash(user) ^ runtimeType.hashCode;
}

extension $UserBusyExtension on UserBusy {
  UserBusy copyWith({List<BusyPeriod>? busy, UserSummary? user}) {
    return UserBusy(busy: busy ?? this.busy, user: user ?? this.user);
  }

  UserBusy copyWithWrapped({Wrapped<List<BusyPeriod>?>? busy, Wrapped<UserSummary>? user}) {
    return UserBusy(busy: (busy != null ? busy.value : this.busy), user: (user != null ? user.value : this.user));
  }
}

@JsonSerializable(explicitToJson: true)
class UserSummary {
  const UserSummary({this.avatar, required this.displayName, required this.id, required this.username});

  factory UserSummary.fromJson(Map<String, dynamic> json) => _$UserSummaryFromJson(json);

  static const toJsonFactory = _$UserSummaryToJson;
  Map<String, dynamic> toJson() => _$UserSummaryToJson(this);

  @JsonKey(name: 'avatar', includeIfNull: false)
  final Avatar? avatar;
  @JsonKey(name: 'displayName', includeIfNull: false)
  final String displayName;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'username', includeIfNull: false)
  final String username;
  static const fromJsonFactory = _$UserSummaryFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserSummary &&
            (identical(other.avatar, avatar) || const DeepCollectionEquality().equals(other.avatar, avatar)) &&
            (identical(other.displayName, displayName) ||
                const DeepCollectionEquality().equals(other.displayName, displayName)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.username, username) || const DeepCollectionEquality().equals(other.username, username)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(avatar) ^
      const DeepCollectionEquality().hash(displayName) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(username) ^
      runtimeType.hashCode;
}

extension $UserSummaryExtension on UserSummary {
  UserSummary copyWith({Avatar? avatar, String? displayName, int? id, String? username}) {
    return UserSummary(
      avatar: avatar ?? this.avatar,
      displayName: displayName ?? this.displayName,
      id: id ?? this.id,
      username: username ?? this.username,
    );
  }

  UserSummary copyWithWrapped({
    Wrapped<Avatar?>? avatar,
    Wrapped<String>? displayName,
    Wrapped<int>? id,
    Wrapped<String>? username,
  }) {
    return UserSummary(
      avatar: (avatar != null ? avatar.value : this.avatar),
      displayName: (displayName != null ? displayName.value : this.displayName),
      id: (id != null ? id.value : this.id),
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserTag {
  const UserTag({required this.color, required this.count, required this.id, required this.name});

  factory UserTag.fromJson(Map<String, dynamic> json) => _$UserTagFromJson(json);

  static const toJsonFactory = _$UserTagToJson;
  Map<String, dynamic> toJson() => _$UserTagToJson(this);

  @JsonKey(name: 'color', includeIfNull: false)
  final String color;
  @JsonKey(name: 'count', includeIfNull: false)
  final int count;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'name', includeIfNull: false)
  final String name;
  static const fromJsonFactory = _$UserTagFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserTag &&
            (identical(other.color, color) || const DeepCollectionEquality().equals(other.color, color)) &&
            (identical(other.count, count) || const DeepCollectionEquality().equals(other.count, count)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.name, name) || const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(color) ^
      const DeepCollectionEquality().hash(count) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(name) ^
      runtimeType.hashCode;
}

extension $UserTagExtension on UserTag {
  UserTag copyWith({String? color, int? count, int? id, String? name}) {
    return UserTag(color: color ?? this.color, count: count ?? this.count, id: id ?? this.id, name: name ?? this.name);
  }

  UserTag copyWithWrapped({Wrapped<String>? color, Wrapped<int>? count, Wrapped<int>? id, Wrapped<String>? name}) {
    return UserTag(
      color: (color != null ? color.value : this.color),
      count: (count != null ? count.value : this.count),
      id: (id != null ? id.value : this.id),
      name: (name != null ? name.value : this.name),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class VersionListing {
  const VersionListing({required this.current, required this.path, required this.retention, this.versions});

  factory VersionListing.fromJson(Map<String, dynamic> json) => _$VersionListingFromJson(json);

  static const toJsonFactory = _$VersionListingToJson;
  Map<String, dynamic> toJson() => _$VersionListingToJson(this);

  @JsonKey(name: 'current', includeIfNull: false)
  final Entry current;
  @JsonKey(name: 'path', includeIfNull: false)
  final String path;
  @JsonKey(name: 'retention', includeIfNull: false)
  final VersionRetention retention;
  @JsonKey(name: 'versions', includeIfNull: false, defaultValue: <VersionView>[])
  final List<VersionView>? versions;
  static const fromJsonFactory = _$VersionListingFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is VersionListing &&
            (identical(other.current, current) || const DeepCollectionEquality().equals(other.current, current)) &&
            (identical(other.path, path) || const DeepCollectionEquality().equals(other.path, path)) &&
            (identical(other.retention, retention) ||
                const DeepCollectionEquality().equals(other.retention, retention)) &&
            (identical(other.versions, versions) || const DeepCollectionEquality().equals(other.versions, versions)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(current) ^
      const DeepCollectionEquality().hash(path) ^
      const DeepCollectionEquality().hash(retention) ^
      const DeepCollectionEquality().hash(versions) ^
      runtimeType.hashCode;
}

extension $VersionListingExtension on VersionListing {
  VersionListing copyWith({Entry? current, String? path, VersionRetention? retention, List<VersionView>? versions}) {
    return VersionListing(
      current: current ?? this.current,
      path: path ?? this.path,
      retention: retention ?? this.retention,
      versions: versions ?? this.versions,
    );
  }

  VersionListing copyWithWrapped({
    Wrapped<Entry>? current,
    Wrapped<String>? path,
    Wrapped<VersionRetention>? retention,
    Wrapped<List<VersionView>?>? versions,
  }) {
    return VersionListing(
      current: (current != null ? current.value : this.current),
      path: (path != null ? path.value : this.path),
      retention: (retention != null ? retention.value : this.retention),
      versions: (versions != null ? versions.value : this.versions),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class VersionPreferences {
  const VersionPreferences({this.enabled, this.keepAllHours, this.maxAgeDays, this.maxPerFile});

  factory VersionPreferences.fromJson(Map<String, dynamic> json) => _$VersionPreferencesFromJson(json);

  static const toJsonFactory = _$VersionPreferencesToJson;
  Map<String, dynamic> toJson() => _$VersionPreferencesToJson(this);

  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool? enabled;
  @JsonKey(name: 'keepAllHours', includeIfNull: false)
  final int? keepAllHours;
  @JsonKey(name: 'maxAgeDays', includeIfNull: false)
  final int? maxAgeDays;
  @JsonKey(name: 'maxPerFile', includeIfNull: false)
  final int? maxPerFile;
  static const fromJsonFactory = _$VersionPreferencesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is VersionPreferences &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)) &&
            (identical(other.keepAllHours, keepAllHours) ||
                const DeepCollectionEquality().equals(other.keepAllHours, keepAllHours)) &&
            (identical(other.maxAgeDays, maxAgeDays) ||
                const DeepCollectionEquality().equals(other.maxAgeDays, maxAgeDays)) &&
            (identical(other.maxPerFile, maxPerFile) ||
                const DeepCollectionEquality().equals(other.maxPerFile, maxPerFile)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(keepAllHours) ^
      const DeepCollectionEquality().hash(maxAgeDays) ^
      const DeepCollectionEquality().hash(maxPerFile) ^
      runtimeType.hashCode;
}

extension $VersionPreferencesExtension on VersionPreferences {
  VersionPreferences copyWith({bool? enabled, int? keepAllHours, int? maxAgeDays, int? maxPerFile}) {
    return VersionPreferences(
      enabled: enabled ?? this.enabled,
      keepAllHours: keepAllHours ?? this.keepAllHours,
      maxAgeDays: maxAgeDays ?? this.maxAgeDays,
      maxPerFile: maxPerFile ?? this.maxPerFile,
    );
  }

  VersionPreferences copyWithWrapped({
    Wrapped<bool?>? enabled,
    Wrapped<int?>? keepAllHours,
    Wrapped<int?>? maxAgeDays,
    Wrapped<int?>? maxPerFile,
  }) {
    return VersionPreferences(
      enabled: (enabled != null ? enabled.value : this.enabled),
      keepAllHours: (keepAllHours != null ? keepAllHours.value : this.keepAllHours),
      maxAgeDays: (maxAgeDays != null ? maxAgeDays.value : this.maxAgeDays),
      maxPerFile: (maxPerFile != null ? maxPerFile.value : this.maxPerFile),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class VersionRestoreRequest {
  const VersionRestoreRequest({this.baseRev});

  factory VersionRestoreRequest.fromJson(Map<String, dynamic> json) => _$VersionRestoreRequestFromJson(json);

  static const toJsonFactory = _$VersionRestoreRequestToJson;
  Map<String, dynamic> toJson() => _$VersionRestoreRequestToJson(this);

  @JsonKey(name: 'baseRev', includeIfNull: false)
  final int? baseRev;
  static const fromJsonFactory = _$VersionRestoreRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is VersionRestoreRequest &&
            (identical(other.baseRev, baseRev) || const DeepCollectionEquality().equals(other.baseRev, baseRev)));
  }

  @override
  int get hashCode => const DeepCollectionEquality().hash(baseRev) ^ runtimeType.hashCode;
}

extension $VersionRestoreRequestExtension on VersionRestoreRequest {
  VersionRestoreRequest copyWith({int? baseRev}) {
    return VersionRestoreRequest(baseRev: baseRev ?? this.baseRev);
  }

  VersionRestoreRequest copyWithWrapped({Wrapped<int?>? baseRev}) {
    return VersionRestoreRequest(baseRev: (baseRev != null ? baseRev.value : this.baseRev));
  }
}

@JsonSerializable(explicitToJson: true)
class VersionRetention {
  const VersionRetention({
    required this.enabled,
    required this.keepAllHours,
    required this.maxAgeDays,
    required this.maxPerFile,
    required this.serverEnabled,
    required this.serverKeepAllHours,
    required this.serverMaxAgeDays,
    required this.serverMaxPerFile,
    required this.source,
    required this.user,
  });

  factory VersionRetention.fromJson(Map<String, dynamic> json) => _$VersionRetentionFromJson(json);

  static const toJsonFactory = _$VersionRetentionToJson;
  Map<String, dynamic> toJson() => _$VersionRetentionToJson(this);

  @JsonKey(name: 'enabled', includeIfNull: false)
  final bool enabled;
  @JsonKey(name: 'keepAllHours', includeIfNull: false)
  final int keepAllHours;
  @JsonKey(name: 'maxAgeDays', includeIfNull: false)
  final int maxAgeDays;
  @JsonKey(name: 'maxPerFile', includeIfNull: false)
  final int maxPerFile;
  @JsonKey(name: 'serverEnabled', includeIfNull: false)
  final bool serverEnabled;
  @JsonKey(name: 'serverKeepAllHours', includeIfNull: false)
  final int serverKeepAllHours;
  @JsonKey(name: 'serverMaxAgeDays', includeIfNull: false)
  final int serverMaxAgeDays;
  @JsonKey(name: 'serverMaxPerFile', includeIfNull: false)
  final int serverMaxPerFile;
  @JsonKey(
    name: 'source',
    includeIfNull: false,
    toJson: versionRetentionSourceToJson,
    fromJson: versionRetentionSourceFromJson,
  )
  final enums.VersionRetentionSource source;
  @JsonKey(name: 'user', includeIfNull: false)
  final VersionPreferences user;
  static const fromJsonFactory = _$VersionRetentionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is VersionRetention &&
            (identical(other.enabled, enabled) || const DeepCollectionEquality().equals(other.enabled, enabled)) &&
            (identical(other.keepAllHours, keepAllHours) ||
                const DeepCollectionEquality().equals(other.keepAllHours, keepAllHours)) &&
            (identical(other.maxAgeDays, maxAgeDays) ||
                const DeepCollectionEquality().equals(other.maxAgeDays, maxAgeDays)) &&
            (identical(other.maxPerFile, maxPerFile) ||
                const DeepCollectionEquality().equals(other.maxPerFile, maxPerFile)) &&
            (identical(other.serverEnabled, serverEnabled) ||
                const DeepCollectionEquality().equals(other.serverEnabled, serverEnabled)) &&
            (identical(other.serverKeepAllHours, serverKeepAllHours) ||
                const DeepCollectionEquality().equals(other.serverKeepAllHours, serverKeepAllHours)) &&
            (identical(other.serverMaxAgeDays, serverMaxAgeDays) ||
                const DeepCollectionEquality().equals(other.serverMaxAgeDays, serverMaxAgeDays)) &&
            (identical(other.serverMaxPerFile, serverMaxPerFile) ||
                const DeepCollectionEquality().equals(other.serverMaxPerFile, serverMaxPerFile)) &&
            (identical(other.source, source) || const DeepCollectionEquality().equals(other.source, source)) &&
            (identical(other.user, user) || const DeepCollectionEquality().equals(other.user, user)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(keepAllHours) ^
      const DeepCollectionEquality().hash(maxAgeDays) ^
      const DeepCollectionEquality().hash(maxPerFile) ^
      const DeepCollectionEquality().hash(serverEnabled) ^
      const DeepCollectionEquality().hash(serverKeepAllHours) ^
      const DeepCollectionEquality().hash(serverMaxAgeDays) ^
      const DeepCollectionEquality().hash(serverMaxPerFile) ^
      const DeepCollectionEquality().hash(source) ^
      const DeepCollectionEquality().hash(user) ^
      runtimeType.hashCode;
}

extension $VersionRetentionExtension on VersionRetention {
  VersionRetention copyWith({
    bool? enabled,
    int? keepAllHours,
    int? maxAgeDays,
    int? maxPerFile,
    bool? serverEnabled,
    int? serverKeepAllHours,
    int? serverMaxAgeDays,
    int? serverMaxPerFile,
    enums.VersionRetentionSource? source,
    VersionPreferences? user,
  }) {
    return VersionRetention(
      enabled: enabled ?? this.enabled,
      keepAllHours: keepAllHours ?? this.keepAllHours,
      maxAgeDays: maxAgeDays ?? this.maxAgeDays,
      maxPerFile: maxPerFile ?? this.maxPerFile,
      serverEnabled: serverEnabled ?? this.serverEnabled,
      serverKeepAllHours: serverKeepAllHours ?? this.serverKeepAllHours,
      serverMaxAgeDays: serverMaxAgeDays ?? this.serverMaxAgeDays,
      serverMaxPerFile: serverMaxPerFile ?? this.serverMaxPerFile,
      source: source ?? this.source,
      user: user ?? this.user,
    );
  }

  VersionRetention copyWithWrapped({
    Wrapped<bool>? enabled,
    Wrapped<int>? keepAllHours,
    Wrapped<int>? maxAgeDays,
    Wrapped<int>? maxPerFile,
    Wrapped<bool>? serverEnabled,
    Wrapped<int>? serverKeepAllHours,
    Wrapped<int>? serverMaxAgeDays,
    Wrapped<int>? serverMaxPerFile,
    Wrapped<enums.VersionRetentionSource>? source,
    Wrapped<VersionPreferences>? user,
  }) {
    return VersionRetention(
      enabled: (enabled != null ? enabled.value : this.enabled),
      keepAllHours: (keepAllHours != null ? keepAllHours.value : this.keepAllHours),
      maxAgeDays: (maxAgeDays != null ? maxAgeDays.value : this.maxAgeDays),
      maxPerFile: (maxPerFile != null ? maxPerFile.value : this.maxPerFile),
      serverEnabled: (serverEnabled != null ? serverEnabled.value : this.serverEnabled),
      serverKeepAllHours: (serverKeepAllHours != null ? serverKeepAllHours.value : this.serverKeepAllHours),
      serverMaxAgeDays: (serverMaxAgeDays != null ? serverMaxAgeDays.value : this.serverMaxAgeDays),
      serverMaxPerFile: (serverMaxPerFile != null ? serverMaxPerFile.value : this.serverMaxPerFile),
      source: (source != null ? source.value : this.source),
      user: (user != null ? user.value : this.user),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class VersionView {
  const VersionView({
    required this.hasPreview,
    required this.hash,
    required this.id,
    required this.modifiedAt,
    this.previewId,
    required this.replacedAt,
    required this.size,
  });

  factory VersionView.fromJson(Map<String, dynamic> json) => _$VersionViewFromJson(json);

  static const toJsonFactory = _$VersionViewToJson;
  Map<String, dynamic> toJson() => _$VersionViewToJson(this);

  @JsonKey(name: 'hasPreview', includeIfNull: false)
  final bool hasPreview;
  @JsonKey(name: 'hash', includeIfNull: false)
  final String hash;
  @JsonKey(name: 'id', includeIfNull: false)
  final int id;
  @JsonKey(name: 'modifiedAt', includeIfNull: false)
  final DateTime modifiedAt;
  @JsonKey(name: 'previewId', includeIfNull: false)
  final String? previewId;
  @JsonKey(name: 'replacedAt', includeIfNull: false)
  final DateTime replacedAt;
  @JsonKey(name: 'size', includeIfNull: false)
  final int size;
  static const fromJsonFactory = _$VersionViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is VersionView &&
            (identical(other.hasPreview, hasPreview) ||
                const DeepCollectionEquality().equals(other.hasPreview, hasPreview)) &&
            (identical(other.hash, hash) || const DeepCollectionEquality().equals(other.hash, hash)) &&
            (identical(other.id, id) || const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.modifiedAt, modifiedAt) ||
                const DeepCollectionEquality().equals(other.modifiedAt, modifiedAt)) &&
            (identical(other.previewId, previewId) ||
                const DeepCollectionEquality().equals(other.previewId, previewId)) &&
            (identical(other.replacedAt, replacedAt) ||
                const DeepCollectionEquality().equals(other.replacedAt, replacedAt)) &&
            (identical(other.size, size) || const DeepCollectionEquality().equals(other.size, size)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(hasPreview) ^
      const DeepCollectionEquality().hash(hash) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(modifiedAt) ^
      const DeepCollectionEquality().hash(previewId) ^
      const DeepCollectionEquality().hash(replacedAt) ^
      const DeepCollectionEquality().hash(size) ^
      runtimeType.hashCode;
}

extension $VersionViewExtension on VersionView {
  VersionView copyWith({
    bool? hasPreview,
    String? hash,
    int? id,
    DateTime? modifiedAt,
    String? previewId,
    DateTime? replacedAt,
    int? size,
  }) {
    return VersionView(
      hasPreview: hasPreview ?? this.hasPreview,
      hash: hash ?? this.hash,
      id: id ?? this.id,
      modifiedAt: modifiedAt ?? this.modifiedAt,
      previewId: previewId ?? this.previewId,
      replacedAt: replacedAt ?? this.replacedAt,
      size: size ?? this.size,
    );
  }

  VersionView copyWithWrapped({
    Wrapped<bool>? hasPreview,
    Wrapped<String>? hash,
    Wrapped<int>? id,
    Wrapped<DateTime>? modifiedAt,
    Wrapped<String?>? previewId,
    Wrapped<DateTime>? replacedAt,
    Wrapped<int>? size,
  }) {
    return VersionView(
      hasPreview: (hasPreview != null ? hasPreview.value : this.hasPreview),
      hash: (hash != null ? hash.value : this.hash),
      id: (id != null ? id.value : this.id),
      modifiedAt: (modifiedAt != null ? modifiedAt.value : this.modifiedAt),
      previewId: (previewId != null ? previewId.value : this.previewId),
      replacedAt: (replacedAt != null ? replacedAt.value : this.replacedAt),
      size: (size != null ? size.value : this.size),
    );
  }
}

String? appearanceThemeNullableToJson(enums.AppearanceTheme? appearanceTheme) {
  return appearanceTheme?.value;
}

String? appearanceThemeToJson(enums.AppearanceTheme appearanceTheme) {
  return appearanceTheme.value;
}

enums.AppearanceTheme appearanceThemeFromJson(Object? appearanceTheme, [enums.AppearanceTheme? defaultValue]) {
  return enums.AppearanceTheme.values.firstWhereOrNull((e) => e.value == appearanceTheme) ??
      defaultValue ??
      enums.AppearanceTheme.swaggerGeneratedUnknown;
}

enums.AppearanceTheme? appearanceThemeNullableFromJson(Object? appearanceTheme, [enums.AppearanceTheme? defaultValue]) {
  if (appearanceTheme == null) {
    return null;
  }
  return enums.AppearanceTheme.values.firstWhereOrNull((e) => e.value == appearanceTheme) ?? defaultValue;
}

String appearanceThemeExplodedListToJson(List<enums.AppearanceTheme>? appearanceTheme) {
  return appearanceTheme?.map((e) => e.value!).join(',') ?? '';
}

List<String> appearanceThemeListToJson(List<enums.AppearanceTheme>? appearanceTheme) {
  if (appearanceTheme == null) {
    return [];
  }

  return appearanceTheme.map((e) => e.value!).toList();
}

List<enums.AppearanceTheme> appearanceThemeListFromJson(
  List? appearanceTheme, [
  List<enums.AppearanceTheme>? defaultValue,
]) {
  if (appearanceTheme == null) {
    return defaultValue ?? [];
  }

  return appearanceTheme.map((e) => appearanceThemeFromJson(e.toString())).toList();
}

List<enums.AppearanceTheme>? appearanceThemeNullableListFromJson(
  List? appearanceTheme, [
  List<enums.AppearanceTheme>? defaultValue,
]) {
  if (appearanceTheme == null) {
    return defaultValue;
  }

  return appearanceTheme.map((e) => appearanceThemeFromJson(e.toString())).toList();
}

String? authProviderKindNullableToJson(enums.AuthProviderKind? authProviderKind) {
  return authProviderKind?.value;
}

String? authProviderKindToJson(enums.AuthProviderKind authProviderKind) {
  return authProviderKind.value;
}

enums.AuthProviderKind authProviderKindFromJson(Object? authProviderKind, [enums.AuthProviderKind? defaultValue]) {
  return enums.AuthProviderKind.values.firstWhereOrNull((e) => e.value == authProviderKind) ??
      defaultValue ??
      enums.AuthProviderKind.swaggerGeneratedUnknown;
}

enums.AuthProviderKind? authProviderKindNullableFromJson(
  Object? authProviderKind, [
  enums.AuthProviderKind? defaultValue,
]) {
  if (authProviderKind == null) {
    return null;
  }
  return enums.AuthProviderKind.values.firstWhereOrNull((e) => e.value == authProviderKind) ?? defaultValue;
}

String authProviderKindExplodedListToJson(List<enums.AuthProviderKind>? authProviderKind) {
  return authProviderKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> authProviderKindListToJson(List<enums.AuthProviderKind>? authProviderKind) {
  if (authProviderKind == null) {
    return [];
  }

  return authProviderKind.map((e) => e.value!).toList();
}

List<enums.AuthProviderKind> authProviderKindListFromJson(
  List? authProviderKind, [
  List<enums.AuthProviderKind>? defaultValue,
]) {
  if (authProviderKind == null) {
    return defaultValue ?? [];
  }

  return authProviderKind.map((e) => authProviderKindFromJson(e.toString())).toList();
}

List<enums.AuthProviderKind>? authProviderKindNullableListFromJson(
  List? authProviderKind, [
  List<enums.AuthProviderKind>? defaultValue,
]) {
  if (authProviderKind == null) {
    return defaultValue;
  }

  return authProviderKind.map((e) => authProviderKindFromJson(e.toString())).toList();
}

String? authProviderPresetFieldsNullableToJson(enums.AuthProviderPresetFields? authProviderPresetFields) {
  return authProviderPresetFields?.value;
}

String? authProviderPresetFieldsToJson(enums.AuthProviderPresetFields authProviderPresetFields) {
  return authProviderPresetFields.value;
}

enums.AuthProviderPresetFields authProviderPresetFieldsFromJson(
  Object? authProviderPresetFields, [
  enums.AuthProviderPresetFields? defaultValue,
]) {
  return enums.AuthProviderPresetFields.values.firstWhereOrNull((e) => e.value == authProviderPresetFields) ??
      defaultValue ??
      enums.AuthProviderPresetFields.swaggerGeneratedUnknown;
}

enums.AuthProviderPresetFields? authProviderPresetFieldsNullableFromJson(
  Object? authProviderPresetFields, [
  enums.AuthProviderPresetFields? defaultValue,
]) {
  if (authProviderPresetFields == null) {
    return null;
  }
  return enums.AuthProviderPresetFields.values.firstWhereOrNull((e) => e.value == authProviderPresetFields) ??
      defaultValue;
}

String authProviderPresetFieldsExplodedListToJson(List<enums.AuthProviderPresetFields>? authProviderPresetFields) {
  return authProviderPresetFields?.map((e) => e.value!).join(',') ?? '';
}

List<String> authProviderPresetFieldsListToJson(List<enums.AuthProviderPresetFields>? authProviderPresetFields) {
  if (authProviderPresetFields == null) {
    return [];
  }

  return authProviderPresetFields.map((e) => e.value!).toList();
}

List<enums.AuthProviderPresetFields> authProviderPresetFieldsListFromJson(
  List? authProviderPresetFields, [
  List<enums.AuthProviderPresetFields>? defaultValue,
]) {
  if (authProviderPresetFields == null) {
    return defaultValue ?? [];
  }

  return authProviderPresetFields.map((e) => authProviderPresetFieldsFromJson(e.toString())).toList();
}

List<enums.AuthProviderPresetFields>? authProviderPresetFieldsNullableListFromJson(
  List? authProviderPresetFields, [
  List<enums.AuthProviderPresetFields>? defaultValue,
]) {
  if (authProviderPresetFields == null) {
    return defaultValue;
  }

  return authProviderPresetFields.map((e) => authProviderPresetFieldsFromJson(e.toString())).toList();
}

String? authProviderPresetKindNullableToJson(enums.AuthProviderPresetKind? authProviderPresetKind) {
  return authProviderPresetKind?.value;
}

String? authProviderPresetKindToJson(enums.AuthProviderPresetKind authProviderPresetKind) {
  return authProviderPresetKind.value;
}

enums.AuthProviderPresetKind authProviderPresetKindFromJson(
  Object? authProviderPresetKind, [
  enums.AuthProviderPresetKind? defaultValue,
]) {
  return enums.AuthProviderPresetKind.values.firstWhereOrNull((e) => e.value == authProviderPresetKind) ??
      defaultValue ??
      enums.AuthProviderPresetKind.swaggerGeneratedUnknown;
}

enums.AuthProviderPresetKind? authProviderPresetKindNullableFromJson(
  Object? authProviderPresetKind, [
  enums.AuthProviderPresetKind? defaultValue,
]) {
  if (authProviderPresetKind == null) {
    return null;
  }
  return enums.AuthProviderPresetKind.values.firstWhereOrNull((e) => e.value == authProviderPresetKind) ?? defaultValue;
}

String authProviderPresetKindExplodedListToJson(List<enums.AuthProviderPresetKind>? authProviderPresetKind) {
  return authProviderPresetKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> authProviderPresetKindListToJson(List<enums.AuthProviderPresetKind>? authProviderPresetKind) {
  if (authProviderPresetKind == null) {
    return [];
  }

  return authProviderPresetKind.map((e) => e.value!).toList();
}

List<enums.AuthProviderPresetKind> authProviderPresetKindListFromJson(
  List? authProviderPresetKind, [
  List<enums.AuthProviderPresetKind>? defaultValue,
]) {
  if (authProviderPresetKind == null) {
    return defaultValue ?? [];
  }

  return authProviderPresetKind.map((e) => authProviderPresetKindFromJson(e.toString())).toList();
}

List<enums.AuthProviderPresetKind>? authProviderPresetKindNullableListFromJson(
  List? authProviderPresetKind, [
  List<enums.AuthProviderPresetKind>? defaultValue,
]) {
  if (authProviderPresetKind == null) {
    return defaultValue;
  }

  return authProviderPresetKind.map((e) => authProviderPresetKindFromJson(e.toString())).toList();
}

String? calendarAccessNullableToJson(enums.CalendarAccess? calendarAccess) {
  return calendarAccess?.value;
}

String? calendarAccessToJson(enums.CalendarAccess calendarAccess) {
  return calendarAccess.value;
}

enums.CalendarAccess calendarAccessFromJson(Object? calendarAccess, [enums.CalendarAccess? defaultValue]) {
  return enums.CalendarAccess.values.firstWhereOrNull((e) => e.value == calendarAccess) ??
      defaultValue ??
      enums.CalendarAccess.swaggerGeneratedUnknown;
}

enums.CalendarAccess? calendarAccessNullableFromJson(Object? calendarAccess, [enums.CalendarAccess? defaultValue]) {
  if (calendarAccess == null) {
    return null;
  }
  return enums.CalendarAccess.values.firstWhereOrNull((e) => e.value == calendarAccess) ?? defaultValue;
}

String calendarAccessExplodedListToJson(List<enums.CalendarAccess>? calendarAccess) {
  return calendarAccess?.map((e) => e.value!).join(',') ?? '';
}

List<String> calendarAccessListToJson(List<enums.CalendarAccess>? calendarAccess) {
  if (calendarAccess == null) {
    return [];
  }

  return calendarAccess.map((e) => e.value!).toList();
}

List<enums.CalendarAccess> calendarAccessListFromJson(
  List? calendarAccess, [
  List<enums.CalendarAccess>? defaultValue,
]) {
  if (calendarAccess == null) {
    return defaultValue ?? [];
  }

  return calendarAccess.map((e) => calendarAccessFromJson(e.toString())).toList();
}

List<enums.CalendarAccess>? calendarAccessNullableListFromJson(
  List? calendarAccess, [
  List<enums.CalendarAccess>? defaultValue,
]) {
  if (calendarAccess == null) {
    return defaultValue;
  }

  return calendarAccess.map((e) => calendarAccessFromJson(e.toString())).toList();
}

String? calendarKindNullableToJson(enums.CalendarKind? calendarKind) {
  return calendarKind?.value;
}

String? calendarKindToJson(enums.CalendarKind calendarKind) {
  return calendarKind.value;
}

enums.CalendarKind calendarKindFromJson(Object? calendarKind, [enums.CalendarKind? defaultValue]) {
  return enums.CalendarKind.values.firstWhereOrNull((e) => e.value == calendarKind) ??
      defaultValue ??
      enums.CalendarKind.swaggerGeneratedUnknown;
}

enums.CalendarKind? calendarKindNullableFromJson(Object? calendarKind, [enums.CalendarKind? defaultValue]) {
  if (calendarKind == null) {
    return null;
  }
  return enums.CalendarKind.values.firstWhereOrNull((e) => e.value == calendarKind) ?? defaultValue;
}

String calendarKindExplodedListToJson(List<enums.CalendarKind>? calendarKind) {
  return calendarKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> calendarKindListToJson(List<enums.CalendarKind>? calendarKind) {
  if (calendarKind == null) {
    return [];
  }

  return calendarKind.map((e) => e.value!).toList();
}

List<enums.CalendarKind> calendarKindListFromJson(List? calendarKind, [List<enums.CalendarKind>? defaultValue]) {
  if (calendarKind == null) {
    return defaultValue ?? [];
  }

  return calendarKind.map((e) => calendarKindFromJson(e.toString())).toList();
}

List<enums.CalendarKind>? calendarKindNullableListFromJson(
  List? calendarKind, [
  List<enums.CalendarKind>? defaultValue,
]) {
  if (calendarKind == null) {
    return defaultValue;
  }

  return calendarKind.map((e) => calendarKindFromJson(e.toString())).toList();
}

String? calendarShareAccessNullableToJson(enums.CalendarShareAccess? calendarShareAccess) {
  return calendarShareAccess?.value;
}

String? calendarShareAccessToJson(enums.CalendarShareAccess calendarShareAccess) {
  return calendarShareAccess.value;
}

enums.CalendarShareAccess calendarShareAccessFromJson(
  Object? calendarShareAccess, [
  enums.CalendarShareAccess? defaultValue,
]) {
  return enums.CalendarShareAccess.values.firstWhereOrNull((e) => e.value == calendarShareAccess) ??
      defaultValue ??
      enums.CalendarShareAccess.swaggerGeneratedUnknown;
}

enums.CalendarShareAccess? calendarShareAccessNullableFromJson(
  Object? calendarShareAccess, [
  enums.CalendarShareAccess? defaultValue,
]) {
  if (calendarShareAccess == null) {
    return null;
  }
  return enums.CalendarShareAccess.values.firstWhereOrNull((e) => e.value == calendarShareAccess) ?? defaultValue;
}

String calendarShareAccessExplodedListToJson(List<enums.CalendarShareAccess>? calendarShareAccess) {
  return calendarShareAccess?.map((e) => e.value!).join(',') ?? '';
}

List<String> calendarShareAccessListToJson(List<enums.CalendarShareAccess>? calendarShareAccess) {
  if (calendarShareAccess == null) {
    return [];
  }

  return calendarShareAccess.map((e) => e.value!).toList();
}

List<enums.CalendarShareAccess> calendarShareAccessListFromJson(
  List? calendarShareAccess, [
  List<enums.CalendarShareAccess>? defaultValue,
]) {
  if (calendarShareAccess == null) {
    return defaultValue ?? [];
  }

  return calendarShareAccess.map((e) => calendarShareAccessFromJson(e.toString())).toList();
}

List<enums.CalendarShareAccess>? calendarShareAccessNullableListFromJson(
  List? calendarShareAccess, [
  List<enums.CalendarShareAccess>? defaultValue,
]) {
  if (calendarShareAccess == null) {
    return defaultValue;
  }

  return calendarShareAccess.map((e) => calendarShareAccessFromJson(e.toString())).toList();
}

String? changeTypeNullableToJson(enums.ChangeType? changeType) {
  return changeType?.value;
}

String? changeTypeToJson(enums.ChangeType changeType) {
  return changeType.value;
}

enums.ChangeType changeTypeFromJson(Object? changeType, [enums.ChangeType? defaultValue]) {
  return enums.ChangeType.values.firstWhereOrNull((e) => e.value == changeType) ??
      defaultValue ??
      enums.ChangeType.swaggerGeneratedUnknown;
}

enums.ChangeType? changeTypeNullableFromJson(Object? changeType, [enums.ChangeType? defaultValue]) {
  if (changeType == null) {
    return null;
  }
  return enums.ChangeType.values.firstWhereOrNull((e) => e.value == changeType) ?? defaultValue;
}

String changeTypeExplodedListToJson(List<enums.ChangeType>? changeType) {
  return changeType?.map((e) => e.value!).join(',') ?? '';
}

List<String> changeTypeListToJson(List<enums.ChangeType>? changeType) {
  if (changeType == null) {
    return [];
  }

  return changeType.map((e) => e.value!).toList();
}

List<enums.ChangeType> changeTypeListFromJson(List? changeType, [List<enums.ChangeType>? defaultValue]) {
  if (changeType == null) {
    return defaultValue ?? [];
  }

  return changeType.map((e) => changeTypeFromJson(e.toString())).toList();
}

List<enums.ChangeType>? changeTypeNullableListFromJson(List? changeType, [List<enums.ChangeType>? defaultValue]) {
  if (changeType == null) {
    return defaultValue;
  }

  return changeType.map((e) => changeTypeFromJson(e.toString())).toList();
}

String? changesRoleNullableToJson(enums.ChangesRole? changesRole) {
  return changesRole?.value;
}

String? changesRoleToJson(enums.ChangesRole changesRole) {
  return changesRole.value;
}

enums.ChangesRole changesRoleFromJson(Object? changesRole, [enums.ChangesRole? defaultValue]) {
  return enums.ChangesRole.values.firstWhereOrNull((e) => e.value == changesRole) ??
      defaultValue ??
      enums.ChangesRole.swaggerGeneratedUnknown;
}

enums.ChangesRole? changesRoleNullableFromJson(Object? changesRole, [enums.ChangesRole? defaultValue]) {
  if (changesRole == null) {
    return null;
  }
  return enums.ChangesRole.values.firstWhereOrNull((e) => e.value == changesRole) ?? defaultValue;
}

String changesRoleExplodedListToJson(List<enums.ChangesRole>? changesRole) {
  return changesRole?.map((e) => e.value!).join(',') ?? '';
}

List<String> changesRoleListToJson(List<enums.ChangesRole>? changesRole) {
  if (changesRole == null) {
    return [];
  }

  return changesRole.map((e) => e.value!).toList();
}

List<enums.ChangesRole> changesRoleListFromJson(List? changesRole, [List<enums.ChangesRole>? defaultValue]) {
  if (changesRole == null) {
    return defaultValue ?? [];
  }

  return changesRole.map((e) => changesRoleFromJson(e.toString())).toList();
}

List<enums.ChangesRole>? changesRoleNullableListFromJson(List? changesRole, [List<enums.ChangesRole>? defaultValue]) {
  if (changesRole == null) {
    return defaultValue;
  }

  return changesRole.map((e) => changesRoleFromJson(e.toString())).toList();
}

String? clientMessageScopeNullableToJson(enums.ClientMessageScope? clientMessageScope) {
  return clientMessageScope?.value;
}

String? clientMessageScopeToJson(enums.ClientMessageScope clientMessageScope) {
  return clientMessageScope.value;
}

enums.ClientMessageScope clientMessageScopeFromJson(
  Object? clientMessageScope, [
  enums.ClientMessageScope? defaultValue,
]) {
  return enums.ClientMessageScope.values.firstWhereOrNull((e) => e.value == clientMessageScope) ??
      defaultValue ??
      enums.ClientMessageScope.swaggerGeneratedUnknown;
}

enums.ClientMessageScope? clientMessageScopeNullableFromJson(
  Object? clientMessageScope, [
  enums.ClientMessageScope? defaultValue,
]) {
  if (clientMessageScope == null) {
    return null;
  }
  return enums.ClientMessageScope.values.firstWhereOrNull((e) => e.value == clientMessageScope) ?? defaultValue;
}

String clientMessageScopeExplodedListToJson(List<enums.ClientMessageScope>? clientMessageScope) {
  return clientMessageScope?.map((e) => e.value!).join(',') ?? '';
}

List<String> clientMessageScopeListToJson(List<enums.ClientMessageScope>? clientMessageScope) {
  if (clientMessageScope == null) {
    return [];
  }

  return clientMessageScope.map((e) => e.value!).toList();
}

List<enums.ClientMessageScope> clientMessageScopeListFromJson(
  List? clientMessageScope, [
  List<enums.ClientMessageScope>? defaultValue,
]) {
  if (clientMessageScope == null) {
    return defaultValue ?? [];
  }

  return clientMessageScope.map((e) => clientMessageScopeFromJson(e.toString())).toList();
}

List<enums.ClientMessageScope>? clientMessageScopeNullableListFromJson(
  List? clientMessageScope, [
  List<enums.ClientMessageScope>? defaultValue,
]) {
  if (clientMessageScope == null) {
    return defaultValue;
  }

  return clientMessageScope.map((e) => clientMessageScopeFromJson(e.toString())).toList();
}

String? clientMessageTypeNullableToJson(enums.ClientMessageType? clientMessageType) {
  return clientMessageType?.value;
}

String? clientMessageTypeToJson(enums.ClientMessageType clientMessageType) {
  return clientMessageType.value;
}

enums.ClientMessageType clientMessageTypeFromJson(Object? clientMessageType, [enums.ClientMessageType? defaultValue]) {
  return enums.ClientMessageType.values.firstWhereOrNull((e) => e.value == clientMessageType) ??
      defaultValue ??
      enums.ClientMessageType.swaggerGeneratedUnknown;
}

enums.ClientMessageType? clientMessageTypeNullableFromJson(
  Object? clientMessageType, [
  enums.ClientMessageType? defaultValue,
]) {
  if (clientMessageType == null) {
    return null;
  }
  return enums.ClientMessageType.values.firstWhereOrNull((e) => e.value == clientMessageType) ?? defaultValue;
}

String clientMessageTypeExplodedListToJson(List<enums.ClientMessageType>? clientMessageType) {
  return clientMessageType?.map((e) => e.value!).join(',') ?? '';
}

List<String> clientMessageTypeListToJson(List<enums.ClientMessageType>? clientMessageType) {
  if (clientMessageType == null) {
    return [];
  }

  return clientMessageType.map((e) => e.value!).toList();
}

List<enums.ClientMessageType> clientMessageTypeListFromJson(
  List? clientMessageType, [
  List<enums.ClientMessageType>? defaultValue,
]) {
  if (clientMessageType == null) {
    return defaultValue ?? [];
  }

  return clientMessageType.map((e) => clientMessageTypeFromJson(e.toString())).toList();
}

List<enums.ClientMessageType>? clientMessageTypeNullableListFromJson(
  List? clientMessageType, [
  List<enums.ClientMessageType>? defaultValue,
]) {
  if (clientMessageType == null) {
    return defaultValue;
  }

  return clientMessageType.map((e) => clientMessageTypeFromJson(e.toString())).toList();
}

String? deviceLoginResultStatusNullableToJson(enums.DeviceLoginResultStatus? deviceLoginResultStatus) {
  return deviceLoginResultStatus?.value;
}

String? deviceLoginResultStatusToJson(enums.DeviceLoginResultStatus deviceLoginResultStatus) {
  return deviceLoginResultStatus.value;
}

enums.DeviceLoginResultStatus deviceLoginResultStatusFromJson(
  Object? deviceLoginResultStatus, [
  enums.DeviceLoginResultStatus? defaultValue,
]) {
  return enums.DeviceLoginResultStatus.values.firstWhereOrNull((e) => e.value == deviceLoginResultStatus) ??
      defaultValue ??
      enums.DeviceLoginResultStatus.swaggerGeneratedUnknown;
}

enums.DeviceLoginResultStatus? deviceLoginResultStatusNullableFromJson(
  Object? deviceLoginResultStatus, [
  enums.DeviceLoginResultStatus? defaultValue,
]) {
  if (deviceLoginResultStatus == null) {
    return null;
  }
  return enums.DeviceLoginResultStatus.values.firstWhereOrNull((e) => e.value == deviceLoginResultStatus) ??
      defaultValue;
}

String deviceLoginResultStatusExplodedListToJson(List<enums.DeviceLoginResultStatus>? deviceLoginResultStatus) {
  return deviceLoginResultStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> deviceLoginResultStatusListToJson(List<enums.DeviceLoginResultStatus>? deviceLoginResultStatus) {
  if (deviceLoginResultStatus == null) {
    return [];
  }

  return deviceLoginResultStatus.map((e) => e.value!).toList();
}

List<enums.DeviceLoginResultStatus> deviceLoginResultStatusListFromJson(
  List? deviceLoginResultStatus, [
  List<enums.DeviceLoginResultStatus>? defaultValue,
]) {
  if (deviceLoginResultStatus == null) {
    return defaultValue ?? [];
  }

  return deviceLoginResultStatus.map((e) => deviceLoginResultStatusFromJson(e.toString())).toList();
}

List<enums.DeviceLoginResultStatus>? deviceLoginResultStatusNullableListFromJson(
  List? deviceLoginResultStatus, [
  List<enums.DeviceLoginResultStatus>? defaultValue,
]) {
  if (deviceLoginResultStatus == null) {
    return defaultValue;
  }

  return deviceLoginResultStatus.map((e) => deviceLoginResultStatusFromJson(e.toString())).toList();
}

String? entryPreviewStateNullableToJson(enums.EntryPreviewState? entryPreviewState) {
  return entryPreviewState?.value;
}

String? entryPreviewStateToJson(enums.EntryPreviewState entryPreviewState) {
  return entryPreviewState.value;
}

enums.EntryPreviewState entryPreviewStateFromJson(Object? entryPreviewState, [enums.EntryPreviewState? defaultValue]) {
  return enums.EntryPreviewState.values.firstWhereOrNull((e) => e.value == entryPreviewState) ??
      defaultValue ??
      enums.EntryPreviewState.swaggerGeneratedUnknown;
}

enums.EntryPreviewState? entryPreviewStateNullableFromJson(
  Object? entryPreviewState, [
  enums.EntryPreviewState? defaultValue,
]) {
  if (entryPreviewState == null) {
    return null;
  }
  return enums.EntryPreviewState.values.firstWhereOrNull((e) => e.value == entryPreviewState) ?? defaultValue;
}

String entryPreviewStateExplodedListToJson(List<enums.EntryPreviewState>? entryPreviewState) {
  return entryPreviewState?.map((e) => e.value!).join(',') ?? '';
}

List<String> entryPreviewStateListToJson(List<enums.EntryPreviewState>? entryPreviewState) {
  if (entryPreviewState == null) {
    return [];
  }

  return entryPreviewState.map((e) => e.value!).toList();
}

List<enums.EntryPreviewState> entryPreviewStateListFromJson(
  List? entryPreviewState, [
  List<enums.EntryPreviewState>? defaultValue,
]) {
  if (entryPreviewState == null) {
    return defaultValue ?? [];
  }

  return entryPreviewState.map((e) => entryPreviewStateFromJson(e.toString())).toList();
}

List<enums.EntryPreviewState>? entryPreviewStateNullableListFromJson(
  List? entryPreviewState, [
  List<enums.EntryPreviewState>? defaultValue,
]) {
  if (entryPreviewState == null) {
    return defaultValue;
  }

  return entryPreviewState.map((e) => entryPreviewStateFromJson(e.toString())).toList();
}

String? eventShowAsNullableToJson(enums.EventShowAs? eventShowAs) {
  return eventShowAs?.value;
}

String? eventShowAsToJson(enums.EventShowAs eventShowAs) {
  return eventShowAs.value;
}

enums.EventShowAs eventShowAsFromJson(Object? eventShowAs, [enums.EventShowAs? defaultValue]) {
  return enums.EventShowAs.values.firstWhereOrNull((e) => e.value == eventShowAs) ??
      defaultValue ??
      enums.EventShowAs.swaggerGeneratedUnknown;
}

enums.EventShowAs? eventShowAsNullableFromJson(Object? eventShowAs, [enums.EventShowAs? defaultValue]) {
  if (eventShowAs == null) {
    return null;
  }
  return enums.EventShowAs.values.firstWhereOrNull((e) => e.value == eventShowAs) ?? defaultValue;
}

String eventShowAsExplodedListToJson(List<enums.EventShowAs>? eventShowAs) {
  return eventShowAs?.map((e) => e.value!).join(',') ?? '';
}

List<String> eventShowAsListToJson(List<enums.EventShowAs>? eventShowAs) {
  if (eventShowAs == null) {
    return [];
  }

  return eventShowAs.map((e) => e.value!).toList();
}

List<enums.EventShowAs> eventShowAsListFromJson(List? eventShowAs, [List<enums.EventShowAs>? defaultValue]) {
  if (eventShowAs == null) {
    return defaultValue ?? [];
  }

  return eventShowAs.map((e) => eventShowAsFromJson(e.toString())).toList();
}

List<enums.EventShowAs>? eventShowAsNullableListFromJson(List? eventShowAs, [List<enums.EventShowAs>? defaultValue]) {
  if (eventShowAs == null) {
    return defaultValue;
  }

  return eventShowAs.map((e) => eventShowAsFromJson(e.toString())).toList();
}

String? eventDetailsShowAsNullableToJson(enums.EventDetailsShowAs? eventDetailsShowAs) {
  return eventDetailsShowAs?.value;
}

String? eventDetailsShowAsToJson(enums.EventDetailsShowAs eventDetailsShowAs) {
  return eventDetailsShowAs.value;
}

enums.EventDetailsShowAs eventDetailsShowAsFromJson(
  Object? eventDetailsShowAs, [
  enums.EventDetailsShowAs? defaultValue,
]) {
  return enums.EventDetailsShowAs.values.firstWhereOrNull((e) => e.value == eventDetailsShowAs) ??
      defaultValue ??
      enums.EventDetailsShowAs.swaggerGeneratedUnknown;
}

enums.EventDetailsShowAs? eventDetailsShowAsNullableFromJson(
  Object? eventDetailsShowAs, [
  enums.EventDetailsShowAs? defaultValue,
]) {
  if (eventDetailsShowAs == null) {
    return null;
  }
  return enums.EventDetailsShowAs.values.firstWhereOrNull((e) => e.value == eventDetailsShowAs) ?? defaultValue;
}

String eventDetailsShowAsExplodedListToJson(List<enums.EventDetailsShowAs>? eventDetailsShowAs) {
  return eventDetailsShowAs?.map((e) => e.value!).join(',') ?? '';
}

List<String> eventDetailsShowAsListToJson(List<enums.EventDetailsShowAs>? eventDetailsShowAs) {
  if (eventDetailsShowAs == null) {
    return [];
  }

  return eventDetailsShowAs.map((e) => e.value!).toList();
}

List<enums.EventDetailsShowAs> eventDetailsShowAsListFromJson(
  List? eventDetailsShowAs, [
  List<enums.EventDetailsShowAs>? defaultValue,
]) {
  if (eventDetailsShowAs == null) {
    return defaultValue ?? [];
  }

  return eventDetailsShowAs.map((e) => eventDetailsShowAsFromJson(e.toString())).toList();
}

List<enums.EventDetailsShowAs>? eventDetailsShowAsNullableListFromJson(
  List? eventDetailsShowAs, [
  List<enums.EventDetailsShowAs>? defaultValue,
]) {
  if (eventDetailsShowAs == null) {
    return defaultValue;
  }

  return eventDetailsShowAs.map((e) => eventDetailsShowAsFromJson(e.toString())).toList();
}

String? eventInputShowAsNullableToJson(enums.EventInputShowAs? eventInputShowAs) {
  return eventInputShowAs?.value;
}

String? eventInputShowAsToJson(enums.EventInputShowAs eventInputShowAs) {
  return eventInputShowAs.value;
}

enums.EventInputShowAs eventInputShowAsFromJson(Object? eventInputShowAs, [enums.EventInputShowAs? defaultValue]) {
  return enums.EventInputShowAs.values.firstWhereOrNull((e) => e.value == eventInputShowAs) ??
      defaultValue ??
      enums.EventInputShowAs.swaggerGeneratedUnknown;
}

enums.EventInputShowAs? eventInputShowAsNullableFromJson(
  Object? eventInputShowAs, [
  enums.EventInputShowAs? defaultValue,
]) {
  if (eventInputShowAs == null) {
    return null;
  }
  return enums.EventInputShowAs.values.firstWhereOrNull((e) => e.value == eventInputShowAs) ?? defaultValue;
}

String eventInputShowAsExplodedListToJson(List<enums.EventInputShowAs>? eventInputShowAs) {
  return eventInputShowAs?.map((e) => e.value!).join(',') ?? '';
}

List<String> eventInputShowAsListToJson(List<enums.EventInputShowAs>? eventInputShowAs) {
  if (eventInputShowAs == null) {
    return [];
  }

  return eventInputShowAs.map((e) => e.value!).toList();
}

List<enums.EventInputShowAs> eventInputShowAsListFromJson(
  List? eventInputShowAs, [
  List<enums.EventInputShowAs>? defaultValue,
]) {
  if (eventInputShowAs == null) {
    return defaultValue ?? [];
  }

  return eventInputShowAs.map((e) => eventInputShowAsFromJson(e.toString())).toList();
}

List<enums.EventInputShowAs>? eventInputShowAsNullableListFromJson(
  List? eventInputShowAs, [
  List<enums.EventInputShowAs>? defaultValue,
]) {
  if (eventInputShowAs == null) {
    return defaultValue;
  }

  return eventInputShowAs.map((e) => eventInputShowAsFromJson(e.toString())).toList();
}

String? eventMessageStatusNullableToJson(enums.EventMessageStatus? eventMessageStatus) {
  return eventMessageStatus?.value;
}

String? eventMessageStatusToJson(enums.EventMessageStatus eventMessageStatus) {
  return eventMessageStatus.value;
}

enums.EventMessageStatus eventMessageStatusFromJson(
  Object? eventMessageStatus, [
  enums.EventMessageStatus? defaultValue,
]) {
  return enums.EventMessageStatus.values.firstWhereOrNull((e) => e.value == eventMessageStatus) ??
      defaultValue ??
      enums.EventMessageStatus.swaggerGeneratedUnknown;
}

enums.EventMessageStatus? eventMessageStatusNullableFromJson(
  Object? eventMessageStatus, [
  enums.EventMessageStatus? defaultValue,
]) {
  if (eventMessageStatus == null) {
    return null;
  }
  return enums.EventMessageStatus.values.firstWhereOrNull((e) => e.value == eventMessageStatus) ?? defaultValue;
}

String eventMessageStatusExplodedListToJson(List<enums.EventMessageStatus>? eventMessageStatus) {
  return eventMessageStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> eventMessageStatusListToJson(List<enums.EventMessageStatus>? eventMessageStatus) {
  if (eventMessageStatus == null) {
    return [];
  }

  return eventMessageStatus.map((e) => e.value!).toList();
}

List<enums.EventMessageStatus> eventMessageStatusListFromJson(
  List? eventMessageStatus, [
  List<enums.EventMessageStatus>? defaultValue,
]) {
  if (eventMessageStatus == null) {
    return defaultValue ?? [];
  }

  return eventMessageStatus.map((e) => eventMessageStatusFromJson(e.toString())).toList();
}

List<enums.EventMessageStatus>? eventMessageStatusNullableListFromJson(
  List? eventMessageStatus, [
  List<enums.EventMessageStatus>? defaultValue,
]) {
  if (eventMessageStatus == null) {
    return defaultValue;
  }

  return eventMessageStatus.map((e) => eventMessageStatusFromJson(e.toString())).toList();
}

String? eventMessageTypeNullableToJson(enums.EventMessageType? eventMessageType) {
  return eventMessageType?.value;
}

String? eventMessageTypeToJson(enums.EventMessageType eventMessageType) {
  return eventMessageType.value;
}

enums.EventMessageType eventMessageTypeFromJson(Object? eventMessageType, [enums.EventMessageType? defaultValue]) {
  return enums.EventMessageType.values.firstWhereOrNull((e) => e.value == eventMessageType) ??
      defaultValue ??
      enums.EventMessageType.swaggerGeneratedUnknown;
}

enums.EventMessageType? eventMessageTypeNullableFromJson(
  Object? eventMessageType, [
  enums.EventMessageType? defaultValue,
]) {
  if (eventMessageType == null) {
    return null;
  }
  return enums.EventMessageType.values.firstWhereOrNull((e) => e.value == eventMessageType) ?? defaultValue;
}

String eventMessageTypeExplodedListToJson(List<enums.EventMessageType>? eventMessageType) {
  return eventMessageType?.map((e) => e.value!).join(',') ?? '';
}

List<String> eventMessageTypeListToJson(List<enums.EventMessageType>? eventMessageType) {
  if (eventMessageType == null) {
    return [];
  }

  return eventMessageType.map((e) => e.value!).toList();
}

List<enums.EventMessageType> eventMessageTypeListFromJson(
  List? eventMessageType, [
  List<enums.EventMessageType>? defaultValue,
]) {
  if (eventMessageType == null) {
    return defaultValue ?? [];
  }

  return eventMessageType.map((e) => eventMessageTypeFromJson(e.toString())).toList();
}

List<enums.EventMessageType>? eventMessageTypeNullableListFromJson(
  List? eventMessageType, [
  List<enums.EventMessageType>? defaultValue,
]) {
  if (eventMessageType == null) {
    return defaultValue;
  }

  return eventMessageType.map((e) => eventMessageTypeFromJson(e.toString())).toList();
}

String? extractionStatusOcrNullableToJson(enums.ExtractionStatusOcr? extractionStatusOcr) {
  return extractionStatusOcr?.value;
}

String? extractionStatusOcrToJson(enums.ExtractionStatusOcr extractionStatusOcr) {
  return extractionStatusOcr.value;
}

enums.ExtractionStatusOcr extractionStatusOcrFromJson(
  Object? extractionStatusOcr, [
  enums.ExtractionStatusOcr? defaultValue,
]) {
  return enums.ExtractionStatusOcr.values.firstWhereOrNull((e) => e.value == extractionStatusOcr) ??
      defaultValue ??
      enums.ExtractionStatusOcr.swaggerGeneratedUnknown;
}

enums.ExtractionStatusOcr? extractionStatusOcrNullableFromJson(
  Object? extractionStatusOcr, [
  enums.ExtractionStatusOcr? defaultValue,
]) {
  if (extractionStatusOcr == null) {
    return null;
  }
  return enums.ExtractionStatusOcr.values.firstWhereOrNull((e) => e.value == extractionStatusOcr) ?? defaultValue;
}

String extractionStatusOcrExplodedListToJson(List<enums.ExtractionStatusOcr>? extractionStatusOcr) {
  return extractionStatusOcr?.map((e) => e.value!).join(',') ?? '';
}

List<String> extractionStatusOcrListToJson(List<enums.ExtractionStatusOcr>? extractionStatusOcr) {
  if (extractionStatusOcr == null) {
    return [];
  }

  return extractionStatusOcr.map((e) => e.value!).toList();
}

List<enums.ExtractionStatusOcr> extractionStatusOcrListFromJson(
  List? extractionStatusOcr, [
  List<enums.ExtractionStatusOcr>? defaultValue,
]) {
  if (extractionStatusOcr == null) {
    return defaultValue ?? [];
  }

  return extractionStatusOcr.map((e) => extractionStatusOcrFromJson(e.toString())).toList();
}

List<enums.ExtractionStatusOcr>? extractionStatusOcrNullableListFromJson(
  List? extractionStatusOcr, [
  List<enums.ExtractionStatusOcr>? defaultValue,
]) {
  if (extractionStatusOcr == null) {
    return defaultValue;
  }

  return extractionStatusOcr.map((e) => extractionStatusOcrFromJson(e.toString())).toList();
}

String? feedModeNullableToJson(enums.FeedMode? feedMode) {
  return feedMode?.value;
}

String? feedModeToJson(enums.FeedMode feedMode) {
  return feedMode.value;
}

enums.FeedMode feedModeFromJson(Object? feedMode, [enums.FeedMode? defaultValue]) {
  return enums.FeedMode.values.firstWhereOrNull((e) => e.value == feedMode) ??
      defaultValue ??
      enums.FeedMode.swaggerGeneratedUnknown;
}

enums.FeedMode? feedModeNullableFromJson(Object? feedMode, [enums.FeedMode? defaultValue]) {
  if (feedMode == null) {
    return null;
  }
  return enums.FeedMode.values.firstWhereOrNull((e) => e.value == feedMode) ?? defaultValue;
}

String feedModeExplodedListToJson(List<enums.FeedMode>? feedMode) {
  return feedMode?.map((e) => e.value!).join(',') ?? '';
}

List<String> feedModeListToJson(List<enums.FeedMode>? feedMode) {
  if (feedMode == null) {
    return [];
  }

  return feedMode.map((e) => e.value!).toList();
}

List<enums.FeedMode> feedModeListFromJson(List? feedMode, [List<enums.FeedMode>? defaultValue]) {
  if (feedMode == null) {
    return defaultValue ?? [];
  }

  return feedMode.map((e) => feedModeFromJson(e.toString())).toList();
}

List<enums.FeedMode>? feedModeNullableListFromJson(List? feedMode, [List<enums.FeedMode>? defaultValue]) {
  if (feedMode == null) {
    return defaultValue;
  }

  return feedMode.map((e) => feedModeFromJson(e.toString())).toList();
}

String? groupMyRoleNullableToJson(enums.GroupMyRole? groupMyRole) {
  return groupMyRole?.value;
}

String? groupMyRoleToJson(enums.GroupMyRole groupMyRole) {
  return groupMyRole.value;
}

enums.GroupMyRole groupMyRoleFromJson(Object? groupMyRole, [enums.GroupMyRole? defaultValue]) {
  return enums.GroupMyRole.values.firstWhereOrNull((e) => e.value == groupMyRole) ??
      defaultValue ??
      enums.GroupMyRole.swaggerGeneratedUnknown;
}

enums.GroupMyRole? groupMyRoleNullableFromJson(Object? groupMyRole, [enums.GroupMyRole? defaultValue]) {
  if (groupMyRole == null) {
    return null;
  }
  return enums.GroupMyRole.values.firstWhereOrNull((e) => e.value == groupMyRole) ?? defaultValue;
}

String groupMyRoleExplodedListToJson(List<enums.GroupMyRole>? groupMyRole) {
  return groupMyRole?.map((e) => e.value!).join(',') ?? '';
}

List<String> groupMyRoleListToJson(List<enums.GroupMyRole>? groupMyRole) {
  if (groupMyRole == null) {
    return [];
  }

  return groupMyRole.map((e) => e.value!).toList();
}

List<enums.GroupMyRole> groupMyRoleListFromJson(List? groupMyRole, [List<enums.GroupMyRole>? defaultValue]) {
  if (groupMyRole == null) {
    return defaultValue ?? [];
  }

  return groupMyRole.map((e) => groupMyRoleFromJson(e.toString())).toList();
}

List<enums.GroupMyRole>? groupMyRoleNullableListFromJson(List? groupMyRole, [List<enums.GroupMyRole>? defaultValue]) {
  if (groupMyRole == null) {
    return defaultValue;
  }

  return groupMyRole.map((e) => groupMyRoleFromJson(e.toString())).toList();
}

String? healthStatusStorageNullableToJson(enums.HealthStatusStorage? healthStatusStorage) {
  return healthStatusStorage?.value;
}

String? healthStatusStorageToJson(enums.HealthStatusStorage healthStatusStorage) {
  return healthStatusStorage.value;
}

enums.HealthStatusStorage healthStatusStorageFromJson(
  Object? healthStatusStorage, [
  enums.HealthStatusStorage? defaultValue,
]) {
  return enums.HealthStatusStorage.values.firstWhereOrNull((e) => e.value == healthStatusStorage) ??
      defaultValue ??
      enums.HealthStatusStorage.swaggerGeneratedUnknown;
}

enums.HealthStatusStorage? healthStatusStorageNullableFromJson(
  Object? healthStatusStorage, [
  enums.HealthStatusStorage? defaultValue,
]) {
  if (healthStatusStorage == null) {
    return null;
  }
  return enums.HealthStatusStorage.values.firstWhereOrNull((e) => e.value == healthStatusStorage) ?? defaultValue;
}

String healthStatusStorageExplodedListToJson(List<enums.HealthStatusStorage>? healthStatusStorage) {
  return healthStatusStorage?.map((e) => e.value!).join(',') ?? '';
}

List<String> healthStatusStorageListToJson(List<enums.HealthStatusStorage>? healthStatusStorage) {
  if (healthStatusStorage == null) {
    return [];
  }

  return healthStatusStorage.map((e) => e.value!).toList();
}

List<enums.HealthStatusStorage> healthStatusStorageListFromJson(
  List? healthStatusStorage, [
  List<enums.HealthStatusStorage>? defaultValue,
]) {
  if (healthStatusStorage == null) {
    return defaultValue ?? [];
  }

  return healthStatusStorage.map((e) => healthStatusStorageFromJson(e.toString())).toList();
}

List<enums.HealthStatusStorage>? healthStatusStorageNullableListFromJson(
  List? healthStatusStorage, [
  List<enums.HealthStatusStorage>? defaultValue,
]) {
  if (healthStatusStorage == null) {
    return defaultValue;
  }

  return healthStatusStorage.map((e) => healthStatusStorageFromJson(e.toString())).toList();
}

String? incomingFederatedShareStateNullableToJson(enums.IncomingFederatedShareState? incomingFederatedShareState) {
  return incomingFederatedShareState?.value;
}

String? incomingFederatedShareStateToJson(enums.IncomingFederatedShareState incomingFederatedShareState) {
  return incomingFederatedShareState.value;
}

enums.IncomingFederatedShareState incomingFederatedShareStateFromJson(
  Object? incomingFederatedShareState, [
  enums.IncomingFederatedShareState? defaultValue,
]) {
  return enums.IncomingFederatedShareState.values.firstWhereOrNull((e) => e.value == incomingFederatedShareState) ??
      defaultValue ??
      enums.IncomingFederatedShareState.swaggerGeneratedUnknown;
}

enums.IncomingFederatedShareState? incomingFederatedShareStateNullableFromJson(
  Object? incomingFederatedShareState, [
  enums.IncomingFederatedShareState? defaultValue,
]) {
  if (incomingFederatedShareState == null) {
    return null;
  }
  return enums.IncomingFederatedShareState.values.firstWhereOrNull((e) => e.value == incomingFederatedShareState) ??
      defaultValue;
}

String incomingFederatedShareStateExplodedListToJson(
  List<enums.IncomingFederatedShareState>? incomingFederatedShareState,
) {
  return incomingFederatedShareState?.map((e) => e.value!).join(',') ?? '';
}

List<String> incomingFederatedShareStateListToJson(
  List<enums.IncomingFederatedShareState>? incomingFederatedShareState,
) {
  if (incomingFederatedShareState == null) {
    return [];
  }

  return incomingFederatedShareState.map((e) => e.value!).toList();
}

List<enums.IncomingFederatedShareState> incomingFederatedShareStateListFromJson(
  List? incomingFederatedShareState, [
  List<enums.IncomingFederatedShareState>? defaultValue,
]) {
  if (incomingFederatedShareState == null) {
    return defaultValue ?? [];
  }

  return incomingFederatedShareState.map((e) => incomingFederatedShareStateFromJson(e.toString())).toList();
}

List<enums.IncomingFederatedShareState>? incomingFederatedShareStateNullableListFromJson(
  List? incomingFederatedShareState, [
  List<enums.IncomingFederatedShareState>? defaultValue,
]) {
  if (incomingFederatedShareState == null) {
    return defaultValue;
  }

  return incomingFederatedShareState.map((e) => incomingFederatedShareStateFromJson(e.toString())).toList();
}

String? incomingShareStateNullableToJson(enums.IncomingShareState? incomingShareState) {
  return incomingShareState?.value;
}

String? incomingShareStateToJson(enums.IncomingShareState incomingShareState) {
  return incomingShareState.value;
}

enums.IncomingShareState incomingShareStateFromJson(
  Object? incomingShareState, [
  enums.IncomingShareState? defaultValue,
]) {
  return enums.IncomingShareState.values.firstWhereOrNull((e) => e.value == incomingShareState) ??
      defaultValue ??
      enums.IncomingShareState.swaggerGeneratedUnknown;
}

enums.IncomingShareState? incomingShareStateNullableFromJson(
  Object? incomingShareState, [
  enums.IncomingShareState? defaultValue,
]) {
  if (incomingShareState == null) {
    return null;
  }
  return enums.IncomingShareState.values.firstWhereOrNull((e) => e.value == incomingShareState) ?? defaultValue;
}

String incomingShareStateExplodedListToJson(List<enums.IncomingShareState>? incomingShareState) {
  return incomingShareState?.map((e) => e.value!).join(',') ?? '';
}

List<String> incomingShareStateListToJson(List<enums.IncomingShareState>? incomingShareState) {
  if (incomingShareState == null) {
    return [];
  }

  return incomingShareState.map((e) => e.value!).toList();
}

List<enums.IncomingShareState> incomingShareStateListFromJson(
  List? incomingShareState, [
  List<enums.IncomingShareState>? defaultValue,
]) {
  if (incomingShareState == null) {
    return defaultValue ?? [];
  }

  return incomingShareState.map((e) => incomingShareStateFromJson(e.toString())).toList();
}

List<enums.IncomingShareState>? incomingShareStateNullableListFromJson(
  List? incomingShareState, [
  List<enums.IncomingShareState>? defaultValue,
]) {
  if (incomingShareState == null) {
    return defaultValue;
  }

  return incomingShareState.map((e) => incomingShareStateFromJson(e.toString())).toList();
}

String? liveTransferDirectionNullableToJson(enums.LiveTransferDirection? liveTransferDirection) {
  return liveTransferDirection?.value;
}

String? liveTransferDirectionToJson(enums.LiveTransferDirection liveTransferDirection) {
  return liveTransferDirection.value;
}

enums.LiveTransferDirection liveTransferDirectionFromJson(
  Object? liveTransferDirection, [
  enums.LiveTransferDirection? defaultValue,
]) {
  return enums.LiveTransferDirection.values.firstWhereOrNull((e) => e.value == liveTransferDirection) ??
      defaultValue ??
      enums.LiveTransferDirection.swaggerGeneratedUnknown;
}

enums.LiveTransferDirection? liveTransferDirectionNullableFromJson(
  Object? liveTransferDirection, [
  enums.LiveTransferDirection? defaultValue,
]) {
  if (liveTransferDirection == null) {
    return null;
  }
  return enums.LiveTransferDirection.values.firstWhereOrNull((e) => e.value == liveTransferDirection) ?? defaultValue;
}

String liveTransferDirectionExplodedListToJson(List<enums.LiveTransferDirection>? liveTransferDirection) {
  return liveTransferDirection?.map((e) => e.value!).join(',') ?? '';
}

List<String> liveTransferDirectionListToJson(List<enums.LiveTransferDirection>? liveTransferDirection) {
  if (liveTransferDirection == null) {
    return [];
  }

  return liveTransferDirection.map((e) => e.value!).toList();
}

List<enums.LiveTransferDirection> liveTransferDirectionListFromJson(
  List? liveTransferDirection, [
  List<enums.LiveTransferDirection>? defaultValue,
]) {
  if (liveTransferDirection == null) {
    return defaultValue ?? [];
  }

  return liveTransferDirection.map((e) => liveTransferDirectionFromJson(e.toString())).toList();
}

List<enums.LiveTransferDirection>? liveTransferDirectionNullableListFromJson(
  List? liveTransferDirection, [
  List<enums.LiveTransferDirection>? defaultValue,
]) {
  if (liveTransferDirection == null) {
    return defaultValue;
  }

  return liveTransferDirection.map((e) => liveTransferDirectionFromJson(e.toString())).toList();
}

String? logEntryKindNullableToJson(enums.LogEntryKind? logEntryKind) {
  return logEntryKind?.value;
}

String? logEntryKindToJson(enums.LogEntryKind logEntryKind) {
  return logEntryKind.value;
}

enums.LogEntryKind logEntryKindFromJson(Object? logEntryKind, [enums.LogEntryKind? defaultValue]) {
  return enums.LogEntryKind.values.firstWhereOrNull((e) => e.value == logEntryKind) ??
      defaultValue ??
      enums.LogEntryKind.swaggerGeneratedUnknown;
}

enums.LogEntryKind? logEntryKindNullableFromJson(Object? logEntryKind, [enums.LogEntryKind? defaultValue]) {
  if (logEntryKind == null) {
    return null;
  }
  return enums.LogEntryKind.values.firstWhereOrNull((e) => e.value == logEntryKind) ?? defaultValue;
}

String logEntryKindExplodedListToJson(List<enums.LogEntryKind>? logEntryKind) {
  return logEntryKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> logEntryKindListToJson(List<enums.LogEntryKind>? logEntryKind) {
  if (logEntryKind == null) {
    return [];
  }

  return logEntryKind.map((e) => e.value!).toList();
}

List<enums.LogEntryKind> logEntryKindListFromJson(List? logEntryKind, [List<enums.LogEntryKind>? defaultValue]) {
  if (logEntryKind == null) {
    return defaultValue ?? [];
  }

  return logEntryKind.map((e) => logEntryKindFromJson(e.toString())).toList();
}

List<enums.LogEntryKind>? logEntryKindNullableListFromJson(
  List? logEntryKind, [
  List<enums.LogEntryKind>? defaultValue,
]) {
  if (logEntryKind == null) {
    return defaultValue;
  }

  return logEntryKind.map((e) => logEntryKindFromJson(e.toString())).toList();
}

String? logEntryStatusNullableToJson(enums.LogEntryStatus? logEntryStatus) {
  return logEntryStatus?.value;
}

String? logEntryStatusToJson(enums.LogEntryStatus logEntryStatus) {
  return logEntryStatus.value;
}

enums.LogEntryStatus logEntryStatusFromJson(Object? logEntryStatus, [enums.LogEntryStatus? defaultValue]) {
  return enums.LogEntryStatus.values.firstWhereOrNull((e) => e.value == logEntryStatus) ??
      defaultValue ??
      enums.LogEntryStatus.swaggerGeneratedUnknown;
}

enums.LogEntryStatus? logEntryStatusNullableFromJson(Object? logEntryStatus, [enums.LogEntryStatus? defaultValue]) {
  if (logEntryStatus == null) {
    return null;
  }
  return enums.LogEntryStatus.values.firstWhereOrNull((e) => e.value == logEntryStatus) ?? defaultValue;
}

String logEntryStatusExplodedListToJson(List<enums.LogEntryStatus>? logEntryStatus) {
  return logEntryStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> logEntryStatusListToJson(List<enums.LogEntryStatus>? logEntryStatus) {
  if (logEntryStatus == null) {
    return [];
  }

  return logEntryStatus.map((e) => e.value!).toList();
}

List<enums.LogEntryStatus> logEntryStatusListFromJson(
  List? logEntryStatus, [
  List<enums.LogEntryStatus>? defaultValue,
]) {
  if (logEntryStatus == null) {
    return defaultValue ?? [];
  }

  return logEntryStatus.map((e) => logEntryStatusFromJson(e.toString())).toList();
}

List<enums.LogEntryStatus>? logEntryStatusNullableListFromJson(
  List? logEntryStatus, [
  List<enums.LogEntryStatus>? defaultValue,
]) {
  if (logEntryStatus == null) {
    return defaultValue;
  }

  return logEntryStatus.map((e) => logEntryStatusFromJson(e.toString())).toList();
}

String? loginRequestResolutionNullableToJson(enums.LoginRequestResolution? loginRequestResolution) {
  return loginRequestResolution?.value;
}

String? loginRequestResolutionToJson(enums.LoginRequestResolution loginRequestResolution) {
  return loginRequestResolution.value;
}

enums.LoginRequestResolution loginRequestResolutionFromJson(
  Object? loginRequestResolution, [
  enums.LoginRequestResolution? defaultValue,
]) {
  return enums.LoginRequestResolution.values.firstWhereOrNull((e) => e.value == loginRequestResolution) ??
      defaultValue ??
      enums.LoginRequestResolution.swaggerGeneratedUnknown;
}

enums.LoginRequestResolution? loginRequestResolutionNullableFromJson(
  Object? loginRequestResolution, [
  enums.LoginRequestResolution? defaultValue,
]) {
  if (loginRequestResolution == null) {
    return null;
  }
  return enums.LoginRequestResolution.values.firstWhereOrNull((e) => e.value == loginRequestResolution) ?? defaultValue;
}

String loginRequestResolutionExplodedListToJson(List<enums.LoginRequestResolution>? loginRequestResolution) {
  return loginRequestResolution?.map((e) => e.value!).join(',') ?? '';
}

List<String> loginRequestResolutionListToJson(List<enums.LoginRequestResolution>? loginRequestResolution) {
  if (loginRequestResolution == null) {
    return [];
  }

  return loginRequestResolution.map((e) => e.value!).toList();
}

List<enums.LoginRequestResolution> loginRequestResolutionListFromJson(
  List? loginRequestResolution, [
  List<enums.LoginRequestResolution>? defaultValue,
]) {
  if (loginRequestResolution == null) {
    return defaultValue ?? [];
  }

  return loginRequestResolution.map((e) => loginRequestResolutionFromJson(e.toString())).toList();
}

List<enums.LoginRequestResolution>? loginRequestResolutionNullableListFromJson(
  List? loginRequestResolution, [
  List<enums.LoginRequestResolution>? defaultValue,
]) {
  if (loginRequestResolution == null) {
    return defaultValue;
  }

  return loginRequestResolution.map((e) => loginRequestResolutionFromJson(e.toString())).toList();
}

String? memberRoleNullableToJson(enums.MemberRole? memberRole) {
  return memberRole?.value;
}

String? memberRoleToJson(enums.MemberRole memberRole) {
  return memberRole.value;
}

enums.MemberRole memberRoleFromJson(Object? memberRole, [enums.MemberRole? defaultValue]) {
  return enums.MemberRole.values.firstWhereOrNull((e) => e.value == memberRole) ??
      defaultValue ??
      enums.MemberRole.swaggerGeneratedUnknown;
}

enums.MemberRole? memberRoleNullableFromJson(Object? memberRole, [enums.MemberRole? defaultValue]) {
  if (memberRole == null) {
    return null;
  }
  return enums.MemberRole.values.firstWhereOrNull((e) => e.value == memberRole) ?? defaultValue;
}

String memberRoleExplodedListToJson(List<enums.MemberRole>? memberRole) {
  return memberRole?.map((e) => e.value!).join(',') ?? '';
}

List<String> memberRoleListToJson(List<enums.MemberRole>? memberRole) {
  if (memberRole == null) {
    return [];
  }

  return memberRole.map((e) => e.value!).toList();
}

List<enums.MemberRole> memberRoleListFromJson(List? memberRole, [List<enums.MemberRole>? defaultValue]) {
  if (memberRole == null) {
    return defaultValue ?? [];
  }

  return memberRole.map((e) => memberRoleFromJson(e.toString())).toList();
}

List<enums.MemberRole>? memberRoleNullableListFromJson(List? memberRole, [List<enums.MemberRole>? defaultValue]) {
  if (memberRole == null) {
    return defaultValue;
  }

  return memberRole.map((e) => memberRoleFromJson(e.toString())).toList();
}

String? mountKindNullableToJson(enums.MountKind? mountKind) {
  return mountKind?.value;
}

String? mountKindToJson(enums.MountKind mountKind) {
  return mountKind.value;
}

enums.MountKind mountKindFromJson(Object? mountKind, [enums.MountKind? defaultValue]) {
  return enums.MountKind.values.firstWhereOrNull((e) => e.value == mountKind) ??
      defaultValue ??
      enums.MountKind.swaggerGeneratedUnknown;
}

enums.MountKind? mountKindNullableFromJson(Object? mountKind, [enums.MountKind? defaultValue]) {
  if (mountKind == null) {
    return null;
  }
  return enums.MountKind.values.firstWhereOrNull((e) => e.value == mountKind) ?? defaultValue;
}

String mountKindExplodedListToJson(List<enums.MountKind>? mountKind) {
  return mountKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> mountKindListToJson(List<enums.MountKind>? mountKind) {
  if (mountKind == null) {
    return [];
  }

  return mountKind.map((e) => e.value!).toList();
}

List<enums.MountKind> mountKindListFromJson(List? mountKind, [List<enums.MountKind>? defaultValue]) {
  if (mountKind == null) {
    return defaultValue ?? [];
  }

  return mountKind.map((e) => mountKindFromJson(e.toString())).toList();
}

List<enums.MountKind>? mountKindNullableListFromJson(List? mountKind, [List<enums.MountKind>? defaultValue]) {
  if (mountKind == null) {
    return defaultValue;
  }

  return mountKind.map((e) => mountKindFromJson(e.toString())).toList();
}

String? newCalendarShareAccessNullableToJson(enums.NewCalendarShareAccess? newCalendarShareAccess) {
  return newCalendarShareAccess?.value;
}

String? newCalendarShareAccessToJson(enums.NewCalendarShareAccess newCalendarShareAccess) {
  return newCalendarShareAccess.value;
}

enums.NewCalendarShareAccess newCalendarShareAccessFromJson(
  Object? newCalendarShareAccess, [
  enums.NewCalendarShareAccess? defaultValue,
]) {
  return enums.NewCalendarShareAccess.values.firstWhereOrNull((e) => e.value == newCalendarShareAccess) ??
      defaultValue ??
      enums.NewCalendarShareAccess.swaggerGeneratedUnknown;
}

enums.NewCalendarShareAccess? newCalendarShareAccessNullableFromJson(
  Object? newCalendarShareAccess, [
  enums.NewCalendarShareAccess? defaultValue,
]) {
  if (newCalendarShareAccess == null) {
    return null;
  }
  return enums.NewCalendarShareAccess.values.firstWhereOrNull((e) => e.value == newCalendarShareAccess) ?? defaultValue;
}

String newCalendarShareAccessExplodedListToJson(List<enums.NewCalendarShareAccess>? newCalendarShareAccess) {
  return newCalendarShareAccess?.map((e) => e.value!).join(',') ?? '';
}

List<String> newCalendarShareAccessListToJson(List<enums.NewCalendarShareAccess>? newCalendarShareAccess) {
  if (newCalendarShareAccess == null) {
    return [];
  }

  return newCalendarShareAccess.map((e) => e.value!).toList();
}

List<enums.NewCalendarShareAccess> newCalendarShareAccessListFromJson(
  List? newCalendarShareAccess, [
  List<enums.NewCalendarShareAccess>? defaultValue,
]) {
  if (newCalendarShareAccess == null) {
    return defaultValue ?? [];
  }

  return newCalendarShareAccess.map((e) => newCalendarShareAccessFromJson(e.toString())).toList();
}

List<enums.NewCalendarShareAccess>? newCalendarShareAccessNullableListFromJson(
  List? newCalendarShareAccess, [
  List<enums.NewCalendarShareAccess>? defaultValue,
]) {
  if (newCalendarShareAccess == null) {
    return defaultValue;
  }

  return newCalendarShareAccess.map((e) => newCalendarShareAccessFromJson(e.toString())).toList();
}

String? newCalendarShareRecipientKindNullableToJson(
  enums.NewCalendarShareRecipientKind? newCalendarShareRecipientKind,
) {
  return newCalendarShareRecipientKind?.value;
}

String? newCalendarShareRecipientKindToJson(enums.NewCalendarShareRecipientKind newCalendarShareRecipientKind) {
  return newCalendarShareRecipientKind.value;
}

enums.NewCalendarShareRecipientKind newCalendarShareRecipientKindFromJson(
  Object? newCalendarShareRecipientKind, [
  enums.NewCalendarShareRecipientKind? defaultValue,
]) {
  return enums.NewCalendarShareRecipientKind.values.firstWhereOrNull((e) => e.value == newCalendarShareRecipientKind) ??
      defaultValue ??
      enums.NewCalendarShareRecipientKind.swaggerGeneratedUnknown;
}

enums.NewCalendarShareRecipientKind? newCalendarShareRecipientKindNullableFromJson(
  Object? newCalendarShareRecipientKind, [
  enums.NewCalendarShareRecipientKind? defaultValue,
]) {
  if (newCalendarShareRecipientKind == null) {
    return null;
  }
  return enums.NewCalendarShareRecipientKind.values.firstWhereOrNull((e) => e.value == newCalendarShareRecipientKind) ??
      defaultValue;
}

String newCalendarShareRecipientKindExplodedListToJson(
  List<enums.NewCalendarShareRecipientKind>? newCalendarShareRecipientKind,
) {
  return newCalendarShareRecipientKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> newCalendarShareRecipientKindListToJson(
  List<enums.NewCalendarShareRecipientKind>? newCalendarShareRecipientKind,
) {
  if (newCalendarShareRecipientKind == null) {
    return [];
  }

  return newCalendarShareRecipientKind.map((e) => e.value!).toList();
}

List<enums.NewCalendarShareRecipientKind> newCalendarShareRecipientKindListFromJson(
  List? newCalendarShareRecipientKind, [
  List<enums.NewCalendarShareRecipientKind>? defaultValue,
]) {
  if (newCalendarShareRecipientKind == null) {
    return defaultValue ?? [];
  }

  return newCalendarShareRecipientKind.map((e) => newCalendarShareRecipientKindFromJson(e.toString())).toList();
}

List<enums.NewCalendarShareRecipientKind>? newCalendarShareRecipientKindNullableListFromJson(
  List? newCalendarShareRecipientKind, [
  List<enums.NewCalendarShareRecipientKind>? defaultValue,
]) {
  if (newCalendarShareRecipientKind == null) {
    return defaultValue;
  }

  return newCalendarShareRecipientKind.map((e) => newCalendarShareRecipientKindFromJson(e.toString())).toList();
}

String? newFeedModeNullableToJson(enums.NewFeedMode? newFeedMode) {
  return newFeedMode?.value;
}

String? newFeedModeToJson(enums.NewFeedMode newFeedMode) {
  return newFeedMode.value;
}

enums.NewFeedMode newFeedModeFromJson(Object? newFeedMode, [enums.NewFeedMode? defaultValue]) {
  return enums.NewFeedMode.values.firstWhereOrNull((e) => e.value == newFeedMode) ??
      defaultValue ??
      enums.NewFeedMode.swaggerGeneratedUnknown;
}

enums.NewFeedMode? newFeedModeNullableFromJson(Object? newFeedMode, [enums.NewFeedMode? defaultValue]) {
  if (newFeedMode == null) {
    return null;
  }
  return enums.NewFeedMode.values.firstWhereOrNull((e) => e.value == newFeedMode) ?? defaultValue;
}

String newFeedModeExplodedListToJson(List<enums.NewFeedMode>? newFeedMode) {
  return newFeedMode?.map((e) => e.value!).join(',') ?? '';
}

List<String> newFeedModeListToJson(List<enums.NewFeedMode>? newFeedMode) {
  if (newFeedMode == null) {
    return [];
  }

  return newFeedMode.map((e) => e.value!).toList();
}

List<enums.NewFeedMode> newFeedModeListFromJson(List? newFeedMode, [List<enums.NewFeedMode>? defaultValue]) {
  if (newFeedMode == null) {
    return defaultValue ?? [];
  }

  return newFeedMode.map((e) => newFeedModeFromJson(e.toString())).toList();
}

List<enums.NewFeedMode>? newFeedModeNullableListFromJson(List? newFeedMode, [List<enums.NewFeedMode>? defaultValue]) {
  if (newFeedMode == null) {
    return defaultValue;
  }

  return newFeedMode.map((e) => newFeedModeFromJson(e.toString())).toList();
}

String? newMemberRoleNullableToJson(enums.NewMemberRole? newMemberRole) {
  return newMemberRole?.value;
}

String? newMemberRoleToJson(enums.NewMemberRole newMemberRole) {
  return newMemberRole.value;
}

enums.NewMemberRole newMemberRoleFromJson(Object? newMemberRole, [enums.NewMemberRole? defaultValue]) {
  return enums.NewMemberRole.values.firstWhereOrNull((e) => e.value == newMemberRole) ??
      defaultValue ??
      enums.NewMemberRole.swaggerGeneratedUnknown;
}

enums.NewMemberRole? newMemberRoleNullableFromJson(Object? newMemberRole, [enums.NewMemberRole? defaultValue]) {
  if (newMemberRole == null) {
    return null;
  }
  return enums.NewMemberRole.values.firstWhereOrNull((e) => e.value == newMemberRole) ?? defaultValue;
}

String newMemberRoleExplodedListToJson(List<enums.NewMemberRole>? newMemberRole) {
  return newMemberRole?.map((e) => e.value!).join(',') ?? '';
}

List<String> newMemberRoleListToJson(List<enums.NewMemberRole>? newMemberRole) {
  if (newMemberRole == null) {
    return [];
  }

  return newMemberRole.map((e) => e.value!).toList();
}

List<enums.NewMemberRole> newMemberRoleListFromJson(List? newMemberRole, [List<enums.NewMemberRole>? defaultValue]) {
  if (newMemberRole == null) {
    return defaultValue ?? [];
  }

  return newMemberRole.map((e) => newMemberRoleFromJson(e.toString())).toList();
}

List<enums.NewMemberRole>? newMemberRoleNullableListFromJson(
  List? newMemberRole, [
  List<enums.NewMemberRole>? defaultValue,
]) {
  if (newMemberRole == null) {
    return defaultValue;
  }

  return newMemberRole.map((e) => newMemberRoleFromJson(e.toString())).toList();
}

String? newUserRoleNullableToJson(enums.NewUserRole? newUserRole) {
  return newUserRole?.value;
}

String? newUserRoleToJson(enums.NewUserRole newUserRole) {
  return newUserRole.value;
}

enums.NewUserRole newUserRoleFromJson(Object? newUserRole, [enums.NewUserRole? defaultValue]) {
  return enums.NewUserRole.values.firstWhereOrNull((e) => e.value == newUserRole) ??
      defaultValue ??
      enums.NewUserRole.swaggerGeneratedUnknown;
}

enums.NewUserRole? newUserRoleNullableFromJson(Object? newUserRole, [enums.NewUserRole? defaultValue]) {
  if (newUserRole == null) {
    return null;
  }
  return enums.NewUserRole.values.firstWhereOrNull((e) => e.value == newUserRole) ?? defaultValue;
}

String newUserRoleExplodedListToJson(List<enums.NewUserRole>? newUserRole) {
  return newUserRole?.map((e) => e.value!).join(',') ?? '';
}

List<String> newUserRoleListToJson(List<enums.NewUserRole>? newUserRole) {
  if (newUserRole == null) {
    return [];
  }

  return newUserRole.map((e) => e.value!).toList();
}

List<enums.NewUserRole> newUserRoleListFromJson(List? newUserRole, [List<enums.NewUserRole>? defaultValue]) {
  if (newUserRole == null) {
    return defaultValue ?? [];
  }

  return newUserRole.map((e) => newUserRoleFromJson(e.toString())).toList();
}

List<enums.NewUserRole>? newUserRoleNullableListFromJson(List? newUserRole, [List<enums.NewUserRole>? defaultValue]) {
  if (newUserRole == null) {
    return defaultValue;
  }

  return newUserRole.map((e) => newUserRoleFromJson(e.toString())).toList();
}

String? notificationKindNullableToJson(enums.NotificationKind? notificationKind) {
  return notificationKind?.value;
}

String? notificationKindToJson(enums.NotificationKind notificationKind) {
  return notificationKind.value;
}

enums.NotificationKind notificationKindFromJson(Object? notificationKind, [enums.NotificationKind? defaultValue]) {
  return enums.NotificationKind.values.firstWhereOrNull((e) => e.value == notificationKind) ??
      defaultValue ??
      enums.NotificationKind.swaggerGeneratedUnknown;
}

enums.NotificationKind? notificationKindNullableFromJson(
  Object? notificationKind, [
  enums.NotificationKind? defaultValue,
]) {
  if (notificationKind == null) {
    return null;
  }
  return enums.NotificationKind.values.firstWhereOrNull((e) => e.value == notificationKind) ?? defaultValue;
}

String notificationKindExplodedListToJson(List<enums.NotificationKind>? notificationKind) {
  return notificationKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> notificationKindListToJson(List<enums.NotificationKind>? notificationKind) {
  if (notificationKind == null) {
    return [];
  }

  return notificationKind.map((e) => e.value!).toList();
}

List<enums.NotificationKind> notificationKindListFromJson(
  List? notificationKind, [
  List<enums.NotificationKind>? defaultValue,
]) {
  if (notificationKind == null) {
    return defaultValue ?? [];
  }

  return notificationKind.map((e) => notificationKindFromJson(e.toString())).toList();
}

List<enums.NotificationKind>? notificationKindNullableListFromJson(
  List? notificationKind, [
  List<enums.NotificationKind>? defaultValue,
]) {
  if (notificationKind == null) {
    return defaultValue;
  }

  return notificationKind.map((e) => notificationKindFromJson(e.toString())).toList();
}

String? outgoingShareStateNullableToJson(enums.OutgoingShareState? outgoingShareState) {
  return outgoingShareState?.value;
}

String? outgoingShareStateToJson(enums.OutgoingShareState outgoingShareState) {
  return outgoingShareState.value;
}

enums.OutgoingShareState outgoingShareStateFromJson(
  Object? outgoingShareState, [
  enums.OutgoingShareState? defaultValue,
]) {
  return enums.OutgoingShareState.values.firstWhereOrNull((e) => e.value == outgoingShareState) ??
      defaultValue ??
      enums.OutgoingShareState.swaggerGeneratedUnknown;
}

enums.OutgoingShareState? outgoingShareStateNullableFromJson(
  Object? outgoingShareState, [
  enums.OutgoingShareState? defaultValue,
]) {
  if (outgoingShareState == null) {
    return null;
  }
  return enums.OutgoingShareState.values.firstWhereOrNull((e) => e.value == outgoingShareState) ?? defaultValue;
}

String outgoingShareStateExplodedListToJson(List<enums.OutgoingShareState>? outgoingShareState) {
  return outgoingShareState?.map((e) => e.value!).join(',') ?? '';
}

List<String> outgoingShareStateListToJson(List<enums.OutgoingShareState>? outgoingShareState) {
  if (outgoingShareState == null) {
    return [];
  }

  return outgoingShareState.map((e) => e.value!).toList();
}

List<enums.OutgoingShareState> outgoingShareStateListFromJson(
  List? outgoingShareState, [
  List<enums.OutgoingShareState>? defaultValue,
]) {
  if (outgoingShareState == null) {
    return defaultValue ?? [];
  }

  return outgoingShareState.map((e) => outgoingShareStateFromJson(e.toString())).toList();
}

List<enums.OutgoingShareState>? outgoingShareStateNullableListFromJson(
  List? outgoingShareState, [
  List<enums.OutgoingShareState>? defaultValue,
]) {
  if (outgoingShareState == null) {
    return defaultValue;
  }

  return outgoingShareState.map((e) => outgoingShareStateFromJson(e.toString())).toList();
}

String? queryFilterKeyNullableToJson(enums.QueryFilterKey? queryFilterKey) {
  return queryFilterKey?.value;
}

String? queryFilterKeyToJson(enums.QueryFilterKey queryFilterKey) {
  return queryFilterKey.value;
}

enums.QueryFilterKey queryFilterKeyFromJson(Object? queryFilterKey, [enums.QueryFilterKey? defaultValue]) {
  return enums.QueryFilterKey.values.firstWhereOrNull((e) => e.value == queryFilterKey) ??
      defaultValue ??
      enums.QueryFilterKey.swaggerGeneratedUnknown;
}

enums.QueryFilterKey? queryFilterKeyNullableFromJson(Object? queryFilterKey, [enums.QueryFilterKey? defaultValue]) {
  if (queryFilterKey == null) {
    return null;
  }
  return enums.QueryFilterKey.values.firstWhereOrNull((e) => e.value == queryFilterKey) ?? defaultValue;
}

String queryFilterKeyExplodedListToJson(List<enums.QueryFilterKey>? queryFilterKey) {
  return queryFilterKey?.map((e) => e.value!).join(',') ?? '';
}

List<String> queryFilterKeyListToJson(List<enums.QueryFilterKey>? queryFilterKey) {
  if (queryFilterKey == null) {
    return [];
  }

  return queryFilterKey.map((e) => e.value!).toList();
}

List<enums.QueryFilterKey> queryFilterKeyListFromJson(
  List? queryFilterKey, [
  List<enums.QueryFilterKey>? defaultValue,
]) {
  if (queryFilterKey == null) {
    return defaultValue ?? [];
  }

  return queryFilterKey.map((e) => queryFilterKeyFromJson(e.toString())).toList();
}

List<enums.QueryFilterKey>? queryFilterKeyNullableListFromJson(
  List? queryFilterKey, [
  List<enums.QueryFilterKey>? defaultValue,
]) {
  if (queryFilterKey == null) {
    return defaultValue;
  }

  return queryFilterKey.map((e) => queryFilterKeyFromJson(e.toString())).toList();
}

String? queryFilterOpNullableToJson(enums.QueryFilterOp? queryFilterOp) {
  return queryFilterOp?.value;
}

String? queryFilterOpToJson(enums.QueryFilterOp queryFilterOp) {
  return queryFilterOp.value;
}

enums.QueryFilterOp queryFilterOpFromJson(Object? queryFilterOp, [enums.QueryFilterOp? defaultValue]) {
  return enums.QueryFilterOp.values.firstWhereOrNull((e) => e.value == queryFilterOp) ??
      defaultValue ??
      enums.QueryFilterOp.swaggerGeneratedUnknown;
}

enums.QueryFilterOp? queryFilterOpNullableFromJson(Object? queryFilterOp, [enums.QueryFilterOp? defaultValue]) {
  if (queryFilterOp == null) {
    return null;
  }
  return enums.QueryFilterOp.values.firstWhereOrNull((e) => e.value == queryFilterOp) ?? defaultValue;
}

String queryFilterOpExplodedListToJson(List<enums.QueryFilterOp>? queryFilterOp) {
  return queryFilterOp?.map((e) => e.value!).join(',') ?? '';
}

List<String> queryFilterOpListToJson(List<enums.QueryFilterOp>? queryFilterOp) {
  if (queryFilterOp == null) {
    return [];
  }

  return queryFilterOp.map((e) => e.value!).toList();
}

List<enums.QueryFilterOp> queryFilterOpListFromJson(List? queryFilterOp, [List<enums.QueryFilterOp>? defaultValue]) {
  if (queryFilterOp == null) {
    return defaultValue ?? [];
  }

  return queryFilterOp.map((e) => queryFilterOpFromJson(e.toString())).toList();
}

List<enums.QueryFilterOp>? queryFilterOpNullableListFromJson(
  List? queryFilterOp, [
  List<enums.QueryFilterOp>? defaultValue,
]) {
  if (queryFilterOp == null) {
    return defaultValue;
  }

  return queryFilterOp.map((e) => queryFilterOpFromJson(e.toString())).toList();
}

String? recipientKindNullableToJson(enums.RecipientKind? recipientKind) {
  return recipientKind?.value;
}

String? recipientKindToJson(enums.RecipientKind recipientKind) {
  return recipientKind.value;
}

enums.RecipientKind recipientKindFromJson(Object? recipientKind, [enums.RecipientKind? defaultValue]) {
  return enums.RecipientKind.values.firstWhereOrNull((e) => e.value == recipientKind) ??
      defaultValue ??
      enums.RecipientKind.swaggerGeneratedUnknown;
}

enums.RecipientKind? recipientKindNullableFromJson(Object? recipientKind, [enums.RecipientKind? defaultValue]) {
  if (recipientKind == null) {
    return null;
  }
  return enums.RecipientKind.values.firstWhereOrNull((e) => e.value == recipientKind) ?? defaultValue;
}

String recipientKindExplodedListToJson(List<enums.RecipientKind>? recipientKind) {
  return recipientKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> recipientKindListToJson(List<enums.RecipientKind>? recipientKind) {
  if (recipientKind == null) {
    return [];
  }

  return recipientKind.map((e) => e.value!).toList();
}

List<enums.RecipientKind> recipientKindListFromJson(List? recipientKind, [List<enums.RecipientKind>? defaultValue]) {
  if (recipientKind == null) {
    return defaultValue ?? [];
  }

  return recipientKind.map((e) => recipientKindFromJson(e.toString())).toList();
}

List<enums.RecipientKind>? recipientKindNullableListFromJson(
  List? recipientKind, [
  List<enums.RecipientKind>? defaultValue,
]) {
  if (recipientKind == null) {
    return defaultValue;
  }

  return recipientKind.map((e) => recipientKindFromJson(e.toString())).toList();
}

String? recipientRefKindNullableToJson(enums.RecipientRefKind? recipientRefKind) {
  return recipientRefKind?.value;
}

String? recipientRefKindToJson(enums.RecipientRefKind recipientRefKind) {
  return recipientRefKind.value;
}

enums.RecipientRefKind recipientRefKindFromJson(Object? recipientRefKind, [enums.RecipientRefKind? defaultValue]) {
  return enums.RecipientRefKind.values.firstWhereOrNull((e) => e.value == recipientRefKind) ??
      defaultValue ??
      enums.RecipientRefKind.swaggerGeneratedUnknown;
}

enums.RecipientRefKind? recipientRefKindNullableFromJson(
  Object? recipientRefKind, [
  enums.RecipientRefKind? defaultValue,
]) {
  if (recipientRefKind == null) {
    return null;
  }
  return enums.RecipientRefKind.values.firstWhereOrNull((e) => e.value == recipientRefKind) ?? defaultValue;
}

String recipientRefKindExplodedListToJson(List<enums.RecipientRefKind>? recipientRefKind) {
  return recipientRefKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> recipientRefKindListToJson(List<enums.RecipientRefKind>? recipientRefKind) {
  if (recipientRefKind == null) {
    return [];
  }

  return recipientRefKind.map((e) => e.value!).toList();
}

List<enums.RecipientRefKind> recipientRefKindListFromJson(
  List? recipientRefKind, [
  List<enums.RecipientRefKind>? defaultValue,
]) {
  if (recipientRefKind == null) {
    return defaultValue ?? [];
  }

  return recipientRefKind.map((e) => recipientRefKindFromJson(e.toString())).toList();
}

List<enums.RecipientRefKind>? recipientRefKindNullableListFromJson(
  List? recipientRefKind, [
  List<enums.RecipientRefKind>? defaultValue,
]) {
  if (recipientRefKind == null) {
    return defaultValue;
  }

  return recipientRefKind.map((e) => recipientRefKindFromJson(e.toString())).toList();
}

String? restoreRequestOnConflictNullableToJson(enums.RestoreRequestOnConflict? restoreRequestOnConflict) {
  return restoreRequestOnConflict?.value;
}

String? restoreRequestOnConflictToJson(enums.RestoreRequestOnConflict restoreRequestOnConflict) {
  return restoreRequestOnConflict.value;
}

enums.RestoreRequestOnConflict restoreRequestOnConflictFromJson(
  Object? restoreRequestOnConflict, [
  enums.RestoreRequestOnConflict? defaultValue,
]) {
  return enums.RestoreRequestOnConflict.values.firstWhereOrNull((e) => e.value == restoreRequestOnConflict) ??
      defaultValue ??
      enums.RestoreRequestOnConflict.swaggerGeneratedUnknown;
}

enums.RestoreRequestOnConflict? restoreRequestOnConflictNullableFromJson(
  Object? restoreRequestOnConflict, [
  enums.RestoreRequestOnConflict? defaultValue,
]) {
  if (restoreRequestOnConflict == null) {
    return null;
  }
  return enums.RestoreRequestOnConflict.values.firstWhereOrNull((e) => e.value == restoreRequestOnConflict) ??
      defaultValue;
}

String restoreRequestOnConflictExplodedListToJson(List<enums.RestoreRequestOnConflict>? restoreRequestOnConflict) {
  return restoreRequestOnConflict?.map((e) => e.value!).join(',') ?? '';
}

List<String> restoreRequestOnConflictListToJson(List<enums.RestoreRequestOnConflict>? restoreRequestOnConflict) {
  if (restoreRequestOnConflict == null) {
    return [];
  }

  return restoreRequestOnConflict.map((e) => e.value!).toList();
}

List<enums.RestoreRequestOnConflict> restoreRequestOnConflictListFromJson(
  List? restoreRequestOnConflict, [
  List<enums.RestoreRequestOnConflict>? defaultValue,
]) {
  if (restoreRequestOnConflict == null) {
    return defaultValue ?? [];
  }

  return restoreRequestOnConflict.map((e) => restoreRequestOnConflictFromJson(e.toString())).toList();
}

List<enums.RestoreRequestOnConflict>? restoreRequestOnConflictNullableListFromJson(
  List? restoreRequestOnConflict, [
  List<enums.RestoreRequestOnConflict>? defaultValue,
]) {
  if (restoreRequestOnConflict == null) {
    return defaultValue;
  }

  return restoreRequestOnConflict.map((e) => restoreRequestOnConflictFromJson(e.toString())).toList();
}

String? roleChangeRoleNullableToJson(enums.RoleChangeRole? roleChangeRole) {
  return roleChangeRole?.value;
}

String? roleChangeRoleToJson(enums.RoleChangeRole roleChangeRole) {
  return roleChangeRole.value;
}

enums.RoleChangeRole roleChangeRoleFromJson(Object? roleChangeRole, [enums.RoleChangeRole? defaultValue]) {
  return enums.RoleChangeRole.values.firstWhereOrNull((e) => e.value == roleChangeRole) ??
      defaultValue ??
      enums.RoleChangeRole.swaggerGeneratedUnknown;
}

enums.RoleChangeRole? roleChangeRoleNullableFromJson(Object? roleChangeRole, [enums.RoleChangeRole? defaultValue]) {
  if (roleChangeRole == null) {
    return null;
  }
  return enums.RoleChangeRole.values.firstWhereOrNull((e) => e.value == roleChangeRole) ?? defaultValue;
}

String roleChangeRoleExplodedListToJson(List<enums.RoleChangeRole>? roleChangeRole) {
  return roleChangeRole?.map((e) => e.value!).join(',') ?? '';
}

List<String> roleChangeRoleListToJson(List<enums.RoleChangeRole>? roleChangeRole) {
  if (roleChangeRole == null) {
    return [];
  }

  return roleChangeRole.map((e) => e.value!).toList();
}

List<enums.RoleChangeRole> roleChangeRoleListFromJson(
  List? roleChangeRole, [
  List<enums.RoleChangeRole>? defaultValue,
]) {
  if (roleChangeRole == null) {
    return defaultValue ?? [];
  }

  return roleChangeRole.map((e) => roleChangeRoleFromJson(e.toString())).toList();
}

List<enums.RoleChangeRole>? roleChangeRoleNullableListFromJson(
  List? roleChangeRole, [
  List<enums.RoleChangeRole>? defaultValue,
]) {
  if (roleChangeRole == null) {
    return defaultValue;
  }

  return roleChangeRole.map((e) => roleChangeRoleFromJson(e.toString())).toList();
}

String? serverSettingsSmtpSecurityNullableToJson(enums.ServerSettingsSmtpSecurity? serverSettingsSmtpSecurity) {
  return serverSettingsSmtpSecurity?.value;
}

String? serverSettingsSmtpSecurityToJson(enums.ServerSettingsSmtpSecurity serverSettingsSmtpSecurity) {
  return serverSettingsSmtpSecurity.value;
}

enums.ServerSettingsSmtpSecurity serverSettingsSmtpSecurityFromJson(
  Object? serverSettingsSmtpSecurity, [
  enums.ServerSettingsSmtpSecurity? defaultValue,
]) {
  return enums.ServerSettingsSmtpSecurity.values.firstWhereOrNull((e) => e.value == serverSettingsSmtpSecurity) ??
      defaultValue ??
      enums.ServerSettingsSmtpSecurity.swaggerGeneratedUnknown;
}

enums.ServerSettingsSmtpSecurity? serverSettingsSmtpSecurityNullableFromJson(
  Object? serverSettingsSmtpSecurity, [
  enums.ServerSettingsSmtpSecurity? defaultValue,
]) {
  if (serverSettingsSmtpSecurity == null) {
    return null;
  }
  return enums.ServerSettingsSmtpSecurity.values.firstWhereOrNull((e) => e.value == serverSettingsSmtpSecurity) ??
      defaultValue;
}

String serverSettingsSmtpSecurityExplodedListToJson(
  List<enums.ServerSettingsSmtpSecurity>? serverSettingsSmtpSecurity,
) {
  return serverSettingsSmtpSecurity?.map((e) => e.value!).join(',') ?? '';
}

List<String> serverSettingsSmtpSecurityListToJson(List<enums.ServerSettingsSmtpSecurity>? serverSettingsSmtpSecurity) {
  if (serverSettingsSmtpSecurity == null) {
    return [];
  }

  return serverSettingsSmtpSecurity.map((e) => e.value!).toList();
}

List<enums.ServerSettingsSmtpSecurity> serverSettingsSmtpSecurityListFromJson(
  List? serverSettingsSmtpSecurity, [
  List<enums.ServerSettingsSmtpSecurity>? defaultValue,
]) {
  if (serverSettingsSmtpSecurity == null) {
    return defaultValue ?? [];
  }

  return serverSettingsSmtpSecurity.map((e) => serverSettingsSmtpSecurityFromJson(e.toString())).toList();
}

List<enums.ServerSettingsSmtpSecurity>? serverSettingsSmtpSecurityNullableListFromJson(
  List? serverSettingsSmtpSecurity, [
  List<enums.ServerSettingsSmtpSecurity>? defaultValue,
]) {
  if (serverSettingsSmtpSecurity == null) {
    return defaultValue;
  }

  return serverSettingsSmtpSecurity.map((e) => serverSettingsSmtpSecurityFromJson(e.toString())).toList();
}

String? serverSettingsChangesSmtpSecurityNullableToJson(
  enums.ServerSettingsChangesSmtpSecurity? serverSettingsChangesSmtpSecurity,
) {
  return serverSettingsChangesSmtpSecurity?.value;
}

String? serverSettingsChangesSmtpSecurityToJson(
  enums.ServerSettingsChangesSmtpSecurity serverSettingsChangesSmtpSecurity,
) {
  return serverSettingsChangesSmtpSecurity.value;
}

enums.ServerSettingsChangesSmtpSecurity serverSettingsChangesSmtpSecurityFromJson(
  Object? serverSettingsChangesSmtpSecurity, [
  enums.ServerSettingsChangesSmtpSecurity? defaultValue,
]) {
  return enums.ServerSettingsChangesSmtpSecurity.values.firstWhereOrNull(
        (e) => e.value == serverSettingsChangesSmtpSecurity,
      ) ??
      defaultValue ??
      enums.ServerSettingsChangesSmtpSecurity.swaggerGeneratedUnknown;
}

enums.ServerSettingsChangesSmtpSecurity? serverSettingsChangesSmtpSecurityNullableFromJson(
  Object? serverSettingsChangesSmtpSecurity, [
  enums.ServerSettingsChangesSmtpSecurity? defaultValue,
]) {
  if (serverSettingsChangesSmtpSecurity == null) {
    return null;
  }
  return enums.ServerSettingsChangesSmtpSecurity.values.firstWhereOrNull(
        (e) => e.value == serverSettingsChangesSmtpSecurity,
      ) ??
      defaultValue;
}

String serverSettingsChangesSmtpSecurityExplodedListToJson(
  List<enums.ServerSettingsChangesSmtpSecurity>? serverSettingsChangesSmtpSecurity,
) {
  return serverSettingsChangesSmtpSecurity?.map((e) => e.value!).join(',') ?? '';
}

List<String> serverSettingsChangesSmtpSecurityListToJson(
  List<enums.ServerSettingsChangesSmtpSecurity>? serverSettingsChangesSmtpSecurity,
) {
  if (serverSettingsChangesSmtpSecurity == null) {
    return [];
  }

  return serverSettingsChangesSmtpSecurity.map((e) => e.value!).toList();
}

List<enums.ServerSettingsChangesSmtpSecurity> serverSettingsChangesSmtpSecurityListFromJson(
  List? serverSettingsChangesSmtpSecurity, [
  List<enums.ServerSettingsChangesSmtpSecurity>? defaultValue,
]) {
  if (serverSettingsChangesSmtpSecurity == null) {
    return defaultValue ?? [];
  }

  return serverSettingsChangesSmtpSecurity.map((e) => serverSettingsChangesSmtpSecurityFromJson(e.toString())).toList();
}

List<enums.ServerSettingsChangesSmtpSecurity>? serverSettingsChangesSmtpSecurityNullableListFromJson(
  List? serverSettingsChangesSmtpSecurity, [
  List<enums.ServerSettingsChangesSmtpSecurity>? defaultValue,
]) {
  if (serverSettingsChangesSmtpSecurity == null) {
    return defaultValue;
  }

  return serverSettingsChangesSmtpSecurity.map((e) => serverSettingsChangesSmtpSecurityFromJson(e.toString())).toList();
}

String? suggestionKindNullableToJson(enums.SuggestionKind? suggestionKind) {
  return suggestionKind?.value;
}

String? suggestionKindToJson(enums.SuggestionKind suggestionKind) {
  return suggestionKind.value;
}

enums.SuggestionKind suggestionKindFromJson(Object? suggestionKind, [enums.SuggestionKind? defaultValue]) {
  return enums.SuggestionKind.values.firstWhereOrNull((e) => e.value == suggestionKind) ??
      defaultValue ??
      enums.SuggestionKind.swaggerGeneratedUnknown;
}

enums.SuggestionKind? suggestionKindNullableFromJson(Object? suggestionKind, [enums.SuggestionKind? defaultValue]) {
  if (suggestionKind == null) {
    return null;
  }
  return enums.SuggestionKind.values.firstWhereOrNull((e) => e.value == suggestionKind) ?? defaultValue;
}

String suggestionKindExplodedListToJson(List<enums.SuggestionKind>? suggestionKind) {
  return suggestionKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> suggestionKindListToJson(List<enums.SuggestionKind>? suggestionKind) {
  if (suggestionKind == null) {
    return [];
  }

  return suggestionKind.map((e) => e.value!).toList();
}

List<enums.SuggestionKind> suggestionKindListFromJson(
  List? suggestionKind, [
  List<enums.SuggestionKind>? defaultValue,
]) {
  if (suggestionKind == null) {
    return defaultValue ?? [];
  }

  return suggestionKind.map((e) => suggestionKindFromJson(e.toString())).toList();
}

List<enums.SuggestionKind>? suggestionKindNullableListFromJson(
  List? suggestionKind, [
  List<enums.SuggestionKind>? defaultValue,
]) {
  if (suggestionKind == null) {
    return defaultValue;
  }

  return suggestionKind.map((e) => suggestionKindFromJson(e.toString())).toList();
}

String? trashItemPreviewStateNullableToJson(enums.TrashItemPreviewState? trashItemPreviewState) {
  return trashItemPreviewState?.value;
}

String? trashItemPreviewStateToJson(enums.TrashItemPreviewState trashItemPreviewState) {
  return trashItemPreviewState.value;
}

enums.TrashItemPreviewState trashItemPreviewStateFromJson(
  Object? trashItemPreviewState, [
  enums.TrashItemPreviewState? defaultValue,
]) {
  return enums.TrashItemPreviewState.values.firstWhereOrNull((e) => e.value == trashItemPreviewState) ??
      defaultValue ??
      enums.TrashItemPreviewState.swaggerGeneratedUnknown;
}

enums.TrashItemPreviewState? trashItemPreviewStateNullableFromJson(
  Object? trashItemPreviewState, [
  enums.TrashItemPreviewState? defaultValue,
]) {
  if (trashItemPreviewState == null) {
    return null;
  }
  return enums.TrashItemPreviewState.values.firstWhereOrNull((e) => e.value == trashItemPreviewState) ?? defaultValue;
}

String trashItemPreviewStateExplodedListToJson(List<enums.TrashItemPreviewState>? trashItemPreviewState) {
  return trashItemPreviewState?.map((e) => e.value!).join(',') ?? '';
}

List<String> trashItemPreviewStateListToJson(List<enums.TrashItemPreviewState>? trashItemPreviewState) {
  if (trashItemPreviewState == null) {
    return [];
  }

  return trashItemPreviewState.map((e) => e.value!).toList();
}

List<enums.TrashItemPreviewState> trashItemPreviewStateListFromJson(
  List? trashItemPreviewState, [
  List<enums.TrashItemPreviewState>? defaultValue,
]) {
  if (trashItemPreviewState == null) {
    return defaultValue ?? [];
  }

  return trashItemPreviewState.map((e) => trashItemPreviewStateFromJson(e.toString())).toList();
}

List<enums.TrashItemPreviewState>? trashItemPreviewStateNullableListFromJson(
  List? trashItemPreviewState, [
  List<enums.TrashItemPreviewState>? defaultValue,
]) {
  if (trashItemPreviewState == null) {
    return defaultValue;
  }

  return trashItemPreviewState.map((e) => trashItemPreviewStateFromJson(e.toString())).toList();
}

String? trashRetentionSourceNullableToJson(enums.TrashRetentionSource? trashRetentionSource) {
  return trashRetentionSource?.value;
}

String? trashRetentionSourceToJson(enums.TrashRetentionSource trashRetentionSource) {
  return trashRetentionSource.value;
}

enums.TrashRetentionSource trashRetentionSourceFromJson(
  Object? trashRetentionSource, [
  enums.TrashRetentionSource? defaultValue,
]) {
  return enums.TrashRetentionSource.values.firstWhereOrNull((e) => e.value == trashRetentionSource) ??
      defaultValue ??
      enums.TrashRetentionSource.swaggerGeneratedUnknown;
}

enums.TrashRetentionSource? trashRetentionSourceNullableFromJson(
  Object? trashRetentionSource, [
  enums.TrashRetentionSource? defaultValue,
]) {
  if (trashRetentionSource == null) {
    return null;
  }
  return enums.TrashRetentionSource.values.firstWhereOrNull((e) => e.value == trashRetentionSource) ?? defaultValue;
}

String trashRetentionSourceExplodedListToJson(List<enums.TrashRetentionSource>? trashRetentionSource) {
  return trashRetentionSource?.map((e) => e.value!).join(',') ?? '';
}

List<String> trashRetentionSourceListToJson(List<enums.TrashRetentionSource>? trashRetentionSource) {
  if (trashRetentionSource == null) {
    return [];
  }

  return trashRetentionSource.map((e) => e.value!).toList();
}

List<enums.TrashRetentionSource> trashRetentionSourceListFromJson(
  List? trashRetentionSource, [
  List<enums.TrashRetentionSource>? defaultValue,
]) {
  if (trashRetentionSource == null) {
    return defaultValue ?? [];
  }

  return trashRetentionSource.map((e) => trashRetentionSourceFromJson(e.toString())).toList();
}

List<enums.TrashRetentionSource>? trashRetentionSourceNullableListFromJson(
  List? trashRetentionSource, [
  List<enums.TrashRetentionSource>? defaultValue,
]) {
  if (trashRetentionSource == null) {
    return defaultValue;
  }

  return trashRetentionSource.map((e) => trashRetentionSourceFromJson(e.toString())).toList();
}

String? updateCalendarShareInputBodyAccessNullableToJson(
  enums.UpdateCalendarShareInputBodyAccess? updateCalendarShareInputBodyAccess,
) {
  return updateCalendarShareInputBodyAccess?.value;
}

String? updateCalendarShareInputBodyAccessToJson(
  enums.UpdateCalendarShareInputBodyAccess updateCalendarShareInputBodyAccess,
) {
  return updateCalendarShareInputBodyAccess.value;
}

enums.UpdateCalendarShareInputBodyAccess updateCalendarShareInputBodyAccessFromJson(
  Object? updateCalendarShareInputBodyAccess, [
  enums.UpdateCalendarShareInputBodyAccess? defaultValue,
]) {
  return enums.UpdateCalendarShareInputBodyAccess.values.firstWhereOrNull(
        (e) => e.value == updateCalendarShareInputBodyAccess,
      ) ??
      defaultValue ??
      enums.UpdateCalendarShareInputBodyAccess.swaggerGeneratedUnknown;
}

enums.UpdateCalendarShareInputBodyAccess? updateCalendarShareInputBodyAccessNullableFromJson(
  Object? updateCalendarShareInputBodyAccess, [
  enums.UpdateCalendarShareInputBodyAccess? defaultValue,
]) {
  if (updateCalendarShareInputBodyAccess == null) {
    return null;
  }
  return enums.UpdateCalendarShareInputBodyAccess.values.firstWhereOrNull(
        (e) => e.value == updateCalendarShareInputBodyAccess,
      ) ??
      defaultValue;
}

String updateCalendarShareInputBodyAccessExplodedListToJson(
  List<enums.UpdateCalendarShareInputBodyAccess>? updateCalendarShareInputBodyAccess,
) {
  return updateCalendarShareInputBodyAccess?.map((e) => e.value!).join(',') ?? '';
}

List<String> updateCalendarShareInputBodyAccessListToJson(
  List<enums.UpdateCalendarShareInputBodyAccess>? updateCalendarShareInputBodyAccess,
) {
  if (updateCalendarShareInputBodyAccess == null) {
    return [];
  }

  return updateCalendarShareInputBodyAccess.map((e) => e.value!).toList();
}

List<enums.UpdateCalendarShareInputBodyAccess> updateCalendarShareInputBodyAccessListFromJson(
  List? updateCalendarShareInputBodyAccess, [
  List<enums.UpdateCalendarShareInputBodyAccess>? defaultValue,
]) {
  if (updateCalendarShareInputBodyAccess == null) {
    return defaultValue ?? [];
  }

  return updateCalendarShareInputBodyAccess
      .map((e) => updateCalendarShareInputBodyAccessFromJson(e.toString()))
      .toList();
}

List<enums.UpdateCalendarShareInputBodyAccess>? updateCalendarShareInputBodyAccessNullableListFromJson(
  List? updateCalendarShareInputBodyAccess, [
  List<enums.UpdateCalendarShareInputBodyAccess>? defaultValue,
]) {
  if (updateCalendarShareInputBodyAccess == null) {
    return defaultValue;
  }

  return updateCalendarShareInputBodyAccess
      .map((e) => updateCalendarShareInputBodyAccessFromJson(e.toString()))
      .toList();
}

String? userRoleNullableToJson(enums.UserRole? userRole) {
  return userRole?.value;
}

String? userRoleToJson(enums.UserRole userRole) {
  return userRole.value;
}

enums.UserRole userRoleFromJson(Object? userRole, [enums.UserRole? defaultValue]) {
  return enums.UserRole.values.firstWhereOrNull((e) => e.value == userRole) ??
      defaultValue ??
      enums.UserRole.swaggerGeneratedUnknown;
}

enums.UserRole? userRoleNullableFromJson(Object? userRole, [enums.UserRole? defaultValue]) {
  if (userRole == null) {
    return null;
  }
  return enums.UserRole.values.firstWhereOrNull((e) => e.value == userRole) ?? defaultValue;
}

String userRoleExplodedListToJson(List<enums.UserRole>? userRole) {
  return userRole?.map((e) => e.value!).join(',') ?? '';
}

List<String> userRoleListToJson(List<enums.UserRole>? userRole) {
  if (userRole == null) {
    return [];
  }

  return userRole.map((e) => e.value!).toList();
}

List<enums.UserRole> userRoleListFromJson(List? userRole, [List<enums.UserRole>? defaultValue]) {
  if (userRole == null) {
    return defaultValue ?? [];
  }

  return userRole.map((e) => userRoleFromJson(e.toString())).toList();
}

List<enums.UserRole>? userRoleNullableListFromJson(List? userRole, [List<enums.UserRole>? defaultValue]) {
  if (userRole == null) {
    return defaultValue;
  }

  return userRole.map((e) => userRoleFromJson(e.toString())).toList();
}

String? versionRetentionSourceNullableToJson(enums.VersionRetentionSource? versionRetentionSource) {
  return versionRetentionSource?.value;
}

String? versionRetentionSourceToJson(enums.VersionRetentionSource versionRetentionSource) {
  return versionRetentionSource.value;
}

enums.VersionRetentionSource versionRetentionSourceFromJson(
  Object? versionRetentionSource, [
  enums.VersionRetentionSource? defaultValue,
]) {
  return enums.VersionRetentionSource.values.firstWhereOrNull((e) => e.value == versionRetentionSource) ??
      defaultValue ??
      enums.VersionRetentionSource.swaggerGeneratedUnknown;
}

enums.VersionRetentionSource? versionRetentionSourceNullableFromJson(
  Object? versionRetentionSource, [
  enums.VersionRetentionSource? defaultValue,
]) {
  if (versionRetentionSource == null) {
    return null;
  }
  return enums.VersionRetentionSource.values.firstWhereOrNull((e) => e.value == versionRetentionSource) ?? defaultValue;
}

String versionRetentionSourceExplodedListToJson(List<enums.VersionRetentionSource>? versionRetentionSource) {
  return versionRetentionSource?.map((e) => e.value!).join(',') ?? '';
}

List<String> versionRetentionSourceListToJson(List<enums.VersionRetentionSource>? versionRetentionSource) {
  if (versionRetentionSource == null) {
    return [];
  }

  return versionRetentionSource.map((e) => e.value!).toList();
}

List<enums.VersionRetentionSource> versionRetentionSourceListFromJson(
  List? versionRetentionSource, [
  List<enums.VersionRetentionSource>? defaultValue,
]) {
  if (versionRetentionSource == null) {
    return defaultValue ?? [];
  }

  return versionRetentionSource.map((e) => versionRetentionSourceFromJson(e.toString())).toList();
}

List<enums.VersionRetentionSource>? versionRetentionSourceNullableListFromJson(
  List? versionRetentionSource, [
  List<enums.VersionRetentionSource>? defaultValue,
]) {
  if (versionRetentionSource == null) {
    return defaultValue;
  }

  return versionRetentionSource.map((e) => versionRetentionSourceFromJson(e.toString())).toList();
}

String? apiV1AdminLogsGetLevelNullableToJson(enums.ApiV1AdminLogsGetLevel? apiV1AdminLogsGetLevel) {
  return apiV1AdminLogsGetLevel?.value;
}

String? apiV1AdminLogsGetLevelToJson(enums.ApiV1AdminLogsGetLevel apiV1AdminLogsGetLevel) {
  return apiV1AdminLogsGetLevel.value;
}

enums.ApiV1AdminLogsGetLevel apiV1AdminLogsGetLevelFromJson(
  Object? apiV1AdminLogsGetLevel, [
  enums.ApiV1AdminLogsGetLevel? defaultValue,
]) {
  return enums.ApiV1AdminLogsGetLevel.values.firstWhereOrNull((e) => e.value == apiV1AdminLogsGetLevel) ??
      defaultValue ??
      enums.ApiV1AdminLogsGetLevel.swaggerGeneratedUnknown;
}

enums.ApiV1AdminLogsGetLevel? apiV1AdminLogsGetLevelNullableFromJson(
  Object? apiV1AdminLogsGetLevel, [
  enums.ApiV1AdminLogsGetLevel? defaultValue,
]) {
  if (apiV1AdminLogsGetLevel == null) {
    return null;
  }
  return enums.ApiV1AdminLogsGetLevel.values.firstWhereOrNull((e) => e.value == apiV1AdminLogsGetLevel) ?? defaultValue;
}

String apiV1AdminLogsGetLevelExplodedListToJson(List<enums.ApiV1AdminLogsGetLevel>? apiV1AdminLogsGetLevel) {
  return apiV1AdminLogsGetLevel?.map((e) => e.value!).join(',') ?? '';
}

List<String> apiV1AdminLogsGetLevelListToJson(List<enums.ApiV1AdminLogsGetLevel>? apiV1AdminLogsGetLevel) {
  if (apiV1AdminLogsGetLevel == null) {
    return [];
  }

  return apiV1AdminLogsGetLevel.map((e) => e.value!).toList();
}

List<enums.ApiV1AdminLogsGetLevel> apiV1AdminLogsGetLevelListFromJson(
  List? apiV1AdminLogsGetLevel, [
  List<enums.ApiV1AdminLogsGetLevel>? defaultValue,
]) {
  if (apiV1AdminLogsGetLevel == null) {
    return defaultValue ?? [];
  }

  return apiV1AdminLogsGetLevel.map((e) => apiV1AdminLogsGetLevelFromJson(e.toString())).toList();
}

List<enums.ApiV1AdminLogsGetLevel>? apiV1AdminLogsGetLevelNullableListFromJson(
  List? apiV1AdminLogsGetLevel, [
  List<enums.ApiV1AdminLogsGetLevel>? defaultValue,
]) {
  if (apiV1AdminLogsGetLevel == null) {
    return defaultValue;
  }

  return apiV1AdminLogsGetLevel.map((e) => apiV1AdminLogsGetLevelFromJson(e.toString())).toList();
}

String? apiV1CalendarsCalendarIDEventsEventIDDeleteScopeNullableToJson(
  enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope? apiV1CalendarsCalendarIDEventsEventIDDeleteScope,
) {
  return apiV1CalendarsCalendarIDEventsEventIDDeleteScope?.value;
}

String? apiV1CalendarsCalendarIDEventsEventIDDeleteScopeToJson(
  enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope apiV1CalendarsCalendarIDEventsEventIDDeleteScope,
) {
  return apiV1CalendarsCalendarIDEventsEventIDDeleteScope.value;
}

enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope apiV1CalendarsCalendarIDEventsEventIDDeleteScopeFromJson(
  Object? apiV1CalendarsCalendarIDEventsEventIDDeleteScope, [
  enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope? defaultValue,
]) {
  return enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope.values.firstWhereOrNull(
        (e) => e.value == apiV1CalendarsCalendarIDEventsEventIDDeleteScope,
      ) ??
      defaultValue ??
      enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope.swaggerGeneratedUnknown;
}

enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope?
apiV1CalendarsCalendarIDEventsEventIDDeleteScopeNullableFromJson(
  Object? apiV1CalendarsCalendarIDEventsEventIDDeleteScope, [
  enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope? defaultValue,
]) {
  if (apiV1CalendarsCalendarIDEventsEventIDDeleteScope == null) {
    return null;
  }
  return enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope.values.firstWhereOrNull(
        (e) => e.value == apiV1CalendarsCalendarIDEventsEventIDDeleteScope,
      ) ??
      defaultValue;
}

String apiV1CalendarsCalendarIDEventsEventIDDeleteScopeExplodedListToJson(
  List<enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope>? apiV1CalendarsCalendarIDEventsEventIDDeleteScope,
) {
  return apiV1CalendarsCalendarIDEventsEventIDDeleteScope?.map((e) => e.value!).join(',') ?? '';
}

List<String> apiV1CalendarsCalendarIDEventsEventIDDeleteScopeListToJson(
  List<enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope>? apiV1CalendarsCalendarIDEventsEventIDDeleteScope,
) {
  if (apiV1CalendarsCalendarIDEventsEventIDDeleteScope == null) {
    return [];
  }

  return apiV1CalendarsCalendarIDEventsEventIDDeleteScope.map((e) => e.value!).toList();
}

List<enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope>
apiV1CalendarsCalendarIDEventsEventIDDeleteScopeListFromJson(
  List? apiV1CalendarsCalendarIDEventsEventIDDeleteScope, [
  List<enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope>? defaultValue,
]) {
  if (apiV1CalendarsCalendarIDEventsEventIDDeleteScope == null) {
    return defaultValue ?? [];
  }

  return apiV1CalendarsCalendarIDEventsEventIDDeleteScope
      .map((e) => apiV1CalendarsCalendarIDEventsEventIDDeleteScopeFromJson(e.toString()))
      .toList();
}

List<enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope>?
apiV1CalendarsCalendarIDEventsEventIDDeleteScopeNullableListFromJson(
  List? apiV1CalendarsCalendarIDEventsEventIDDeleteScope, [
  List<enums.ApiV1CalendarsCalendarIDEventsEventIDDeleteScope>? defaultValue,
]) {
  if (apiV1CalendarsCalendarIDEventsEventIDDeleteScope == null) {
    return defaultValue;
  }

  return apiV1CalendarsCalendarIDEventsEventIDDeleteScope
      .map((e) => apiV1CalendarsCalendarIDEventsEventIDDeleteScopeFromJson(e.toString()))
      .toList();
}

String? apiV1CalendarsCalendarIDEventsEventIDPutScopeNullableToJson(
  enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope? apiV1CalendarsCalendarIDEventsEventIDPutScope,
) {
  return apiV1CalendarsCalendarIDEventsEventIDPutScope?.value;
}

String? apiV1CalendarsCalendarIDEventsEventIDPutScopeToJson(
  enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope apiV1CalendarsCalendarIDEventsEventIDPutScope,
) {
  return apiV1CalendarsCalendarIDEventsEventIDPutScope.value;
}

enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope apiV1CalendarsCalendarIDEventsEventIDPutScopeFromJson(
  Object? apiV1CalendarsCalendarIDEventsEventIDPutScope, [
  enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope? defaultValue,
]) {
  return enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope.values.firstWhereOrNull(
        (e) => e.value == apiV1CalendarsCalendarIDEventsEventIDPutScope,
      ) ??
      defaultValue ??
      enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope.swaggerGeneratedUnknown;
}

enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope? apiV1CalendarsCalendarIDEventsEventIDPutScopeNullableFromJson(
  Object? apiV1CalendarsCalendarIDEventsEventIDPutScope, [
  enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope? defaultValue,
]) {
  if (apiV1CalendarsCalendarIDEventsEventIDPutScope == null) {
    return null;
  }
  return enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope.values.firstWhereOrNull(
        (e) => e.value == apiV1CalendarsCalendarIDEventsEventIDPutScope,
      ) ??
      defaultValue;
}

String apiV1CalendarsCalendarIDEventsEventIDPutScopeExplodedListToJson(
  List<enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope>? apiV1CalendarsCalendarIDEventsEventIDPutScope,
) {
  return apiV1CalendarsCalendarIDEventsEventIDPutScope?.map((e) => e.value!).join(',') ?? '';
}

List<String> apiV1CalendarsCalendarIDEventsEventIDPutScopeListToJson(
  List<enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope>? apiV1CalendarsCalendarIDEventsEventIDPutScope,
) {
  if (apiV1CalendarsCalendarIDEventsEventIDPutScope == null) {
    return [];
  }

  return apiV1CalendarsCalendarIDEventsEventIDPutScope.map((e) => e.value!).toList();
}

List<enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope> apiV1CalendarsCalendarIDEventsEventIDPutScopeListFromJson(
  List? apiV1CalendarsCalendarIDEventsEventIDPutScope, [
  List<enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope>? defaultValue,
]) {
  if (apiV1CalendarsCalendarIDEventsEventIDPutScope == null) {
    return defaultValue ?? [];
  }

  return apiV1CalendarsCalendarIDEventsEventIDPutScope
      .map((e) => apiV1CalendarsCalendarIDEventsEventIDPutScopeFromJson(e.toString()))
      .toList();
}

List<enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope>?
apiV1CalendarsCalendarIDEventsEventIDPutScopeNullableListFromJson(
  List? apiV1CalendarsCalendarIDEventsEventIDPutScope, [
  List<enums.ApiV1CalendarsCalendarIDEventsEventIDPutScope>? defaultValue,
]) {
  if (apiV1CalendarsCalendarIDEventsEventIDPutScope == null) {
    return defaultValue;
  }

  return apiV1CalendarsCalendarIDEventsEventIDPutScope
      .map((e) => apiV1CalendarsCalendarIDEventsEventIDPutScopeFromJson(e.toString()))
      .toList();
}

String? apiV1FilesContentGetPurposeNullableToJson(enums.ApiV1FilesContentGetPurpose? apiV1FilesContentGetPurpose) {
  return apiV1FilesContentGetPurpose?.value;
}

String? apiV1FilesContentGetPurposeToJson(enums.ApiV1FilesContentGetPurpose apiV1FilesContentGetPurpose) {
  return apiV1FilesContentGetPurpose.value;
}

enums.ApiV1FilesContentGetPurpose apiV1FilesContentGetPurposeFromJson(
  Object? apiV1FilesContentGetPurpose, [
  enums.ApiV1FilesContentGetPurpose? defaultValue,
]) {
  return enums.ApiV1FilesContentGetPurpose.values.firstWhereOrNull((e) => e.value == apiV1FilesContentGetPurpose) ??
      defaultValue ??
      enums.ApiV1FilesContentGetPurpose.swaggerGeneratedUnknown;
}

enums.ApiV1FilesContentGetPurpose? apiV1FilesContentGetPurposeNullableFromJson(
  Object? apiV1FilesContentGetPurpose, [
  enums.ApiV1FilesContentGetPurpose? defaultValue,
]) {
  if (apiV1FilesContentGetPurpose == null) {
    return null;
  }
  return enums.ApiV1FilesContentGetPurpose.values.firstWhereOrNull((e) => e.value == apiV1FilesContentGetPurpose) ??
      defaultValue;
}

String apiV1FilesContentGetPurposeExplodedListToJson(
  List<enums.ApiV1FilesContentGetPurpose>? apiV1FilesContentGetPurpose,
) {
  return apiV1FilesContentGetPurpose?.map((e) => e.value!).join(',') ?? '';
}

List<String> apiV1FilesContentGetPurposeListToJson(
  List<enums.ApiV1FilesContentGetPurpose>? apiV1FilesContentGetPurpose,
) {
  if (apiV1FilesContentGetPurpose == null) {
    return [];
  }

  return apiV1FilesContentGetPurpose.map((e) => e.value!).toList();
}

List<enums.ApiV1FilesContentGetPurpose> apiV1FilesContentGetPurposeListFromJson(
  List? apiV1FilesContentGetPurpose, [
  List<enums.ApiV1FilesContentGetPurpose>? defaultValue,
]) {
  if (apiV1FilesContentGetPurpose == null) {
    return defaultValue ?? [];
  }

  return apiV1FilesContentGetPurpose.map((e) => apiV1FilesContentGetPurposeFromJson(e.toString())).toList();
}

List<enums.ApiV1FilesContentGetPurpose>? apiV1FilesContentGetPurposeNullableListFromJson(
  List? apiV1FilesContentGetPurpose, [
  List<enums.ApiV1FilesContentGetPurpose>? defaultValue,
]) {
  if (apiV1FilesContentGetPurpose == null) {
    return defaultValue;
  }

  return apiV1FilesContentGetPurpose.map((e) => apiV1FilesContentGetPurposeFromJson(e.toString())).toList();
}

int? apiV1FilesPreviewGetSizeNullableToJson(enums.ApiV1FilesPreviewGetSize? apiV1FilesPreviewGetSize) {
  return apiV1FilesPreviewGetSize?.value;
}

int? apiV1FilesPreviewGetSizeToJson(enums.ApiV1FilesPreviewGetSize apiV1FilesPreviewGetSize) {
  return apiV1FilesPreviewGetSize.value;
}

enums.ApiV1FilesPreviewGetSize apiV1FilesPreviewGetSizeFromJson(
  Object? apiV1FilesPreviewGetSize, [
  enums.ApiV1FilesPreviewGetSize? defaultValue,
]) {
  return enums.ApiV1FilesPreviewGetSize.values.firstWhereOrNull((e) => e.value == apiV1FilesPreviewGetSize) ??
      defaultValue ??
      enums.ApiV1FilesPreviewGetSize.swaggerGeneratedUnknown;
}

enums.ApiV1FilesPreviewGetSize? apiV1FilesPreviewGetSizeNullableFromJson(
  Object? apiV1FilesPreviewGetSize, [
  enums.ApiV1FilesPreviewGetSize? defaultValue,
]) {
  if (apiV1FilesPreviewGetSize == null) {
    return null;
  }
  return enums.ApiV1FilesPreviewGetSize.values.firstWhereOrNull((e) => e.value == apiV1FilesPreviewGetSize) ??
      defaultValue;
}

String apiV1FilesPreviewGetSizeExplodedListToJson(List<enums.ApiV1FilesPreviewGetSize>? apiV1FilesPreviewGetSize) {
  return apiV1FilesPreviewGetSize?.map((e) => e.value!).join(',') ?? '';
}

List<int> apiV1FilesPreviewGetSizeListToJson(List<enums.ApiV1FilesPreviewGetSize>? apiV1FilesPreviewGetSize) {
  if (apiV1FilesPreviewGetSize == null) {
    return [];
  }

  return apiV1FilesPreviewGetSize.map((e) => e.value!).toList();
}

List<enums.ApiV1FilesPreviewGetSize> apiV1FilesPreviewGetSizeListFromJson(
  List? apiV1FilesPreviewGetSize, [
  List<enums.ApiV1FilesPreviewGetSize>? defaultValue,
]) {
  if (apiV1FilesPreviewGetSize == null) {
    return defaultValue ?? [];
  }

  return apiV1FilesPreviewGetSize.map((e) => apiV1FilesPreviewGetSizeFromJson(e)).toList();
}

List<enums.ApiV1FilesPreviewGetSize>? apiV1FilesPreviewGetSizeNullableListFromJson(
  List? apiV1FilesPreviewGetSize, [
  List<enums.ApiV1FilesPreviewGetSize>? defaultValue,
]) {
  if (apiV1FilesPreviewGetSize == null) {
    return defaultValue;
  }

  return apiV1FilesPreviewGetSize.map((e) => apiV1FilesPreviewGetSizeFromJson(e)).toList();
}

int? apiV1FilesVersionsVersionIDPreviewGetSizeNullableToJson(
  enums.ApiV1FilesVersionsVersionIDPreviewGetSize? apiV1FilesVersionsVersionIDPreviewGetSize,
) {
  return apiV1FilesVersionsVersionIDPreviewGetSize?.value;
}

int? apiV1FilesVersionsVersionIDPreviewGetSizeToJson(
  enums.ApiV1FilesVersionsVersionIDPreviewGetSize apiV1FilesVersionsVersionIDPreviewGetSize,
) {
  return apiV1FilesVersionsVersionIDPreviewGetSize.value;
}

enums.ApiV1FilesVersionsVersionIDPreviewGetSize apiV1FilesVersionsVersionIDPreviewGetSizeFromJson(
  Object? apiV1FilesVersionsVersionIDPreviewGetSize, [
  enums.ApiV1FilesVersionsVersionIDPreviewGetSize? defaultValue,
]) {
  return enums.ApiV1FilesVersionsVersionIDPreviewGetSize.values.firstWhereOrNull(
        (e) => e.value == apiV1FilesVersionsVersionIDPreviewGetSize,
      ) ??
      defaultValue ??
      enums.ApiV1FilesVersionsVersionIDPreviewGetSize.swaggerGeneratedUnknown;
}

enums.ApiV1FilesVersionsVersionIDPreviewGetSize? apiV1FilesVersionsVersionIDPreviewGetSizeNullableFromJson(
  Object? apiV1FilesVersionsVersionIDPreviewGetSize, [
  enums.ApiV1FilesVersionsVersionIDPreviewGetSize? defaultValue,
]) {
  if (apiV1FilesVersionsVersionIDPreviewGetSize == null) {
    return null;
  }
  return enums.ApiV1FilesVersionsVersionIDPreviewGetSize.values.firstWhereOrNull(
        (e) => e.value == apiV1FilesVersionsVersionIDPreviewGetSize,
      ) ??
      defaultValue;
}

String apiV1FilesVersionsVersionIDPreviewGetSizeExplodedListToJson(
  List<enums.ApiV1FilesVersionsVersionIDPreviewGetSize>? apiV1FilesVersionsVersionIDPreviewGetSize,
) {
  return apiV1FilesVersionsVersionIDPreviewGetSize?.map((e) => e.value!).join(',') ?? '';
}

List<int> apiV1FilesVersionsVersionIDPreviewGetSizeListToJson(
  List<enums.ApiV1FilesVersionsVersionIDPreviewGetSize>? apiV1FilesVersionsVersionIDPreviewGetSize,
) {
  if (apiV1FilesVersionsVersionIDPreviewGetSize == null) {
    return [];
  }

  return apiV1FilesVersionsVersionIDPreviewGetSize.map((e) => e.value!).toList();
}

List<enums.ApiV1FilesVersionsVersionIDPreviewGetSize> apiV1FilesVersionsVersionIDPreviewGetSizeListFromJson(
  List? apiV1FilesVersionsVersionIDPreviewGetSize, [
  List<enums.ApiV1FilesVersionsVersionIDPreviewGetSize>? defaultValue,
]) {
  if (apiV1FilesVersionsVersionIDPreviewGetSize == null) {
    return defaultValue ?? [];
  }

  return apiV1FilesVersionsVersionIDPreviewGetSize
      .map((e) => apiV1FilesVersionsVersionIDPreviewGetSizeFromJson(e))
      .toList();
}

List<enums.ApiV1FilesVersionsVersionIDPreviewGetSize>? apiV1FilesVersionsVersionIDPreviewGetSizeNullableListFromJson(
  List? apiV1FilesVersionsVersionIDPreviewGetSize, [
  List<enums.ApiV1FilesVersionsVersionIDPreviewGetSize>? defaultValue,
]) {
  if (apiV1FilesVersionsVersionIDPreviewGetSize == null) {
    return defaultValue;
  }

  return apiV1FilesVersionsVersionIDPreviewGetSize
      .map((e) => apiV1FilesVersionsVersionIDPreviewGetSizeFromJson(e))
      .toList();
}

String? apiV1GroupsGetScopeNullableToJson(enums.ApiV1GroupsGetScope? apiV1GroupsGetScope) {
  return apiV1GroupsGetScope?.value;
}

String? apiV1GroupsGetScopeToJson(enums.ApiV1GroupsGetScope apiV1GroupsGetScope) {
  return apiV1GroupsGetScope.value;
}

enums.ApiV1GroupsGetScope apiV1GroupsGetScopeFromJson(
  Object? apiV1GroupsGetScope, [
  enums.ApiV1GroupsGetScope? defaultValue,
]) {
  return enums.ApiV1GroupsGetScope.values.firstWhereOrNull((e) => e.value == apiV1GroupsGetScope) ??
      defaultValue ??
      enums.ApiV1GroupsGetScope.swaggerGeneratedUnknown;
}

enums.ApiV1GroupsGetScope? apiV1GroupsGetScopeNullableFromJson(
  Object? apiV1GroupsGetScope, [
  enums.ApiV1GroupsGetScope? defaultValue,
]) {
  if (apiV1GroupsGetScope == null) {
    return null;
  }
  return enums.ApiV1GroupsGetScope.values.firstWhereOrNull((e) => e.value == apiV1GroupsGetScope) ?? defaultValue;
}

String apiV1GroupsGetScopeExplodedListToJson(List<enums.ApiV1GroupsGetScope>? apiV1GroupsGetScope) {
  return apiV1GroupsGetScope?.map((e) => e.value!).join(',') ?? '';
}

List<String> apiV1GroupsGetScopeListToJson(List<enums.ApiV1GroupsGetScope>? apiV1GroupsGetScope) {
  if (apiV1GroupsGetScope == null) {
    return [];
  }

  return apiV1GroupsGetScope.map((e) => e.value!).toList();
}

List<enums.ApiV1GroupsGetScope> apiV1GroupsGetScopeListFromJson(
  List? apiV1GroupsGetScope, [
  List<enums.ApiV1GroupsGetScope>? defaultValue,
]) {
  if (apiV1GroupsGetScope == null) {
    return defaultValue ?? [];
  }

  return apiV1GroupsGetScope.map((e) => apiV1GroupsGetScopeFromJson(e.toString())).toList();
}

List<enums.ApiV1GroupsGetScope>? apiV1GroupsGetScopeNullableListFromJson(
  List? apiV1GroupsGetScope, [
  List<enums.ApiV1GroupsGetScope>? defaultValue,
]) {
  if (apiV1GroupsGetScope == null) {
    return defaultValue;
  }

  return apiV1GroupsGetScope.map((e) => apiV1GroupsGetScopeFromJson(e.toString())).toList();
}

String? apiV1LinkPreviewsImageGetKindNullableToJson(
  enums.ApiV1LinkPreviewsImageGetKind? apiV1LinkPreviewsImageGetKind,
) {
  return apiV1LinkPreviewsImageGetKind?.value;
}

String? apiV1LinkPreviewsImageGetKindToJson(enums.ApiV1LinkPreviewsImageGetKind apiV1LinkPreviewsImageGetKind) {
  return apiV1LinkPreviewsImageGetKind.value;
}

enums.ApiV1LinkPreviewsImageGetKind apiV1LinkPreviewsImageGetKindFromJson(
  Object? apiV1LinkPreviewsImageGetKind, [
  enums.ApiV1LinkPreviewsImageGetKind? defaultValue,
]) {
  return enums.ApiV1LinkPreviewsImageGetKind.values.firstWhereOrNull((e) => e.value == apiV1LinkPreviewsImageGetKind) ??
      defaultValue ??
      enums.ApiV1LinkPreviewsImageGetKind.swaggerGeneratedUnknown;
}

enums.ApiV1LinkPreviewsImageGetKind? apiV1LinkPreviewsImageGetKindNullableFromJson(
  Object? apiV1LinkPreviewsImageGetKind, [
  enums.ApiV1LinkPreviewsImageGetKind? defaultValue,
]) {
  if (apiV1LinkPreviewsImageGetKind == null) {
    return null;
  }
  return enums.ApiV1LinkPreviewsImageGetKind.values.firstWhereOrNull((e) => e.value == apiV1LinkPreviewsImageGetKind) ??
      defaultValue;
}

String apiV1LinkPreviewsImageGetKindExplodedListToJson(
  List<enums.ApiV1LinkPreviewsImageGetKind>? apiV1LinkPreviewsImageGetKind,
) {
  return apiV1LinkPreviewsImageGetKind?.map((e) => e.value!).join(',') ?? '';
}

List<String> apiV1LinkPreviewsImageGetKindListToJson(
  List<enums.ApiV1LinkPreviewsImageGetKind>? apiV1LinkPreviewsImageGetKind,
) {
  if (apiV1LinkPreviewsImageGetKind == null) {
    return [];
  }

  return apiV1LinkPreviewsImageGetKind.map((e) => e.value!).toList();
}

List<enums.ApiV1LinkPreviewsImageGetKind> apiV1LinkPreviewsImageGetKindListFromJson(
  List? apiV1LinkPreviewsImageGetKind, [
  List<enums.ApiV1LinkPreviewsImageGetKind>? defaultValue,
]) {
  if (apiV1LinkPreviewsImageGetKind == null) {
    return defaultValue ?? [];
  }

  return apiV1LinkPreviewsImageGetKind.map((e) => apiV1LinkPreviewsImageGetKindFromJson(e.toString())).toList();
}

List<enums.ApiV1LinkPreviewsImageGetKind>? apiV1LinkPreviewsImageGetKindNullableListFromJson(
  List? apiV1LinkPreviewsImageGetKind, [
  List<enums.ApiV1LinkPreviewsImageGetKind>? defaultValue,
]) {
  if (apiV1LinkPreviewsImageGetKind == null) {
    return defaultValue;
  }

  return apiV1LinkPreviewsImageGetKind.map((e) => apiV1LinkPreviewsImageGetKindFromJson(e.toString())).toList();
}

int? apiV1PublicLinksCodePreviewGetSizeNullableToJson(
  enums.ApiV1PublicLinksCodePreviewGetSize? apiV1PublicLinksCodePreviewGetSize,
) {
  return apiV1PublicLinksCodePreviewGetSize?.value;
}

int? apiV1PublicLinksCodePreviewGetSizeToJson(
  enums.ApiV1PublicLinksCodePreviewGetSize apiV1PublicLinksCodePreviewGetSize,
) {
  return apiV1PublicLinksCodePreviewGetSize.value;
}

enums.ApiV1PublicLinksCodePreviewGetSize apiV1PublicLinksCodePreviewGetSizeFromJson(
  Object? apiV1PublicLinksCodePreviewGetSize, [
  enums.ApiV1PublicLinksCodePreviewGetSize? defaultValue,
]) {
  return enums.ApiV1PublicLinksCodePreviewGetSize.values.firstWhereOrNull(
        (e) => e.value == apiV1PublicLinksCodePreviewGetSize,
      ) ??
      defaultValue ??
      enums.ApiV1PublicLinksCodePreviewGetSize.swaggerGeneratedUnknown;
}

enums.ApiV1PublicLinksCodePreviewGetSize? apiV1PublicLinksCodePreviewGetSizeNullableFromJson(
  Object? apiV1PublicLinksCodePreviewGetSize, [
  enums.ApiV1PublicLinksCodePreviewGetSize? defaultValue,
]) {
  if (apiV1PublicLinksCodePreviewGetSize == null) {
    return null;
  }
  return enums.ApiV1PublicLinksCodePreviewGetSize.values.firstWhereOrNull(
        (e) => e.value == apiV1PublicLinksCodePreviewGetSize,
      ) ??
      defaultValue;
}

String apiV1PublicLinksCodePreviewGetSizeExplodedListToJson(
  List<enums.ApiV1PublicLinksCodePreviewGetSize>? apiV1PublicLinksCodePreviewGetSize,
) {
  return apiV1PublicLinksCodePreviewGetSize?.map((e) => e.value!).join(',') ?? '';
}

List<int> apiV1PublicLinksCodePreviewGetSizeListToJson(
  List<enums.ApiV1PublicLinksCodePreviewGetSize>? apiV1PublicLinksCodePreviewGetSize,
) {
  if (apiV1PublicLinksCodePreviewGetSize == null) {
    return [];
  }

  return apiV1PublicLinksCodePreviewGetSize.map((e) => e.value!).toList();
}

List<enums.ApiV1PublicLinksCodePreviewGetSize> apiV1PublicLinksCodePreviewGetSizeListFromJson(
  List? apiV1PublicLinksCodePreviewGetSize, [
  List<enums.ApiV1PublicLinksCodePreviewGetSize>? defaultValue,
]) {
  if (apiV1PublicLinksCodePreviewGetSize == null) {
    return defaultValue ?? [];
  }

  return apiV1PublicLinksCodePreviewGetSize.map((e) => apiV1PublicLinksCodePreviewGetSizeFromJson(e)).toList();
}

List<enums.ApiV1PublicLinksCodePreviewGetSize>? apiV1PublicLinksCodePreviewGetSizeNullableListFromJson(
  List? apiV1PublicLinksCodePreviewGetSize, [
  List<enums.ApiV1PublicLinksCodePreviewGetSize>? defaultValue,
]) {
  if (apiV1PublicLinksCodePreviewGetSize == null) {
    return defaultValue;
  }

  return apiV1PublicLinksCodePreviewGetSize.map((e) => apiV1PublicLinksCodePreviewGetSizeFromJson(e)).toList();
}

int? apiV1SharesShareIDPreviewGetSizeNullableToJson(
  enums.ApiV1SharesShareIDPreviewGetSize? apiV1SharesShareIDPreviewGetSize,
) {
  return apiV1SharesShareIDPreviewGetSize?.value;
}

int? apiV1SharesShareIDPreviewGetSizeToJson(enums.ApiV1SharesShareIDPreviewGetSize apiV1SharesShareIDPreviewGetSize) {
  return apiV1SharesShareIDPreviewGetSize.value;
}

enums.ApiV1SharesShareIDPreviewGetSize apiV1SharesShareIDPreviewGetSizeFromJson(
  Object? apiV1SharesShareIDPreviewGetSize, [
  enums.ApiV1SharesShareIDPreviewGetSize? defaultValue,
]) {
  return enums.ApiV1SharesShareIDPreviewGetSize.values.firstWhereOrNull(
        (e) => e.value == apiV1SharesShareIDPreviewGetSize,
      ) ??
      defaultValue ??
      enums.ApiV1SharesShareIDPreviewGetSize.swaggerGeneratedUnknown;
}

enums.ApiV1SharesShareIDPreviewGetSize? apiV1SharesShareIDPreviewGetSizeNullableFromJson(
  Object? apiV1SharesShareIDPreviewGetSize, [
  enums.ApiV1SharesShareIDPreviewGetSize? defaultValue,
]) {
  if (apiV1SharesShareIDPreviewGetSize == null) {
    return null;
  }
  return enums.ApiV1SharesShareIDPreviewGetSize.values.firstWhereOrNull(
        (e) => e.value == apiV1SharesShareIDPreviewGetSize,
      ) ??
      defaultValue;
}

String apiV1SharesShareIDPreviewGetSizeExplodedListToJson(
  List<enums.ApiV1SharesShareIDPreviewGetSize>? apiV1SharesShareIDPreviewGetSize,
) {
  return apiV1SharesShareIDPreviewGetSize?.map((e) => e.value!).join(',') ?? '';
}

List<int> apiV1SharesShareIDPreviewGetSizeListToJson(
  List<enums.ApiV1SharesShareIDPreviewGetSize>? apiV1SharesShareIDPreviewGetSize,
) {
  if (apiV1SharesShareIDPreviewGetSize == null) {
    return [];
  }

  return apiV1SharesShareIDPreviewGetSize.map((e) => e.value!).toList();
}

List<enums.ApiV1SharesShareIDPreviewGetSize> apiV1SharesShareIDPreviewGetSizeListFromJson(
  List? apiV1SharesShareIDPreviewGetSize, [
  List<enums.ApiV1SharesShareIDPreviewGetSize>? defaultValue,
]) {
  if (apiV1SharesShareIDPreviewGetSize == null) {
    return defaultValue ?? [];
  }

  return apiV1SharesShareIDPreviewGetSize.map((e) => apiV1SharesShareIDPreviewGetSizeFromJson(e)).toList();
}

List<enums.ApiV1SharesShareIDPreviewGetSize>? apiV1SharesShareIDPreviewGetSizeNullableListFromJson(
  List? apiV1SharesShareIDPreviewGetSize, [
  List<enums.ApiV1SharesShareIDPreviewGetSize>? defaultValue,
]) {
  if (apiV1SharesShareIDPreviewGetSize == null) {
    return defaultValue;
  }

  return apiV1SharesShareIDPreviewGetSize.map((e) => apiV1SharesShareIDPreviewGetSizeFromJson(e)).toList();
}

int? apiV1TrashItemIDPreviewGetSizeNullableToJson(
  enums.ApiV1TrashItemIDPreviewGetSize? apiV1TrashItemIDPreviewGetSize,
) {
  return apiV1TrashItemIDPreviewGetSize?.value;
}

int? apiV1TrashItemIDPreviewGetSizeToJson(enums.ApiV1TrashItemIDPreviewGetSize apiV1TrashItemIDPreviewGetSize) {
  return apiV1TrashItemIDPreviewGetSize.value;
}

enums.ApiV1TrashItemIDPreviewGetSize apiV1TrashItemIDPreviewGetSizeFromJson(
  Object? apiV1TrashItemIDPreviewGetSize, [
  enums.ApiV1TrashItemIDPreviewGetSize? defaultValue,
]) {
  return enums.ApiV1TrashItemIDPreviewGetSize.values.firstWhereOrNull(
        (e) => e.value == apiV1TrashItemIDPreviewGetSize,
      ) ??
      defaultValue ??
      enums.ApiV1TrashItemIDPreviewGetSize.swaggerGeneratedUnknown;
}

enums.ApiV1TrashItemIDPreviewGetSize? apiV1TrashItemIDPreviewGetSizeNullableFromJson(
  Object? apiV1TrashItemIDPreviewGetSize, [
  enums.ApiV1TrashItemIDPreviewGetSize? defaultValue,
]) {
  if (apiV1TrashItemIDPreviewGetSize == null) {
    return null;
  }
  return enums.ApiV1TrashItemIDPreviewGetSize.values.firstWhereOrNull(
        (e) => e.value == apiV1TrashItemIDPreviewGetSize,
      ) ??
      defaultValue;
}

String apiV1TrashItemIDPreviewGetSizeExplodedListToJson(
  List<enums.ApiV1TrashItemIDPreviewGetSize>? apiV1TrashItemIDPreviewGetSize,
) {
  return apiV1TrashItemIDPreviewGetSize?.map((e) => e.value!).join(',') ?? '';
}

List<int> apiV1TrashItemIDPreviewGetSizeListToJson(
  List<enums.ApiV1TrashItemIDPreviewGetSize>? apiV1TrashItemIDPreviewGetSize,
) {
  if (apiV1TrashItemIDPreviewGetSize == null) {
    return [];
  }

  return apiV1TrashItemIDPreviewGetSize.map((e) => e.value!).toList();
}

List<enums.ApiV1TrashItemIDPreviewGetSize> apiV1TrashItemIDPreviewGetSizeListFromJson(
  List? apiV1TrashItemIDPreviewGetSize, [
  List<enums.ApiV1TrashItemIDPreviewGetSize>? defaultValue,
]) {
  if (apiV1TrashItemIDPreviewGetSize == null) {
    return defaultValue ?? [];
  }

  return apiV1TrashItemIDPreviewGetSize.map((e) => apiV1TrashItemIDPreviewGetSizeFromJson(e)).toList();
}

List<enums.ApiV1TrashItemIDPreviewGetSize>? apiV1TrashItemIDPreviewGetSizeNullableListFromJson(
  List? apiV1TrashItemIDPreviewGetSize, [
  List<enums.ApiV1TrashItemIDPreviewGetSize>? defaultValue,
]) {
  if (apiV1TrashItemIDPreviewGetSize == null) {
    return defaultValue;
  }

  return apiV1TrashItemIDPreviewGetSize.map((e) => apiV1TrashItemIDPreviewGetSizeFromJson(e)).toList();
}

// ignore: unused_element
String? _dateToJson(DateTime? date) {
  if (date == null) {
    return null;
  }

  final year = date.year.toString();
  final month = date.month < 10 ? '0${date.month}' : date.month.toString();
  final day = date.day < 10 ? '0${date.day}' : date.day.toString();

  return '$year-$month-$day';
}

class Wrapped<T> {
  final T value;
  const Wrapped.value(this.value);
}
