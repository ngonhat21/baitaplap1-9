import 'dart:math';
import 'dart:typed_data';

Uint8List buildNote(double frequency) {
  const sampleRate = 22050;
  const sampleCount = 6615;
  const payloadSize = sampleCount * 2;
  final data = ByteData(44 + payloadSize);
  void tag(int offset, String value) {
    for (var i = 0; i < value.length; i++) {
      data.setUint8(offset + i, value.codeUnitAt(i));
    }
  }

  tag(0, 'RIFF');
  data.setUint32(4, 36 + payloadSize, Endian.little);
  tag(8, 'WAVE');
  tag(12, 'fmt ');
  data.setUint32(16, 16, Endian.little);
  data.setUint16(20, 1, Endian.little);
  data.setUint16(22, 1, Endian.little);
  data.setUint32(24, sampleRate, Endian.little);
  data.setUint32(28, sampleRate * 2, Endian.little);
  data.setUint16(32, 2, Endian.little);
  data.setUint16(34, 16, Endian.little);
  tag(36, 'data');
  data.setUint32(40, payloadSize, Endian.little);

  for (var i = 0; i < sampleCount; i++) {
    final time = i / sampleRate;
    final envelope = min(i / 80, 1) * (1 - i / sampleCount);
    final wave = sin(2 * pi * frequency * time);
    data.setInt16(44 + 2 * i, (wave * envelope * 18000).round(), Endian.little);
  }
  return data.buffer.asUint8List();
}
