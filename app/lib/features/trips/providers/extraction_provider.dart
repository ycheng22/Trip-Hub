import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../core/api_error.dart';
import '../../../data/remote/card_api.dart';
import '../../../data/remote/dto/extraction_dto.dart';
import '../services/image_compress_service.dart';
import '../services/image_store.dart';

part 'extraction_provider.g.dart';

enum ExtractionStateStatus { idle, loading, success, failure }

class ExtractionState {
  final ExtractionStateStatus status;
  final FlightExtractionResultDto? result;
  final String? errorMessage;
  final String? relativeImagePath;

  ExtractionState({
    this.status = ExtractionStateStatus.idle,
    this.result,
    this.errorMessage,
    this.relativeImagePath,
  });

  ExtractionState copyWith({
    ExtractionStateStatus? status,
    FlightExtractionResultDto? result,
    String? errorMessage,
    String? relativeImagePath,
  }) {
    return ExtractionState(
      status: status ?? this.status,
      result: result ?? this.result,
      errorMessage: errorMessage ?? this.errorMessage,
      relativeImagePath: relativeImagePath ?? this.relativeImagePath,
    );
  }
}

const _genericError = 'Could not read the ticket. Please try again or fill the form in manually.';

String _messageFor(Object error) => apiErrorMessage(error, fallback: _genericError);

@riverpod
class Extraction extends _$Extraction {
  @override
  ExtractionState build() => ExtractionState();

  void reset() {
    state = ExtractionState();
  }

  Future<void> extractFromCameraOrGallery(
      String tripId, String cardType, bool useCamera, {String? direction}) async {
    state = state.copyWith(status: ExtractionStateStatus.loading);
    try {
      final XFile? picked = await ImagePicker().pickImage(
        source: useCamera ? ImageSource.camera : ImageSource.gallery,
        // The browser resizes much faster than Dart code can on web.
        maxWidth: kIsWeb ? ImageCompressService.maxLongEdge.toDouble() : null,
        maxHeight: kIsWeb ? ImageCompressService.maxLongEdge.toDouble() : null,
      );
      if (picked == null) {
        state = state.copyWith(status: ExtractionStateStatus.idle);
        return;
      }
      await extractFromBytes(tripId, cardType, await picked.readAsBytes(), direction: direction);
    } catch (e) {
      state = state.copyWith(status: ExtractionStateStatus.failure, errorMessage: _messageFor(e));
    }
  }

  /// Compresses, keeps a local copy for the Original tab, and extracts.
  Future<void> extractFromBytes(String tripId, String cardType, Uint8List bytes, {String? direction}) async {
    state = state.copyWith(status: ExtractionStateStatus.loading);
    final cardApi = ref.read(cardApiProvider);
    try {
      final compressed = await ImageCompressService().compressImage(bytes);
      final relativePath = await createImageStore().save(compressed, '${const Uuid().v4()}.jpg');
      final result = await cardApi.extractFlight(
        tripId,
        compressed,
        cardType,
        direction: direction,
        opId: const Uuid().v4(),
      );
      state = state.copyWith(
        status: ExtractionStateStatus.success,
        result: result,
        relativeImagePath: relativePath,
      );
    } catch (e) {
      state = state.copyWith(status: ExtractionStateStatus.failure, errorMessage: _messageFor(e));
    }
  }
}
