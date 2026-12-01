// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checklist_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Saves a trip's whole checklist through the API and refreshes the local cache.

@ProviderFor(ChecklistController)
final checklistControllerProvider = ChecklistControllerProvider._();

/// Saves a trip's whole checklist through the API and refreshes the local cache.
final class ChecklistControllerProvider
    extends $AsyncNotifierProvider<ChecklistController, void> {
  /// Saves a trip's whole checklist through the API and refreshes the local cache.
  ChecklistControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'checklistControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$checklistControllerHash();

  @$internal
  @override
  ChecklistController create() => ChecklistController();
}

String _$checklistControllerHash() =>
    r'0e5ecbc7822da08d8423228d4325d536d0fe0a13';

/// Saves a trip's whole checklist through the API and refreshes the local cache.

abstract class _$ChecklistController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
