import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:uuid/uuid.dart';
import 'model.dart';

class AppController extends GetxController {
  late Box<VoiceNote> notesBox;
  final SpeechToText speechToText = SpeechToText();

  final TextEditingController textController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  RxBool isListening = false.obs;
  RxBool speechEnabled = false.obs;
  RxString lastWords = ''.obs;
  RxList<VoiceNote> allNotes = <VoiceNote>[].obs;
  RxList<VoiceNote> filteredNotes = <VoiceNote>[].obs;
  RxBool isDarkMode = false.obs;
  RxString recordingDuration = '00:00'.obs;
  RxBool isRecording = false.obs;

  @override
  void onInit() {
    super.onInit();
    notesBox = Hive.box<VoiceNote>('voice_notes');
    _loadNotes();
    initSpeech();
  }

  void _loadNotes() {
    final notes = notesBox.values.toList();
    notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    allNotes.assignAll(notes);
    filteredNotes.assignAll(notes);
  }

  void initSpeech() async {
    try {
      speechEnabled.value = await speechToText.initialize(
        onError: (error) => print('Error: $error'),
        onStatus: (status) => print('Status: $status'),
      );
    } catch (e) {
      print('Error initializing speech: $e');
      speechEnabled.value = false;
    }
  }

  void startListening() async {
    if (!speechEnabled.value) {
      Get.snackbar(
        'Error',
        'Speech recognition not available',
        backgroundColor: Colors.red.withOpacity(0.7),
        colorText: Colors.white,
      );
      return;
    }

    isListening.value = true;
    isRecording.value = true;
    lastWords.value = '';

    await speechToText.listen(
      onResult: onSpeechResult,
      listenFor: const Duration(minutes: 5),
      pauseFor: const Duration(seconds: 3),
      partialResults: true,
    );
  }

  void stopListening() async {
    isListening.value = false;
    isRecording.value = false;
    await speechToText.stop();
    textController.text = lastWords.value;
  }

  void onSpeechResult(SpeechRecognitionResult result) {
    lastWords.value = result.recognizedWords;
    if (!isListening.value) {
      textController.text = lastWords.value;
    }
  }

  void saveNote() {
    final title = titleController.text.trim();
    final content = textController.text.trim();

    if (title.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter a title for the note',
        backgroundColor: Colors.red.withOpacity(0.7),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    if (content.isEmpty) {
      Get.snackbar(
        'Error',
        'Please record or enter note content',
        backgroundColor: Colors.red.withOpacity(0.7),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    final note = VoiceNote(
      id: const Uuid().v4(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
    );

    notesBox.put(note.id, note);
    _loadNotes();

    titleController.clear();
    textController.clear();
    lastWords.value = '';

    Get.snackbar(
      'Success',
      'Note saved successfully',
      backgroundColor: Colors.green.withOpacity(0.7),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  void deleteNote(String noteId) {
    notesBox.delete(noteId);
    _loadNotes();
    Get.snackbar(
      'Deleted',
      'Note removed successfully',
      backgroundColor: Colors.orange.withOpacity(0.7),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  void updateNote(String noteId, String newTitle, String newContent) {
    final note = notesBox.get(noteId);
    if (note != null) {
      final updatedNote = note.copyWith(
        title: newTitle,
        content: newContent,
        updatedAt: DateTime.now(),
      );
      notesBox.put(noteId, updatedNote);
      _loadNotes();

      Get.snackbar(
        'Updated',
        'Note updated successfully',
        backgroundColor: Colors.blue.withOpacity(0.7),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void filterNotes(String query) {
    if (query.isEmpty) {
      filteredNotes.assignAll(allNotes);
    } else {
      final results = allNotes.where((note) {
        return note.title.toLowerCase().contains(query.toLowerCase()) ||
            note.content.toLowerCase().contains(query.toLowerCase());
      }).toList();
      filteredNotes.assignAll(results);
    }
  }

  void toggleDarkMode() {
    isDarkMode.toggle();
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void clearAll() {
    notesBox.clear();
    _loadNotes();
  }

  @override
  void onClose() {
    textController.dispose();
    titleController.dispose();
    searchController.dispose();
    super.onClose();
  }
}





// import 'package:flutter/material.dart';

// import 'package:get/get.dart';
// import 'package:hive/hive.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:speech_to_text/speech_recognition_result.dart';
// import 'package:speech_to_text/speech_to_text.dart';
//
// class Controller extends GetxController{
//   final Box notesBox = Hive.box('notes');
//   final SpeechToText speechToText = SpeechToText();
//   final TextEditingController textController = TextEditingController();
//   RxBool isListening = false.obs;
//   RxBool speechEnabled = false.obs;
//   RxString lastWords = ''.obs;
//   RxList notes = <String>[].obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     _loadNotes();
//     initSpeech();
//     update();
//   }
//
//   void _loadNotes() {
//     notes.assignAll(notesBox.values.cast<String>().toList());
//   }
//
//   void filterNotes(String query) {
//     if (query.isEmpty) {
//       _loadNotes();
//     } else {
//       var results = notesBox.values
//           .cast<String>()
//           .where((note) => note.toLowerCase().contains(
//           query.toLowerCase())).toList();
//       notes.assignAll(results); // Update the observable list
//     }
//   }
//
//   void initSpeech() async {
//     speechEnabled.value = await speechToText.initialize();
//     update();
//   }
//   void startListening() async {
//     isListening.value = true;
//     await speechToText.listen(onResult: onSpeechResult);
//     update();
//   }
//   void stopListening() async {
//     isListening.value = false;
//     await speechToText.stop();
//     update();
//     }
//   void onSpeechResult(SpeechRecognitionResult result) {
//     lastWords.value = result.recognizedWords;
//     textController.text=lastWords.value;
//     update();
//   }
//   void saveNotes() {
//     String input = textController.text;
//     if (input.isNotEmpty) {
//       notesBox.put('userInput', input);
//       print("Data Saved: $input");
//       textController.clear();
//       update();
//     }
//   }
//   void checkPath() async {
//     final directory = await getApplicationDocumentsDirectory();
//     print('Hive data is saved at: ${directory.path}');
//   }
//
//   @override
//   void onClose() {
//     textController.dispose();
//     super.onClose();
//   }
//
// }