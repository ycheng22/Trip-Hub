// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_wake_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Wakes the scale-to-zero backend as soon as the app opens.

@ProviderFor(ServerWakeState)
final serverWakeStateProvider = ServerWakeStateProvider._();

/// Wakes the scale-to-zero backend as soon as the app opens.
final class ServerWakeStateProvider
    extends $NotifierProvider<ServerWakeState, ServerWake> {
  /// Wakes the scale-to-zero backend as soon as the app opens.
  ServerWakeStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverWakeStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverWakeStateHash();

  @$internal
  @override
  ServerWakeState create() => ServerWakeState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServerWake value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServerWake>(value),
    );
  }
}

String _$serverWakeStateHash() => r'7f31c4727cba530bc07773ba86902fad1f359566';

/// Wakes the scale-to-zero backend as soon as the app opens.

abstract class _$ServerWakeState extends $Notifier<ServerWake> {
  ServerWake build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ServerWake, ServerWake>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ServerWake, ServerWake>,
              ServerWake,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
