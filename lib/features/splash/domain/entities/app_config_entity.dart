import 'package:equatable/equatable.dart';

class CountryCodeConfigEntity extends Equatable {
  final String code;
  final String dialCode;
  final String label;
  final bool popular;

  const CountryCodeConfigEntity({
    required this.code,
    required this.dialCode,
    required this.label,
    required this.popular,
  });

  @override
  List<Object?> get props => [code, dialCode, label, popular];
}

class AppConfigEntity extends Equatable {
  final bool updateRequired;
  final bool updateAvailable;
  final String minVersion;
  final String latestVersion;
  final String androidUrl;
  final String iosUrl;
  final String defaultCountry;
  final List<CountryCodeConfigEntity> countryCodes;

  const AppConfigEntity({
    required this.updateRequired,
    required this.updateAvailable,
    required this.minVersion,
    required this.latestVersion,
    required this.androidUrl,
    required this.iosUrl,
    this.defaultCountry = 'EG',
    this.countryCodes = const [],
  });

  @override
  List<Object?> get props => [
        updateRequired,
        updateAvailable,
        minVersion,
        latestVersion,
        androidUrl,
        iosUrl,
        defaultCountry,
        countryCodes,
      ];
}
