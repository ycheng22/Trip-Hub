// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'extraction_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Extraction)
final extractionProvider = ExtractionProvider._();

final class ExtractionProvider
    extends $NotifierProvider<Extraction, ExtractionState> {
  ExtractionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'extractionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$extractionHash();

  @$internal
  @override
  Extraction create() => Extraction();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExtractionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExtractionState>(value),
    );
  }
}

String _$extractionHash() => r'76ea85e935f7fc73e426d9b5a73d75a9730e1443';

abstract class _$Extraction extends $Notifier<ExtractionState> {
  ExtractionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ExtractionState, ExtractionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ExtractionState, ExtractionState>,
              ExtractionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
