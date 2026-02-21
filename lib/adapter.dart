import 'package:hive/hive.dart';

import 'model.dart';

class VoiceNoteAdapter extends TypeAdapter<VoiceNote> {
  @override
  final int typeId = 0;

  @override
  VoiceNote read(BinaryReader reader) {
    return VoiceNote(
      id: reader.readString(),
      title: reader.readString(),
      content: reader.readString(),
      createdAt: DateTime.parse(reader.readString()),
      updatedAt: reader.readString().isEmpty
          ? null
          : DateTime.parse(reader.readString()),
    );
  }

  @override
  void write(BinaryWriter writer, VoiceNote obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.title);
    writer.writeString(obj.content);
    writer.writeString(obj.createdAt.toIso8601String());
    writer.writeString(obj.updatedAt?.toIso8601String() ?? '');
  }
}