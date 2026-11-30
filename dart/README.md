# User Agent Parser API - Dart/Flutter Client

User Agent Parser parses user agent strings to extract browser, operating system, and hardware details. It identifies device types, CPU architecture, and bot traffic, so you can run user agent detection on every incoming HTTP request.

[![pub package](https://img.shields.io/pub/v/apiverve_useragentparser.svg)](https://pub.dev/packages/apiverve_useragentparser)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [User Agent Parser API](https://apiverve.com/marketplace/useragentparser?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_useragentparser: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_useragentparser/apiverve_useragentparser.dart';

void main() async {
  final client = UseragentparserClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'ua': 'Mozilla/5.0 (Windows NT 6.4) AppleWebKit/537.36.0 (KHTML, like Gecko) Chrome/60.0.0.0 Safari/537.36.0'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "ua": "Mozilla/5.0 (Windows NT 6.4) AppleWebKit/537.36.0 (KHTML, like Gecko) Chrome/60.0.0.0 Safari/537.36.0",
    "browser": {
      "name": "Chrome",
      "version": "60.0.0.0",
      "major": "60"
    },
    "engine": {
      "name": "Blink",
      "version": "60.0.0.0"
    },
    "os": {
      "name": "Windows",
      "version": "10"
    },
    "device": {},
    "cpu": {},
    "isMobile": false,
    "isBot": false,
    "deviceType": "desktop",
    "clientType": "browser",
    "library": null,
    "isSuspicious": false,
    "suspiciousReasons": [],
    "osVersionFrozen": true,
    "versionCheck": {
      "browserFamily": "Chrome",
      "latestVersion": "156",
      "majorsBehind": 95,
      "isOutdated": true,
      "osEndOfLife": null
    },
    "summary": "Chrome 60 on Windows 10"
  }
}
```

## API Reference

- **API Home:** [User Agent Parser API](https://apiverve.com/marketplace/useragentparser?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/useragentparser](https://docs.apiverve.com/ref/useragentparser?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
