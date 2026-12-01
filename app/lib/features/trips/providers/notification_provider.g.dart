// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notificationService)
final notificationServiceProvider = NotificationServiceProvider._();

final class NotificationServiceProvider
    extends
        $FunctionalProvider<
          NotificationService,
          NotificationService,
          NotificationService
        >
    with $Provider<NotificationService> {
  NotificationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationServiceHash();

  @$internal
  @override
  $ProviderElement<NotificationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationService create(Ref ref) {
    return notificationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationService>(value),
    );
  }
}

String _$notificationServiceHash() =>
    r'f0339754e904f070c507a83d67b73fb04e6e2774';

/// Current reminder permission state; invalidate after the user changes permissions.

@ProviderFor(notificationStatus)
final notificationStatusProvider = NotificationStatusProvider._();

/// Current reminder permission state; invalidate after the user changes permissions.

final class NotificationStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<NotificationStatus>,
          NotificationStatus,
          FutureOr<NotificationStatus>
        >
    with
        $FutureModifier<NotificationStatus>,
        $FutureProvider<NotificationStatus> {
  /// Current reminder permission state; invalidate after the user changes permissions.
  NotificationStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationStatusHash();

  @$internal
  @override
  $FutureProviderElement<NotificationStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NotificationStatus> create(Ref ref) {
    return notificationStatus(ref);
  }
}

String _$notificationStatusHash() =>
    r'56ba2508397cdbd79694724c02e4bd9de7f263f4';
