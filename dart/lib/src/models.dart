/// Response models for the User Agent Parser API.

/// API Response wrapper.
class UseragentparserResponse {
  final String status;
  final dynamic error;
  final UseragentparserData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UseragentparserResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UseragentparserResponse.fromJson(Map<String, dynamic> json) => UseragentparserResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UseragentparserData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the User Agent Parser API.

class UseragentparserData {
  String? ua;
  UseragentparserDataBrowser? browser;
  UseragentparserDataEngine? engine;
  UseragentparserDataOs? os;
  UseragentparserDataDevice? device;
  UseragentparserDataCpu? cpu;
  bool? isMobile;
  bool? isBot;
  String? deviceType;
  String? clientType;
  dynamic library;
  bool? isSuspicious;
  List<dynamic>? suspiciousReasons;
  bool? osVersionFrozen;
  UseragentparserDataVersioncheck? versionCheck;
  String? summary;

  UseragentparserData({
    this.ua,
    this.browser,
    this.engine,
    this.os,
    this.device,
    this.cpu,
    this.isMobile,
    this.isBot,
    this.deviceType,
    this.clientType,
    this.library,
    this.isSuspicious,
    this.suspiciousReasons,
    this.osVersionFrozen,
    this.versionCheck,
    this.summary,
  });

  factory UseragentparserData.fromJson(Map<String, dynamic> json) => UseragentparserData(
      ua: json['ua'],
      browser: json['browser'] != null ? UseragentparserDataBrowser.fromJson(json['browser']) : null,
      engine: json['engine'] != null ? UseragentparserDataEngine.fromJson(json['engine']) : null,
      os: json['os'] != null ? UseragentparserDataOs.fromJson(json['os']) : null,
      device: json['device'] != null ? UseragentparserDataDevice.fromJson(json['device']) : null,
      cpu: json['cpu'] != null ? UseragentparserDataCpu.fromJson(json['cpu']) : null,
      isMobile: json['isMobile'],
      isBot: json['isBot'],
      deviceType: json['deviceType'],
      clientType: json['clientType'],
      library: json['library'],
      isSuspicious: json['isSuspicious'],
      suspiciousReasons: (json['suspiciousReasons'] as List?)?.cast<dynamic>(),
      osVersionFrozen: json['osVersionFrozen'],
      versionCheck: json['versionCheck'] != null ? UseragentparserDataVersioncheck.fromJson(json['versionCheck']) : null,
      summary: json['summary'],
    );
}

class UseragentparserDataBrowser {
  String? name;
  String? version;
  String? major;

  UseragentparserDataBrowser({
    this.name,
    this.version,
    this.major,
  });

  factory UseragentparserDataBrowser.fromJson(Map<String, dynamic> json) => UseragentparserDataBrowser(
      name: json['name'],
      version: json['version'],
      major: json['major'],
    );
}

class UseragentparserDataEngine {
  String? name;
  String? version;

  UseragentparserDataEngine({
    this.name,
    this.version,
  });

  factory UseragentparserDataEngine.fromJson(Map<String, dynamic> json) => UseragentparserDataEngine(
      name: json['name'],
      version: json['version'],
    );
}

class UseragentparserDataOs {
  String? name;
  String? version;

  UseragentparserDataOs({
    this.name,
    this.version,
  });

  factory UseragentparserDataOs.fromJson(Map<String, dynamic> json) => UseragentparserDataOs(
      name: json['name'],
      version: json['version'],
    );
}

class UseragentparserDataDevice {
  UseragentparserDataDevice();

  factory UseragentparserDataDevice.fromJson(Map<String, dynamic> json) => UseragentparserDataDevice();
}

class UseragentparserDataCpu {
  UseragentparserDataCpu();

  factory UseragentparserDataCpu.fromJson(Map<String, dynamic> json) => UseragentparserDataCpu();
}

class UseragentparserDataVersioncheck {
  String? browserFamily;
  String? latestVersion;
  num? majorsBehind;
  bool? isOutdated;
  dynamic osEndOfLife;

  UseragentparserDataVersioncheck({
    this.browserFamily,
    this.latestVersion,
    this.majorsBehind,
    this.isOutdated,
    this.osEndOfLife,
  });

  factory UseragentparserDataVersioncheck.fromJson(Map<String, dynamic> json) => UseragentparserDataVersioncheck(
      browserFamily: json['browserFamily'],
      latestVersion: json['latestVersion'],
      majorsBehind: json['majorsBehind'],
      isOutdated: json['isOutdated'],
      osEndOfLife: json['osEndOfLife'],
    );
}

class UseragentparserRequest {
  String ua;

  UseragentparserRequest({
    required this.ua,
  });

  Map<String, dynamic> toJson() => {
      'ua': ua,
    };
}
