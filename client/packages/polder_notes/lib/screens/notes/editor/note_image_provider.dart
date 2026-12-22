import "dart:math" as math;
import "dart:ui";

import "package:flutter/foundation.dart";
import "package:flutter/painting.dart";

class NoteImageProvider extends ImageProvider<NoteImageProvider> {
  const NoteImageProvider({required this.identity, required this.load, this.maxDecodedSize});

  NoteImageProvider.failing(Object error)
    : identity = "failing|$error",
      load = (() => Future.error(error)),
      maxDecodedSize = null;

  final String identity;
  final Future<Uint8List> Function() load;
  final int? maxDecodedSize;

  @override
  Future<NoteImageProvider> obtainKey(ImageConfiguration configuration) => SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(NoteImageProvider key, ImageDecoderCallback decode) =>
      MultiFrameImageStreamCompleter(codec: _decode(key, decode), scale: 1);

  static Future<Codec> _decode(NoteImageProvider key, ImageDecoderCallback decode) async =>
      decode(await ImmutableBuffer.fromUint8List(await key.load()), getTargetSize: key._targetSize);

  TargetImageSize _targetSize(int width, int height) {
    final limit = maxDecodedSize;
    final longest = math.max(width, height);
    if (limit == null || longest <= limit) return TargetImageSize(width: width, height: height);
    return width >= height ? TargetImageSize(width: limit) : TargetImageSize(height: limit);
  }

  @override
  bool operator ==(Object other) =>
      other is NoteImageProvider && other.identity == identity && other.maxDecodedSize == maxDecodedSize;

  @override
  int get hashCode => Object.hash(identity, maxDecodedSize);
}
