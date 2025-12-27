// import 'dart:convert';
// // import 'package:http/http.dart' as http;
// import '../model/event_model.dart';

// class EventController {
//   final String baseUrl =
//       "https://mockfast.io/backend/apitemplate/get/O6CCKR8F65";

//   Future<List<EventModel>> fetchEvents() async {
//     final responce = await http.get(Uri.parse(baseUrl));
//     if (responce.statusCode == 200) {
//       final data = json.decode(responce.body);
//       print(data);
//       List<dynamic> eventJson = data["events"];
//       return eventJson.map((json) => EventModel.fromJson(json)).toList();
//     } else {
//       throw Exception("Failed to load events");
//     }
//   }
// }
