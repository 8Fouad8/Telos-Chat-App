// import 'dart:io';
// import 'dart:convert';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter_sound/flutter_sound.dart';


// FlutterSoundRecorder recorder = FlutterSoundRecorder();

// Future<void> startRecording() async {
//   await recorder.openRecorder();

//   await recorder.startRecorder(
//     toFile: 'voice_message.opus',
//     codec: Codec.opusWebM, // OPUS!!!
//   );
// }

// Future<String> stopRecording() async {
//   String? path = await recorder.stopRecorder();
//   return path!; // absolute file path
// }




// Future<void> saveVoiceToFirestore(String filePath, double duration, String emailAddress) async {
//   File file = File(filePath);

//   // Convert file to bytes
//   List<int> audioBytes = await file.readAsBytes();

//   // Convert bytes → Base64 string
//   String base64Audio = base64Encode(audioBytes);

//   // Save in Firestore
//   await FirebaseFirestore.instance.collection("messages").add({
//     "type": "voice",
//     "audioBase64": base64Audio,
//     "duration": duration,
//     "timestamp": FieldValue.serverTimestamp(),
//     "senderId": emailAddress,
//   });
// }


// Future<File> base64ToVoiceFile(String base64String) async {
//   // Convert base64 → bytes
//   List<int> bytes = base64Decode(base64String);

//   // Create a temp file
//   String tempPath = "/data/user/0/com.example.app/cache/audio.opus";
//   File audioFile = File(tempPath);

//   await audioFile.writeAsBytes(bytes);

//   return audioFile;
// }

// Future<double> getAudioDuration(String filePath) async {
//   final audioPlayer = FlutterSoundPlayer();
//   await audioPlayer.openPlayer();
//   var duration = await audioPlayer.startPlayer(fromURI: filePath);
//   await audioPlayer.stopPlayer();
//   await audioPlayer.closePlayer();
//   return duration!.inMilliseconds / 1000; // seconds
// }
