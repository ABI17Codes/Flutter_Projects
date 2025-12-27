class EventModel {
  final int id;
  final String title;
  final String description;
  final String date;
  final String time;
  final String location;
  final String imageUrl;
  final bool isfree;
  final int prize;
  final List<dynamic> tags;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.imageUrl,
    required this.isfree,
    required this.location,
    required this.prize,
    required this.time,
    required this.tags,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id']??'',
      title: json['title']??'',
      description: json['description']??'',
      date: json['date']??'',
      imageUrl: json['imageUrl']??'',
      isfree: json['isfree']??false,
      location: json['location']??'',
      prize: json['prize']??0,
      time: json['time']??'',
      tags: json['tags']??'',
    );
  }
}
