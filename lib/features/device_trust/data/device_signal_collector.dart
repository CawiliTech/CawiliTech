import 'dart:io';

import 'package:battery_plus/battery_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../domain/device_signals.dart';

class DeviceSignalCollector {
  DeviceSignalCollector(this._deviceInfo, this._battery, this._auth);

  final DeviceInfoPlugin _deviceInfo;
  final Battery _battery;
  final LocalAuthentication _auth;

  Future<DeviceSignals> collect() async {
    final packageInfo = await PackageInfo.fromPlatform();
    final batteryState = (await _battery.batteryState).name;
    final biometric = await _auth.isDeviceSupported();
    final locale = PlatformDispatcher.instance.locale.toLanguageTag();
    final timezone = DateTime.now().timeZoneName;
    final size = PlatformDispatcher.instance.views.first.physicalSize;
    final density = PlatformDispatcher.instance.views.first.devicePixelRatio;

    if (Platform.isAndroid) {
      final info = await _deviceInfo.androidInfo;
      return DeviceSignals(values: {
        'manufacturer': info.manufacturer,
        'brand': info.brand,
        'model': info.model,
        'device': info.device,
        'product': info.product,
        'hardware': info.hardware,
        'board': info.board,
        'bootloader': info.bootloader,
        'supported_abis': info.supportedAbis,
        'os_version': info.version.release,
        'sdk_version': info.version.sdkInt,
        'security_patch': info.version.securityPatch,
        'app_version': packageInfo.version,
        'timezone': timezone,
        'locale': locale,
        'screen_size': '${size.width}x${size.height}',
        'screen_density': density,
        'battery_state': batteryState,
        'biometric_available': biometric,
        'sim_present': true,
        'network_type': 'unknown',
        'is_emulator': !info.isPhysicalDevice,
        'is_rooted': false,
        'is_debug_mode': false,
        'is_developer_mode': false,
        'install_source': 'store',
      });
    }

    final info = await _deviceInfo.iosInfo;
    return DeviceSignals(values: {
      'device_name': info.name,
      'model': info.model,
      'system_name': info.systemName,
      'system_version': info.systemVersion,
      'vendor_identifier': info.identifierForVendor,
      'locale': locale,
      'timezone': timezone,
      'screen_size': '${size.width}x${size.height}',
      'biometric_available': biometric,
      'battery_state': batteryState,
      'is_simulator': !info.isPhysicalDevice,
      'app_version': packageInfo.version,
    });
  }
}
