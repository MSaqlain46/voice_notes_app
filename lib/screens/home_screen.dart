import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController controller = Get.find<AppController>();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice Notes', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        actions: [
          SizedBox(
            height: 48,
            child: Obx(
                  () => Tooltip(
                message: controller.isDarkMode.value ? 'Light Mode' : 'Dark Mode',
                child: IconButton(
                  onPressed: controller.toggleDarkMode,
                  icon: Icon(
                    controller.isDarkMode.value ? Icons.light_mode : Icons.dark_mode,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: Tooltip(
              message: 'View all notes',
              child: IconButton(
                onPressed: () => Get.toNamed('/notes'),
                icon: const Icon(Icons.notes),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Create a New Note',
                style: Get.textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Note Title',
                style: Get.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: controller.titleController,
                decoration: InputDecoration(
                  hintText: 'Enter title...',
                  prefixIcon: const Icon(Icons.title),
                  hintStyle: TextStyle(color: Colors.grey[500]),
                ),
                style: Get.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              _buildRecordingSection(controller, isDarkMode),
              const SizedBox(height: 28),
              _buildContentDisplay(controller, isDarkMode),
              const SizedBox(height: 28),
              _buildActionButtons(controller),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecordingSection(AppController controller, bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDarkMode
              ? [
            const Color(0xFF1F293F),
            const Color(0xFF111827),
          ]
              : [
            const Color(0xFFEEF2FF),
            const Color(0xFF9FFFFF),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode ? const Color(0xFF374151) : const Color(0xFFE5E7EB),
        ),
      ),
      child: Column(
        children: [
          Text(
            'Voice Recording',
            style: Get.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          Obx(
                () => Column(
              children: [
                if (controller.isRecording.value)
            Text(
            'Recording...',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: Colors.red,
              fontWeight: FontWeight.w600,
            ),
          )
                else
                  Text(
                    controller.speechEnabled.value
                        ? 'Press the microphone button to start'
                        : 'Speech recognition not available',
                    style: Get.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                const SizedBox(height: 24),
                // Animated Mic Button
                _buildMicButton(controller),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMicButton(AppController controller) {
    return Obx(
          () => GestureDetector(
        onLongPress: controller.speechEnabled.value && !controller.isListening.value
            ? controller.startListening
            : null,
        onLongPressUp: controller.isListening.value ? controller.stopListening : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: controller.isListening.value ? 120 : 100,
          height: controller.isListening.value ? 120 : 100,
          decoration: BoxDecoration(
            color: controller.isListening.value
                ? const Color(0xFF6969F9)
                : const Color(0xFF6000F9),
            shape: BoxShape.circle,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: !controller.isListening.value && !controller.speechEnabled.value
                  ? null
                  : null,
              customBorder: const CircleBorder(),
              child: Center(
                child: Icon(
                  controller.isListening.value ? Icons.mic : Icons.mic_none,
                  color: Colors.white,
                  size: controller.isListening.value ? 50 : 40,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContentDisplay(AppController controller, bool isDarkMode) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Note Content',
          style: Get.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller.textController,
          minLines: 3,
          decoration: InputDecoration(
            hintText: 'Note content...',
            hintStyle: TextStyle(color: Colors.grey[500]),
            filled: true,
            fillColor: isDarkMode ? const Color(0xFF1F2937) : Colors.white,
            contentPadding: const EdgeInsets.all(16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: isDarkMode ? const Color(0xFF374151) : const Color(0xFFE5E7EB),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: isDarkMode ? const Color(0xFF374151) : const Color(0xFFE5E7EB),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFF6366F1),
                width: 2,
              ),
            ),
          ),
          maxLines: null,
          style: Get.textTheme.bodyMedium,
        ),
        if (controller.lastWords.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFF6366F1).withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF6366F1),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Obx(() => Text(
                      'Last recognized: ${controller.lastWords.value}',
                      style: Get.textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF6366F1),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),)
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildActionButtons(AppController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton.icon(
          onPressed: controller.saveNote,
          icon: const Icon(Icons.save),
          label: const Text('Save Note'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            backgroundColor: const Color(0xFF6366F1),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () {
            controller.titleController.clear();
            controller.textController.clear();
            controller.lastWords.value = '';
          },
          icon: const Icon(Icons.clear),
          label: const Text('Clear All'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }
 }






















// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:speech_to_text/speech_recognition_result.dart';
// import 'package:speech_to_text/speech_to_text.dart';
//
// import '../controller.dart';
// import 'notes.dart';
//
// Controller controller = Get.put(Controller());
//
// class MyHomePage extends StatelessWidget{
//   const MyHomePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Speech Demo'),
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(18.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               TextFormField(
//                 controller: controller.textController     ,
//                 decoration: InputDecoration(
//                   labelText: 'Speech',
//                   border: OutlineInputBorder(),
//                 ),
//                 minLines: 2,
//                 maxLines: 5,
//                 onChanged: (value) {}
//               ),
//               Container(
//                 padding: EdgeInsets.all(16),
//                 child: Text(
//                   'Recognized words:',
//                   style: TextStyle(fontSize: 20.0),
//                 ),
//               ),
//               ElevatedButton(onPressed: (){
//                 showDialog(context: context, builder: (context) => AlertDialog(
//                   title: Text('Voice Notes'),
//                   content: Text(controller.notesBox.get('userInput')),
//                 ),);
//                 controller.saveNotes();
//                 controller.checkPath();
//               }, child: Text('Save Notes')),
//               TextButton(onPressed: (){
//                 Get.toNamed("Notes");
//               }, child: Text("Go to the Notes Screen")),
//
//               Expanded(
//                 child: Container(
//                   padding: EdgeInsets.all(16),
//                   child: Obx(
//                     ()=>Text(
//                       // If listening is active show the recognized words
//                       controller.speechToText.isListening
//                           ? controller.lastWords.value
//                       // If listening isn't active but could be tell the user
//                       // how to start it, otherwise indicate that speech
//                       // recognition is not yet ready or not supported on
//                       // the target device
//                           : controller.speechEnabled.value
//                           ? 'Tap the microphone to start listening...'
//                           : 'Speech not available',
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//
//       floatingActionButton: FloatingActionButton(
//         onPressed:
//         // If not yet listening for speech start, otherwise stop
//         controller.speechToText.isNotListening ? controller.startListening : controller.stopListening,
//
//         tooltip: 'Listen',
//         child: Obx( ()=> Icon(controller.isListening.value ? Icons.mic_off : Icons.mic)),
//       ),
//     );
//   }
// }